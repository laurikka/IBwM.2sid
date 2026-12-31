c_sid1          = $d400
c_sid2          = $d420
c_volumeindex1  = $4            ; index $4 is volume $8
c_volumeindex2  = $7            ; index $7 is volume $f
c_color         = 8
c_coloraccent   = 12

flt_points      = 14            ; number of points to interpolate
flt_m_1         = $06           ; filter mid low value
flt_m_2         = $68           ; filter mid high value
flt_m_step      = (flt_m_2-flt_m_1)/flt_points
flt_l_1         = $20           ; filter low low value
flt_l_2         = $90           ; filter low high value
flt_l_step      = (flt_l_2-flt_l_1)/flt_points
flt_h_1         = $02           ; filter high low value
flt_h_2         = $28           ; filter high high value
flt_h_step      = (flt_h_2-flt_h_1)/flt_points

;## zeropage ######################################################
temp            = $04
scrollindex     = $10           ; memory pointer, 2 bytes
counter         = $12           ; decreased every frame
hold_key        = $13
timer           = $14           ; 4 bytes reserved for on screen counter
addresspointer  = $18
sidswap         = $19
filterselector  = $1a           ; 2 bytes
sid_location    = $1c           ; 2 bytes
volumeindex     = $1e           ; 2 bytes
zeropage        = $fb           ; 2 bytes for music player

    if STANDALONE=1             ; if building just sid, skip all the way to the end

    if COMPRESSED=0             ; skip basic upstart if using exomizer
    org $0801                   ;"BASIC Upstart"
    byte $0c,$08,$0a,$00,$9e,$20,$32,$30,$36,$32,$00,$00,$00
    else
    org $800
    endif                       ; endif for compressed

;## main_init #####################################################
    sei                         ; stop interrupts
    lda #%00010110              ; bits 1-3   char rom $1800-$1FFF
                                ; bits 4-7 screen mem $0400-$07FF
    sta $d018
    lda #$0
    sta $d020                   ; border color
    sta $d021                   ; background color

    ldy #$f
:
    sta scrollindex,y
    dey
    bpl :-

    lda #1
    sta sidswap

    jsr reset_values

;## scroller init ############################################
    lda #<scrolltext
    sta scrollindex
    lda #>scrolltext
    sta scrollindex+1

;## copy petscii to screen ###################################
screenloop:       
    lda screen,x
    sta $0400,x
    lda screen+6*40,x
    sta $0400+6*40,x
    lda screen+12*40,x
    sta $0400+12*40,x
    lda screen+18*40,x
    sta $0400+18*40,x
    lda #c_color
    sta $d800,x
    sta $d800+6*40,x
    sta $d800+12*40,x
    sta $d800+18*40,x
    inx
    cpx #6*40
    bcc screenloop

    ldx #40
:
    sta $d800+24*40,x
    dex
    bpl :-

;## keyboard init #################################################
    lda #%11111111          ; CIA#1 port A = outputs 
    sta $dc02               ; CIA#1 Port A data direction register
    lda #%00000000          ; CIA#1 port B = inputs
    sta $dc03               ; CIA#1 Port B data direction register
    lda #%11111110          ; testing column 0 of the matrix
    sta $dc00               ; CIA#1 Port A, keyboard matrix columns

;## sprite setup ##################################################
    lda #%00000111
    sta $d015               ; sprite visibility
    lda #$23
    sta $d000               ; sprite 0 x position
    lda #$39
    sta $d001               ; sprite 0 y position
    lda #$24
    sta $d002               ; sprite 1 x position
    lda #$3a
    sta $d003               ; sprite 1 y position
    lda #$25
    sta $d004               ; sprite 2 x position
    lda #$3b
    sta $d005               ; sprite 2 y position
    lda #$08
    sta $d027               ; sprite 0 color
    lda #$00
    sta $d028               ; sprite 1 color
    sta $d029               ; sprite 2 color
    sta $d010               ; sprite x-pos bit 8
    sta $d017               ; sprite double height
    sta $d01b               ; sprite priority
    sta $d01d               ; sprite double width
    lda #$ff                ; sprite multicolor / hires
    lda #sprite_mem/64      ; location has to be in vic-memory
    sta $07f8               ; and dividable by 64
    sta $07f9
    sta $07fa

;#################################################################
;# main loop #####################################################
;#################################################################
main:
    ldx $d012               ; load current raster line
    cpx #$60                ; compare to given number
    bne main                ; wait until true
    jsr play_music

;# scroller update ###############################################
    dec counter
    lda counter
    and #%00000111          ; check if counter matches
    cmp #%00000111
    bne :+                  ; update scroll row once in 8 frames
    jsr update_scroll
:

    lda $dc01               ; keyboard matrix rows
    cmp hold_key            ; compare to held value
    beq :+                  ; skip if same as previous frame
    jsr keyboard_test       ; otherwise check what is pressed
:

    inc timer
    lda timer
    cmp #50
    bne :+
    jsr set_s1

:
    lda $d012               ; wait for raster
    cmp #238
    bne :-

    lda counter             ; get frame counter
    and #%00000111          ; leave vertical scroll part
    ora $d016               ; combine with existing
    and #%11110111          ; set 38 characters wide
    sta $d016               ; screen control

:
    lda $d012               ; wait for raster
    cmp #255
    bne :-

    lda $d016               ; reset vertical scroll
    and #%11111000
    ora #%00001000
    sta $d016

    jsr visualizer

    jmp main

;#################################################################
update_scroll:
    ldy #40
.loop
    lda (scrollindex),y
    beq .reset
    cmp #$60
    bcc :+
    sbc #$60
:
    sta $0400+40*24,y
    dey
    bpl .loop
    inc scrollindex
    bne :+
    inc scrollindex+1
:
    rts
.reset
    lda #<scrolltext
    sta scrollindex
    lda #>scrolltext
    sta scrollindex+1
    rts

;# time display ##################################################
set_s1:
    inc timer+1
    lda timer+1
    cmp #10
    beq set_s2
cont_s1:
    clc
    adc #$30
    sta $0400+9*40+13
    lda #$00
    sta timer
    rts
set_s2:
    inc timer+2
    lda timer+2
    cmp #6
    beq set_m
cont_s2:
    clc
    adc #$30
    sta $0400+9*40+12
    lda #$00
    sta timer+1
    beq cont_s1
set_m:
    inc timer+3
    lda timer+3
    cmp #10
    beq reset_m
cont_m:
    clc
    adc #$30
    sta $0400+9*40+10
    lda #$00
    sta timer+2
    beq cont_s2
reset_m:
    lda #$31
    sta $0400+9*40+9
    lda #$00
    sta timer+3
    beq cont_m

    rts
;#################################################################

keyboard_test:      ; $ff = no keypress
    sta hold_key

.test_F1 ;################################
    cmp #$ef
    bne .test_F3

    inc volumeindex
    ldy volumeindex
    cpy #$8
    bne :+
    ldy #0
    sty volumeindex
:
    lda volumetable,y
    sta sidvol
    lda volumepetscii,y
    sta $0400+11*40+10
    jmp .ready

.test_F3 ;################################
    cmp #$df            ; F3
    bne .test_F5

    inc volumeindex+1
    ldy volumeindex+1
    cpy #$8
    bne :+
    ldy #0
    sty volumeindex+1
:
    lda volumetable,y
    sta sidvol+1
    lda volumepetscii,y
    sta $0400+12*40+10
    jmp .ready
.test_F5 ;################################
    cmp #$bf            ; F5
    bne .test_F7
    inc filterselector
    lda filterselector
    cmp #3
    bne :+
    lda #0
    sta filterselector
    jsr set_filter_mid
    lda #$4d
    sta $0400+11*40+15
    lda #$49
    sta $0400+11*40+16
    lda #$44
    sta $0400+11*40+17
    jmp .ready
:
    cmp #1
    bne :+
    jsr set_filter_low
    lda #$4c
    sta $0400+11*40+15
    lda #$4F
    sta $0400+11*40+16
    lda #$57
    sta $0400+11*40+17
    jmp .ready
:
    jsr set_filter_high
    lda #$53
    sta $0400+11*40+15
    lda #$54
    sta $0400+11*40+16
    lda #$52
    sta $0400+11*40+17
    jmp .ready
.test_F7 ;################################
    cmp #$f7            ; F7
    bne .test_Return

    inc filterselector+1
    lda filterselector+1
    cmp #3
    bne :+
    lda #0
    sta filterselector+1
    jsr set_filter2_mid
    lda #$4d
    sta $0400+12*40+15
    lda #$49
    sta $0400+12*40+16
    lda #$44
    sta $0400+12*40+17
    jmp .ready
:
    cmp #1
    bne :+
    jsr set_filter2_low
    lda #$4c
    sta $0400+12*40+15
    lda #$4F
    sta $0400+12*40+16
    lda #$57
    sta $0400+12*40+17
    jmp .ready
:
    jsr set_filter2_high
    lda #$53
    sta $0400+12*40+15
    lda #$54
    sta $0400+12*40+16
    lda #$52
    sta $0400+12*40+17
    jmp .ready
.test_Return ;############################
    cmp #$fd            ; Return
    bne .test_Delete

    lda #$01
    eor sidswap         ; flipflop sidwap
    sta sidswap

;# swap sid locations
    ldy sid_location
    lda sid_location+1
    sta sid_location
    sty sid_location+1

;# swap sid volumes
    ldy sidvol
    lda sidvol+1
    sta sidvol
    sty sidvol+1

    ldy volumeindex
    lda volumeindex+1
    sta volumeindex
    sty volumeindex+1

;# swap screen data
    ldx #15
:
    ldy $0400+11*40+3,x
    lda $0400+12*40+3,x
    sta $0400+11*40+3,x
    tya
    sta $0400+12*40+3,x
    dex
    bpl :-

;# swap filtervalues
    ldy filterselector
    lda filterselector+1
    sta filterselector
    sty filterselector+1

    jsr init_music
    jmp .ready

.test_Delete ;############################
    cmp #$fe            ; Delete
    bne .test_Down
    sta temp
    jsr init_music
    jmp .ready

.test_Down ;##############################
    cmp #$fb            ; Down
    bne .test_Right

    jsr reset_values
    jmp .ready

.test_Right ;#############################
    cmp #$7f            ; Right
    bne .ready
    sta temp

    inc addresspointer
    ldy addresspointer
    cpy #$7
    bne :+
    ldy #0
    sty addresspointer
:
    lda addresspetscii,y
    sta $0400+12*40+21
    lda addressbyte,y
    ldx sidswap        ; use sidswap to target correct sid
    sta sid_location,x
    jsr init_music

.ready
    rts

;#################################################################
reset_values:
    lda #c_volumeindex1
    sta volumeindex
    lda #c_volumeindex2
    sta volumeindex+1
    lda #$00
    sta addresspointer
    lda #$01
    sta sidswap

    ldy volumeindex
    lda volumetable,y
    sta sidvol
    lda volumepetscii,y
    sta $0400+11*40+10

    ldy volumeindex+1
    lda volumetable,y
    sta sidvol+1
    lda volumepetscii,y
    sta $0400+12*40+10

    lda #<c_sid1
    sta sid_location
    lda #<c_sid2
    sta sid_location+1
    ldy addresspointer
    lda addresspetscii,y
    sta $0400+12*40+21

    ldx #15
:
    lda screen+11*40+3,x
    sta $0400+11*40+3,x
    lda screen+12*40+3,x
    sta $0400+12*40+3,x
    dex
    bpl :-

    lda #0
    sta filterselector
    sta filterselector+1
    jsr set_filter_mid
    jsr set_filter2_mid
    jsr init_music

    rts

set_filter_mid:
    ldy #0
    ldx #6
:
    lda filter_mid,y
    sta filtertable,x
    inx
    inx
    inx
    inx
    iny
    cpy #$f
    bne :-
    rts

set_filter_low:
    ldy #0
    ldx #6
:
    lda filter_low,y
    sta filtertable,x
    inx
    inx
    inx
    inx
    iny
    cpy #$f
    bne :-
    rts

set_filter_high:
    ldy #0
    ldx #6
:
    lda filter_high,y
    sta filtertable,x
    inx
    inx
    inx
    inx
    iny
    cpy #$f
    bne :-
    rts

set_filter2_mid:
    ldy #$14
    ldx #$56
:
    lda filter_mid,y
    sta filtertable,x
    inx
    inx
    inx
    inx
    iny
    cpy #$1f
    bne :-
    rts

set_filter2_low:
    ldy #$14
    ldx #$56
:
    lda filter_low,y
    sta filtertable,x
    inx
    inx
    inx
    inx
    iny
    cpy #$1f
    bne :-
    rts

set_filter2_high:
    ldy #$14
    ldx #$56
:
    lda filter_high,y
    sta filtertable,x
    inx
    inx
    inx
    inx
    iny
    cpy #$1f
    bne :-
    rts

;#################################################################
;#################################################################
;#################################################################

visualizer:

    ldy #0
.coloraccent
    ldx columnoffset,y
    lda variable09,y
    bne :+
    lda #c_color
    bne :++
:   lda #c_coloraccent
:   sta $d800+14*40,x
    sta $d800+14*40+1,x 
    iny
    cpy #6
    bne .coloraccent

    ldy #0
:
    ldx columnoffset,y
    tya
    pha
    lda pattern_index,y
    pha
    jsr high_nybble
    sta $0400+15*40,x
    pla
    jsr low_nybble
    sta $0400+15*40+1,x 
    pla
    tay
    iny
    cpy #6
    bne :-

    ldy #0
:
    ldx columnoffset,y
    tya
    pha
    lda f_1A8C,y
    pha
    jsr high_nybble
    sta $0400+16*40,x
    pla
    jsr low_nybble
    sta $0400+16*40+1,x 
    pla
    tay
    iny
    cpy #6
    bne :-

    ldy #0
:
    ldx columnoffset,y
    tya
    pha
    lda f_1A9E,y
    pha
    jsr high_nybble
    sta $0400+17*40,x
    pla
    jsr low_nybble
    sta $0400+17*40+1,x 
    pla
    tay
    iny
    cpy #6
    bne :-

    ldy #0
:
    ldx columnoffset,y
    tya
    pha
    lda f_1AAA,y
    pha
    jsr high_nybble
    sta $0400+18*40,x
    pla
    jsr low_nybble
    sta $0400+18*40+1,x 
    pla
    tay
    iny
    cpy #6
    bne :-

    ldy #0
:
    ldx columnoffset,y
    tya
    pha
    lda f_1AE6,y
    pha
    jsr high_nybble
    sta $0400+19*40,x
    pla
    jsr low_nybble
    sta $0400+19*40+1,x 
    pla
    tay
    iny
    cpy #6
    bne :-

    ldy #0
:
    ldx columnoffset,y
    tya
    pha
    lda variable27,y
    pha
    jsr high_nybble
    sta $0400+20*40,x
    pla
    jsr low_nybble
    sta $0400+20*40+1,x 
    pla
    tay
    iny
    cpy #6
    bne :-

    ldy #0
:
    ldx columnoffset,y
    tya
    pha
    lda sidreg04,y
    pha
    jsr high_nybble
    sta $0400+21*40,x
    pla
    jsr low_nybble
    sta $0400+21*40+1,x 
    pla
    tay
    iny
    cpy #6
    bne :-

    rts

high_nybble:
    lsr
    lsr
    lsr
    lsr
    tay
    lda nybbles,y
    rts

low_nybble
    and #%00001111
    tay
    lda nybbles,y
    rts

;#################################################################
;# data ##########################################################
;#################################################################

screen:
    incbin screen.bin

addresspetscii:
    byte $32,$34,$36,$38,$41,$43,$45
addressbyte:    
    byte $20,$40,$60,$80,$a0,$c0,$e0

volumepetscii:
    byte $30,$32,$34,$36,$38,$41,$43,$46
volumetable:
    byte $00,$02,$04,$06,$08,$0a,$0c,$0f

nybbles:;  0   1   2   3   4   5   6   7   8   9   A   B   C   D   E   F
    byte $30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$01,$02,$03,$04,$05,$06

columnoffset:
    byte 1,5,9,13,17,21

scrolltext:
    blk 50,$20                  ; 40 spaces before the scroller
    incbin scroller.txt
    blk 40,$20                  ; 40 spaces after
    byte 0                      ; zero resets the scroller

    else                        ; endif for standalone from the beginning
    org $1000                   ; place music data at $1000 if not standalone
    endif                       ; endif for standalone

music:
    include player.s
    include musicdata.s

    if STANDALONE=1
    align 6                     ; align to 6 bit boundary divisible by 64
sprite_mem:
    incbin laurikka.sprite
    endif