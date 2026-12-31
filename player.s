    if STANDALONE=0         ; not needed for standalone
    jmp init_music
    jmp play_music
    endif
;##########################################################################################
init_music:
;    beq :+                 ; skip if accu is 0
;# init subtune             ; placeholder to handle subtunes
;:

;##########################################################################################
;# overwrite memory locations in the music player code with desired sid locations
;##########################################################################################

    if STANDALONE=1         ; not needed for sid-version

    ldx sid_location
    stx write_regs_init+1
    stx write_regs+7        ; freq low byte
    inx
    stx write_regs+13       ; freq high byte
    inx 
    stx write_regs+31       ; pulsewidth low byte
    inx 
    stx write_regs+37       ; pulsewidth high nybble
    inx 
    stx write_regs+46       ; control register
    inx 
    stx write_regs+25       ; attack decay
    inx 
    stx write_regs+19       ; sustain release

    txa
    clc
    adc #$0f
    tax
    stx write_regs2+4       ; filter low nybble sid1
    inx
    stx write_regs2+16      ; filter high byte sid1
    inx
    stx write_regs2+28      ; filter resonance and control sid1
    inx
    stx write_regs2+43      ; filter mode and master volume sid1

    ldx sid_location+1
    stx write_regs_init+4
    txa
    adc #$15
    tax
    stx write_regs2+10      ; filter low nybble sid2
    inx
    stx write_regs2+22      ; filter high byte sid2
    inx
    stx write_regs2+34      ; filter resonance and control sid2
    inx
    stx write_regs2+52      ; filter mode and master volume sid2

    lda sid_location
    sta sidchannel+0
    adc #$07
    sta sidchannel+1
    adc #$07
    sta sidchannel+2

    lda sid_location+1
    sta sidchannel+3
    adc #$07
    sta sidchannel+4
    adc #$07
    sta sidchannel+5

    lda #$00                ; reset timer
    sta timer
    sta timer+1
    sta timer+2
    sta timer+3
    lda #$30
    sta $0400+9*40+13
    sta $0400+9*40+12
    sta $0400+9*40+10
    lda #$20
    sta $0400+9*40+9
    endif

;##########################################################################################
    ldx #$0b
:
    lda pattern_pointer,x
    sta pattern_hi,x
    sta pattern_hi_hold,x
    dex
    bpl :-

    lda #$01
    ldx #$05
    stx variable05
:
    sta variable16,x
    dex
    bpl :-

    lda #$02
    sta variable18

    lda #$00
    ldx #$32
:
    dex
    sta variable09,x        ; zero out variables
    bne :-

    sta sidreg16
    sta sidreg18B
    sta sidreg16+1
    sta sidreg18B+1
    sta chord_table_column

    ldx #$18
write_regs_init:
    sta c_sid1,x              ; zero out sid regs
    sta c_sid2,x
    dex
    bpl write_regs_init

    ldx #$05
:
    lda #$02
    sta f_1A80,x
    lda #$fe
    sta f_1A7A,x
    lda #$80
    sta chordtable_pointer,x
    lda #$00
    sta sidreg04,x
    sta f_1A8C,x
    lda #$ff
    sta hold_instr_wp,x
    dex
    bpl :-

    lda #$f0
    sta sidreg17            ; store sid filter
    sta sidreg17+1

    rts

;##########################################################################################
play_music:
    dec variable18
    bpl .end
    lda variable05
    cmp #$02
    bpl .store
    ldy chord_table_column
    lda chord_table,y
    bpl :+
    ldy #$00
    sty chord_table_column
    lda chord_table,y
:
    inc chord_table_column
    cmp #$02
    bpl .store
    lda #$02
.store
    sta variable18
.end

;##########################################################################################
    ldx #$05                    ; for each channel
part01:
    inc f_1A80,x
    lda variable18
    beq :+
    cmp #$01
    beq :++
    jmp part04
:
    jmp part02
:
    lda variable16,x
    beq .end
    sec
    sbc #$01
    sta f_1AE6,x
    lda #$00
    sta variable16,x
    tay
    lda pattern_hi_hold,x
    sta zeropage
    lda pattern_lo_hold,x
    sta zeropage+1
    lda (zeropage),y
    bpl .pos
    cmp #$80
    beq :+
    sbc #$a0
    sta variable21,x
:
    inc pattern_hi_hold,x
    bne :+
    inc pattern_lo_hold,x
:
    iny
    lda (zeropage),y
.pos
    sta pattern_index,x
    iny
    lda (zeropage),y
    cmp #$f0
    bcc :+
    pha
    iny
    lda (zeropage),y
    clc
    adc pattern_hi,x
    sta pattern_hi_hold,x
    pla
    and #$07
    adc pattern_lo,x
    sta pattern_lo_hold,x
    jmp part04
:
    inc pattern_hi_hold,x
    bne .end
    inc pattern_lo_hold,x
.end
    jmp part04

;##########################################################################################
part02:
    dec variable28,x
    bmi :+
    jmp part04
:
    ldy pattern_index,x
    lda pattern_low,y
    sta zeropage
    lda pattern_high,y
    sta zeropage+1
    lda #$02
    sta f_1A7A,x
    ldy f_1AE6,x

;##########################################################################################
part03:
    lda (zeropage),y
    cmp #$c0
    bcs .carryset
    cmp #$5f
    bcc .carryclear
    sbc #$60
    bpl :+
    inc f_1A86,x
    iny
    jmp part03
:
    pha
    iny
    lda (zeropage),y
    beq :+
    sta f_1AAA,x
    inc variable25,x
:
    pla
.carryclear
    sta f_1A9E,x
    cmp #$03
    bcs .carryset2
    inc f_1A86,x
    jmp .end
.carryset
    cmp #$f0
    bmi :+
    and #$0f
    sta variable27,x
    iny
    jmp part03
:
    sbc #$bf                    ; %1011 1111
    sta current_instrument,x
    inc variable09,x
    iny
    jmp part03
.carryset2
    lda variable21,x
    sta f_1A98,x
.end
    iny
    beq :+
    tya
    sta f_1AE6,x
    lda (zeropage),y
    cmp #$bf
    bne :++
:
    inc variable16,x
:
    lda variable27,x
    sta variable28,x

;##########################################################################################
part04:
    lda #$00
    sta variable26,x
    lda f_1A7A,x
    bpl :+
    jmp part05
:
    dec f_1A7A,x
    lda f_1A86,x
    beq :+
    jmp part05
:
    lda f_1A7A,x
    cmp #$01
    bne .skip2
    lda f_1A80,x
    cmp #$02
    bmi .skip1
    ldy current_instrument,x
    lda instrument_hd,y
    bpl .skip1
    and #$20                    ; %0010 0000
    bne :+
    lda cmd_table_2
    sta sidreg05,x
:
    lda instrument_hr8sr,y
    sta sidreg06,x
.skip1
    lda #$fe
    sta sidreg04gate,x
    jmp part06
.skip2
    cmp #$ff
    beq :+
    jmp part05
:
    lda variable09,x
    beq :+
    ldy current_instrument,x
    lda instrument_ad,y
    sta instr_ad_hold,x
    lda instrument_sr,y
    sta instr_sr_hold,x
    lda f_1A92,x
    bmi :+
    lda #$00
    sta f_1A92,x
:
    lda f_1A98,x
    sta f_1AD4,x
    lda f_1A9E,x
    clc
    adc f_1AD4,x
    sta f_1A8C,x
    ldy f_1A92,x
    bmi :+
    txa
    sta f_1ABC,x
    lda #$00
    sta f_1AC2,x
:
    ldy current_instrument,x
    lda instrument_wp,y
    sta hold_instr_wp,x
    lda instr_ad_hold,x
    sta sidreg05,x
    lda instr_sr_hold,x
    sta sidreg06,x
    lda instrument_pp,y
    beq .skip4
    bpl :+
    and #$0f
    sta sidreg03,x
    lda #$00
    sta sidreg02,x
    jmp .skip3
:
    asl a
    asl a
.skip3
    sta f_1B5E,x
    lda #$00
    sta f_1B64,x
.skip4
    lda instrument_fp,y
    beq :+
    asl a
    asl a
    sty zeropage
    ldy variable22,x
    sta f_1B12,y
    lda #$00
    sta f_1B0E,y
    ldy zeropage
:
    lda #$00
    sta variable09,x
    sta f_1B88,x
    lda #$80
    sta chordtable_pointer,x
    lda instrument_hd,y
    and #$0f
    sta f_1B04,x
    lda #$00
    sta f_1AF8,x
    lda instrument_hd,y
    and #$c0
    cmp #$40
    beq :+
    lda instrument_hw,y
    ora #$01
    sta sidreg04,x
    inc variable26,x
:
    lda #$ff
    sta sidreg04gate,x
    lda #$00
    sta f_1A80,x
    ldy f_1A92,x
    bmi :+
    sta f_1A92,x
:
    jmp part07

;##########################################################################################
part05:
    ldy f_1B58,x
    dec f_1B64,x
    bpl .skip2
    lda f_1B5E,x
    sta f_1B58,x
    tay
    lda pulsetable+2,y
    cmp #$ff
    beq :+
    sta zeropage
    and #$f0
    sta sidreg02,x
    lda zeropage
    and #$0f
    sta sidreg03,x
:
    lda pulsetable,y
    and #$7f
    sta f_1B64,x
    lda pulsetable+3,y
    bne :+
    lda f_1B5E,x
    clc
    adc #$04
    jmp .skip1
:
    cmp #$7f
    bne :+
    lda #$00
    jmp .skip1
:
    asl a
    asl a
.skip1
    sta f_1B5E,x
.skip2
    lda pulsetable,y
    bmi :+
    lda sidreg02,x
    clc
    adc pulsetable+1,y
    sta sidreg02,x
    bcc .skip3
    inc sidreg03,x
    jmp .skip3
:
    lda sidreg02,x
    sec
    sbc pulsetable+1,y
    sta sidreg02,x
    bcs .skip3
    dec sidreg03,x
.skip3
    lda f_1A92,x
    bne :+
    jmp part06
:
    cmp #$01
    bne :+
    lda f_1ABC,x
    clc
    adc f_1B4C,x
    sta f_1ABC,x
    lda f_1AC2,x
    adc f_1B52,x
    sta f_1AC2,x
    jmp part06
:
    cmp #$02
    bne :+
    lda f_1ABC,x
    sec
    sbc f_1B4C,x
    sta f_1ABC,x
    lda f_1AC2,x
    sbc f_1B52,x
    sta f_1AC2,x
    jmp part06
:
    cmp #$03
    beq :+
    jmp part06
:
    ldy f_1A8C,x
    sec
    lda frequency_lowbyte+1,y
    sbc frequency_lowbyte,y
    sta zeropage
    lda frequency_highbyte+1,y
    sbc frequency_highbyte,y
    sta zeropage+1
    lda f_1B34,x
    clc
    adc f_1B28,x
    tay
    lda #$00
    sta f_1B34,x
:
    dey
    bmi :+
    lsr zeropage+1
    ror zeropage
    jmp :-
:
    lda zeropage
    clc
    adc f_1B3A,x
    sta zeropage
    lda zeropage+1
    adc f_1B40,x
    sta zeropage+1
    lda f_1B3A,x
    clc
    adc f_1B46,x
    sta f_1B3A,x
    lda f_1B40,x
    adc #$00
    sta f_1B40,x
    lda f_1B22,x
    and #$01
    bne :+
    lda f_1ABC,x
    clc
    adc zeropage
    sta f_1ABC,x
    lda f_1AC2,x
    adc zeropage+1
    sta f_1AC2,x
    jmp .end
:
    lda f_1ABC,x
    sec
    sbc zeropage
    sta f_1ABC,x
    lda f_1AC2,x
    sbc zeropage+1
    sta f_1AC2,x
.end
    clc
    lda f_1B1C,x
    adc #$01
    cmp f_1B2E,x
    bcc :+
    inc f_1B22,x
    lda #$00
:
    sta f_1B1C,x

;######################################################################################3###
part06
    lda variable26,x
    beq :+
    jmp part07
:
    dec f_1AF8,x
    bpl .skip3
    lda f_1B04,x
    sta f_1AF8,x
    ldy hold_instr_wp,x
    cpy #$ff                    ; %1111 1111
    bne :+
    jmp part07
:
    lda wavetable_left,y
    sta wavetable_pointer,x
    lda wavetable_right,y
    cmp #$10                    ; %0001 0000
    bcc .skip1
    cmp #$e0                    ; %1110 0000
    bcc :+
    and #$0f                    ; %0000 1111
:
    sta sidreg04,x
.skip1
    lda wavetable_left+1,y
    cmp #$7e                    ; %0111 1110
    beq .skip2
    iny
    cmp #$7f                    ; %0111 1111
    bne :+
    lda wavetable_right,y
    tay
:
    lda wavetable_right,y
    beq .skip2
    cmp #$10                    ; %0001 0000
    bcs .skip2
    sta f_1AF8,x
.skip2
    tya
    sta hold_instr_wp,x
    ldy chordtable_pointer,x
    bmi .skip3
    lda chord_table,y
    cmp #$40
    bcc :+
    ora #$80
:
    sta f_1B88,x
    inc chordtable_pointer,x
    lda chord_table+1,y
    bpl .skip3
    and #$7f                    ; %0111 1111
    sta chordtable_pointer,x
.skip3
    lda wavetable_pointer,x
    bpl :+
    and #$7f                    ; %0111 1111
    tay
    lda frequency_lowbyte,y
    sta sidreg00,x
    lda frequency_highbyte,y
    sta sidreg01,x
    jmp part07
:
    clc
    adc f_1A8C,x
    adc f_1B88,x
    tay
    lda frequency_lowbyte,y
    clc
    adc f_1ABC,x
    sta sidreg00,x
    lda frequency_highbyte,y
    adc f_1AC2,x
    sta sidreg01,x

;######################################################################################3###
part07:
    lda f_1A7A,x
    cmp #$ff
    beq :+
    jmp write_regs
:
    lda variable25,x
    bne :+
    jmp write_regs
:
    lda #$00
    sta variable25,x
    ldy f_1AAA,x
    cpy #$40
    bcs :+
    jmp .skip
:
    tya
    cmp #$60
    bcs :+
    and #$1f
    asl a
    asl a
    sta f_1B5E,x
    lda #$00
    sta f_1B64,x
    jmp write_regs
:
    cmp #$80
    bcs :+
    and #$1f
    asl a
    asl a
    ldy variable22,x
    sta f_1B12,y
    lda #$00
    sta f_1B0E,y
    jmp write_regs
:
    cmp #$a0
    bcs :+
    and #$1f                    ; %0001 1111
    tay
    lda chordtable_offset,y
    sta chordtable_pointer,x
    jmp write_regs
:
    cmp #$b0
    bcs :+
    asl a
    asl a
    asl a
    asl a
    sta zeropage
    lda sidreg05,x
    and #$0f
    ora zeropage
    sta sidreg05,x
    jmp write_regs
:
    cmp #$d0
    bcs :+
    asl a
    asl a
    asl a
    asl a
    sta zeropage
    lda sidreg06,x
    and #$0f
    ora zeropage
    sta sidreg06,x
    jmp write_regs
:
    cmp #$e0                    ; %1110 0000
    bcs :+
    and #$0f                    ; %0000 1111
    sta zeropage
    lda sidreg06,x
    and #$f0                    ; %1111 0000
    ora zeropage
    sta sidreg06,x
    jmp write_regs
:
    and #$0f                    ; %0000 1111
    sta variable05
    cmp #$02
    bcs :+
    tay
    lda chord_table,y
:
    sta variable18
    dec variable18
    jmp write_regs
.skip
    lda cmd_table_2,y
    sta zeropage
    lda cmd_table_1,y
    sta zeropage+1
    cmp #$03
    bcc :+
    jmp write_regs
:
    cmp #$00
    bne :+
    lda zeropage
    sta f_1B52,x
    lda cmd_table_3,y
    sta f_1B4C,x
    lda #$01
    sta f_1A92,x
    jmp write_regs
:
    cmp #$01
    bne :+
    lda zeropage
    sta f_1B52,x
    lda cmd_table_3,y
    sta f_1B4C,x
    lda #$02
    sta f_1A92,x
    jmp write_regs
:
    cmp #$02
    bne :++
    lda #$03
    sta f_1A92,x
    lda zeropage
    and #$0f
    sta f_1B46,x
    lda cmd_table_3,y
    and #$0f
    sta f_1B28,x
    lda cmd_table_3,y
    lsr a
    lsr a
    lsr a
    lsr a
    clc
    adc #$01
    sta f_1B2E,x
    lsr a
    bcc :+
    inc f_1B34,x
:
    sta f_1B1C,x
    lda #$00
    sta f_1B22,x
    sta f_1B3A,x
    sta f_1B40,x
:
    jmp write_regs

;######################################################################################3###
write_regs:
    ldy sidchannel,x
    lda sidreg00,x
    sta c_sid1+0,y          ; freq low byte
    lda sidreg01,x
    sta c_sid1+1,y          ; freq high byte
    lda sidreg06,x
    sta c_sid1+6,y          ; sustain release
    lda sidreg05,x
    sta c_sid1+5,y          ; attack decay
    lda sidreg02,x
    sta c_sid1+2,y          ; pulsewidth low byte
    lda sidreg03,x
    sta c_sid1+3,y          ; pulsewidth high nybble
    lda sidreg04,x
    and sidreg04gate,x
    sta c_sid1+4,y          ; control register
    lda f_1A7A,x
    cmp #$ff
    beq :+
    jmp write_filterregs
:
    dec f_1A7A,x
    lda f_1A86,x
    bne :+
    jmp write_filterregs
:
    lda f_1A98,x
    sta f_1AD4,x
    lda f_1A9E,x
    beq :+++
    cmp #$03
    bcc :+
    clc
    adc f_1AD4,x
    sta f_1A8C,x
    ldy f_1A92,x
    bmi :++
    lda #$00
    sta f_1ABC,x
    sta f_1AC2,x
    sta f_1A92,x
    jmp :+++
:
    tay
    lda gatemask,y
    sta sidreg04gate,x
:
    lda #$00
:
    sta f_1A86,x
write_filterregs:
    dex
    bmi :+
    jmp part01
:
    ldx #$01
.loop
    dec f_1B0E,x
    bpl .skip2
    lda f_1B12,x
    sta f_1B10,x
    tay
    lda filtertable,y
    bpl :+
    and #$70
    sta sidreg18B,x
    lda filtertable+1,y
    sta sidreg17,x
    lda #$00
:
    sta f_1B0E,x
    lda filtertable+1,y
    and #$03
    asl a
    sta f_1B14,x
    lda filtertable+1,y
    cmp #$80
    ror a
    cmp #$80
    ror a
    sta f_1B16,x
    lda filtertable+3,y
    bne :+
    lda f_1B12,x
    clc
    adc #$04
    jmp .skip1
:
    cmp #$7f
    bne :+
    lda #$00
    jmp .skip1
:
    asl a
    asl a
.skip1
    sta f_1B12,x
    lda filtertable+2,y
    cmp #$ff
    beq :+
    sta sidreg16,x
    lda #$00
    sta sidreg15,x
:
    jmp .skip3
.skip2
    lda f_1B14,x
    clc
    adc sidreg15,x
    cmp #$08
    and #$07
    sta sidreg15,x
    lda sidreg16,x
    adc f_1B16,x
    sta sidreg16,x
.skip3
    dex
    bmi :+
    jmp .loop
:
write_regs2:
    lda sidreg15
    sta c_sid1+$15            ; filter low nybble
    lda sidreg15+1
    sta c_sid2+$15
    lda sidreg16
    sta c_sid1+$16            ; filter high byte
    lda sidreg16+1
    sta c_sid2+$16
    lda sidreg17
    sta c_sid1+$17            ; filter resonance and control nybbles
    lda sidreg17+1
    sta c_sid2+$17
    lda sidvol
    ora sidreg18B
    sta c_sid1+$18            ; filter mode and master volume nybbles
    lda sidvol+1
    ora sidreg18B+1
    sta c_sid2+$18
    rts

;##########################################################################################
frequency_lowbyte:
    byte $16,$27,$38,$4b,$5f,$73,$8a,$a1,$ba,$d4,$f0,$0e,$2d,$4e,$71,$96
    byte $bd,$e7,$13,$42,$74,$a9,$e0,$1b,$5a,$9b,$e2,$2c,$7b,$ce,$27,$85
    byte $e8,$51,$c1,$37,$b4,$37,$c4,$57,$f5,$9c,$4e,$09,$d0,$a3,$82,$6e
    byte $68,$6e,$88,$af,$eb,$39,$9c,$13,$a1,$46,$04,$dc,$d0,$dc,$10,$5e
    byte $d6,$72,$38,$26,$42,$8c,$08,$b8,$a0,$b8,$20,$bc,$ac,$e4,$70,$4c
    byte $84,$18,$10,$70,$40,$70,$40,$78,$58,$c8,$e0,$98,$08,$30,$20,$2e

frequency_highbyte:
    byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02
    byte $02,$02,$03,$03,$03,$03,$03,$04,$04,$04,$04,$05,$05,$05,$06,$06
    byte $06,$07,$07,$08,$08,$09,$09,$0a,$0a,$0b,$0c,$0d,$0d,$0e,$0f,$10
    byte $11,$12,$13,$14,$15,$17,$18,$1a,$1b,$1d,$1f,$20,$22,$24,$27,$29
    byte $2b,$2e,$31,$34,$37,$3a,$3e,$41,$45,$49,$4e,$52,$57,$5c,$62,$68
    byte $6e,$75,$7c,$83,$8b,$93,$9c,$a5,$af,$b9,$c4,$d0,$dd,$ea,$f8,$fd
;##########################################################################################

sidvol              byte $08,$0f

bitmask             byte $01,$02,$04,$01,$02,$04
variable22          byte $00,$00,$01,$01
gatemask            byte $01,$fe,$ff
sidchannel          byte <c_sid1+$00,<c_sid1+$07,<c_sid1+$0e
                    byte <c_sid2+$00,<c_sid2+$07,<c_sid2+$0e
pattern_hi_hold     byte $00,$00,$00,$00,$00,$00
pattern_lo_hold     byte $00,$00,$00,$00,$00,$00
pattern_hi          byte $00,$00,$00,$00,$00,$00
pattern_lo          byte $00,$00,$00,$00,$00,$00
variable05          byte $00
variable18          byte $00
chord_table_column  byte $00
variable16          byte $00,$00,$00,$00,$00,$00
variable21          byte $00,$00,$00,$00,$00,$00
variable09          byte $00,$00,$00,$00,$00,$00
variable25          byte $00,$00,$00,$00,$00,$00
variable26          byte $00,$00,$00,$00,$00,$00
variable27          byte $00,$00,$00,$00,$00,$00
variable28          byte $00,$00,$00,$00,$00,$00
f_1A7A              byte $00,$00,$00,$00,$00,$00
f_1A80              byte $00,$00,$00,$00,$00,$00
f_1A86              byte $00,$00,$00,$00,$00,$00
f_1A8C              byte $00,$00,$00,$00,$00,$00
f_1A92              byte $00,$00,$00,$00,$00,$00
f_1A98              byte $00,$00,$00,$00,$00,$00
f_1A9E              byte $00,$00,$00,$00,$00,$00
current_instrument  byte $00,$00,$00,$00,$00,$00
f_1AAA              byte $00,$00,$00,$00,$00,$00
instr_ad_hold       byte $00,$00,$00,$00,$00,$00
instr_sr_hold       byte $00,$00,$00,$00,$00,$00
f_1ABC              byte $00,$00,$00,$00,$00,$00
f_1AC2              byte $00,$00,$00,$00,$00,$00
sidreg00            byte $00,$00,$00,$00,$00,$00
sidreg01            byte $00,$00,$00,$00,$00,$00
f_1AD4              byte $00,$00,$00,$00,$00,$00
sidreg04gate        byte $00,$00,$00,$00,$00,$00
pattern_index       byte $00,$00,$00,$00,$00,$00
f_1AE6              byte $00,$00,$00,$00,$00,$00
sidreg04            byte $00,$00,$00,$00,$00,$00
wavetable_pointer   byte $00,$00,$00,$00,$00,$00
f_1AF8              byte $00,$00,$00,$00,$00,$00
hold_instr_wp       byte $00,$00,$00,$00,$00,$00
f_1B04              byte $00,$00,$00,$00,$00,$00
sidreg18B           byte $00,$00
sidreg16            byte $00,$00
f_1B0E              byte $00,$00
f_1B10              byte $00,$00
f_1B12              byte $00,$00
f_1B14              byte $00,$00
f_1B16              byte $00,$00
sidreg15            byte $00,$00
sidreg17            byte $00,$00
f_1B1C              byte $00,$00,$00,$00,$00,$00
f_1B22              byte $00,$00,$00,$00,$00,$00
f_1B28              byte $00,$00,$00,$00,$00,$00
f_1B2E              byte $00,$00,$00,$00,$00,$00
f_1B34              byte $00,$00,$00,$00,$00,$00
f_1B3A              byte $00,$00,$00,$00,$00,$00
f_1B40              byte $00,$00,$00,$00,$00,$00
f_1B46              byte $00,$00,$00,$00,$00,$00
f_1B4C              byte $00,$00,$00,$00,$00,$00
f_1B52              byte $00,$00,$00,$00,$00,$00
f_1B58              byte $00,$00,$00,$00,$00,$00
f_1B5E              byte $00,$00,$00,$00,$00,$00
f_1B64              byte $00,$00,$00,$00,$00,$00
sidreg02            byte $00,$00,$00,$00,$00,$00
sidreg03            byte $00,$00,$00,$00,$00,$00
sidreg05            byte $00,$00,$00,$00,$00,$00
sidreg06            byte $00,$00,$00,$00,$00,$00
chordtable_pointer  byte $00,$00,$00,$00,$00,$00
f_1B88              byte $00,$00,$00,$00,$00,$00
