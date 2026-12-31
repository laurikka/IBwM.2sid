;## wavetable left ###################################################
;## 00-5f transpose note
;## 80-df transpose absolute
;## 7e    loop last row
;## 7f    loop to row on wavetable right
;#####################################################################
;## wavetable right ##################################################
;## 00      nothing
;## 01-0f   override wave delay
;## 10-df   waveform 11=tri 21=saw 41=pulse 81=noise
;## e0-ef   gate etc. (e9 = test-bit)
;#####################################################################
;                        $00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0a,$0b,$0c,$0d,$0e,$0f,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1a,$1b,$1c,$1d,$1e,$1f,$20,$21,$22,$23,$24,$25
wavetable_left:     byte $00,$00,$7e,$00,$7e,$00,$7e,$df,$a2,$90,$88,$86,$83,$82,$81,$00,$7e,$00,$b0,$00,$00,$7e,$00,$8e,$00,$7e,$00,$00,$00,$7e,$00,$7e,$00,$00,$7e,$00,$00,$7e
wavetable_right:    byte $00,$13,$00,$10,$00,$41,$00,$81,$41,$40,$00,$00,$00,$00,$00,$00,$00,$81,$40,$80,$00,$00,$81,$20,$80,$00,$21,$02,$20,$00,$81,$00,$81,$80,$00,$11,$41,$00

;## filtertable #######################################################
;## aa init 90-f0 type 90=lp a0=bp b0=lp+bp c0=hp d0=lp+hp e0=bp+hp f0=lp+bp+hp
;##    prg  00-7f duration
;## bc init b=resonance c=channels 1=c1 2=c2 4=c3
;##    prg  add
;## dd 00-fe=filter cutoff, ff=continue
;## ee 00-3f=pointer, 7f=stop
;######################################################################
filtertable:
;         aa  bc  dd                      ee
    byte $7f,$00,$ff,$7f                        ; 00

    byte $00,$00,flt_m_1                ,$7f    ; 01    ---
    byte $00,$00,flt_m_1+flt_m_step     ,$7f    ; 02     .
    byte $00,$00,flt_m_1+flt_m_step*2   ,$7f    ; 03     .  calculated filter cutoffs
    byte $00,$00,flt_m_1+flt_m_step*3   ,$7f    ; 04     .
    byte $00,$00,flt_m_1+flt_m_step*4   ,$7f    ; 05     .
    byte $00,$00,flt_m_1+flt_m_step*5   ,$7f    ; 06     .
    byte $00,$00,flt_m_1+flt_m_step*6   ,$7f    ; 07     .
    byte $00,$00,flt_m_1+flt_m_step*7   ,$7f    ; 08     .
    byte $00,$00,flt_m_1+flt_m_step*8   ,$7f    ; 09     .
    byte $00,$00,flt_m_1+flt_m_step*9   ,$7f    ; 0a     .
    byte $00,$00,flt_m_1+flt_m_step*10  ,$7f    ; 0b     .
    byte $00,$00,flt_m_1+flt_m_step*11  ,$7f    ; 0c     .
    byte $00,$00,flt_m_1+flt_m_step*12  ,$7f    ; 0d     .
    byte $00,$00,flt_m_1+flt_m_step*13  ,$7f    ; 0e     .
    byte $00,$00,flt_m_1+flt_m_step*14  ,$7f    ; 0f    ---

    byte $b0,$b3,$ff,$7f                        ; 10    set lp+bp, resonance $3

    byte $b0,$11,$00,$00                        ; 11    drum09 filterfx
    byte $7f,$01,$ff,$00                        ; 12 
    byte $7f,$02,$ff,$00                        ; 13  
    byte $7f,$01,$ff,$7f                        ; 14  

    byte $90,$41,$92,$00                        ; 15    bdrum
    byte $00,$00,$0c,$00                        ; 16
    byte $00,$00,$08,$00                        ; 17
    byte $00,$00,$04,$00                        ; 18
    byte $00,$00,$03,$00                        ; 19
    byte $00,$00,$02,$00                        ; 1a
    byte $00,$00,$01,$7f                        ; 1b

    byte $00,$00,$20,$7f                        ; 1c     sid2 extra cutoffs
    byte $00,$00,$28,$7f                        ; 1d
    byte $00,$00,$30,$7f                        ; 1e
    byte $00,$00,$78,$7f                        ; 1f


    if STANDALONE=1   ; not needed for sid-version
;# override values for filter cutoff ##################################
filter_mid:
    byte flt_m_1                                ; 01    ---
    byte flt_m_1+flt_m_step                     ; 02     .
    byte flt_m_1+flt_m_step*2                   ; 03     .  calculated filter cutoffs
    byte flt_m_1+flt_m_step*3                   ; 04     .
    byte flt_m_1+flt_m_step*4                   ; 05     .
    byte flt_m_1+flt_m_step*5                   ; 06     .
    byte flt_m_1+flt_m_step*6                   ; 07     .
    byte flt_m_1+flt_m_step*7                   ; 08     .
    byte flt_m_1+flt_m_step*8                   ; 09     .
    byte flt_m_1+flt_m_step*9                   ; 0a     .
    byte flt_m_1+flt_m_step*10                  ; 0b     .
    byte flt_m_1+flt_m_step*11                  ; 0c     .
    byte flt_m_1+flt_m_step*12                  ; 0d     .
    byte flt_m_1+flt_m_step*13                  ; 0e     .
    byte flt_m_1+flt_m_step*14                  ; 0f    ---
    byte $ff
    byte $00,$ff,$ff,$ff                        ; drum09 filterfx
    byte $92,$0c,$08,$04,$03,$02,$01            ; bdrum
    byte $20,$28,$30,$78                        ; sid2 extra cutoffs

filter_low:
    byte flt_l_1                                ; 01    ---
    byte flt_l_1+flt_l_step                     ; 02     .
    byte flt_l_1+flt_l_step*2                   ; 03     .  calculated filter cutoffs
    byte flt_l_1+flt_l_step*3                   ; 04     .
    byte flt_l_1+flt_l_step*4                   ; 05     .
    byte flt_l_1+flt_l_step*5                   ; 06     .
    byte flt_l_1+flt_l_step*6                   ; 07     .
    byte flt_l_1+flt_l_step*7                   ; 08     .
    byte flt_l_1+flt_l_step*8                   ; 09     .
    byte flt_l_1+flt_l_step*9                   ; 0a     .
    byte flt_l_1+flt_l_step*10                  ; 0b     .
    byte flt_l_1+flt_l_step*11                  ; 0c     .
    byte flt_l_1+flt_l_step*12                  ; 0d     .
    byte flt_l_1+flt_l_step*13                  ; 0e     .
    byte flt_l_1+flt_l_step*14                  ; 0f    ---
    byte $ff
    byte $00,$ff,$ff,$ff                        ; drum09 filterfx
    byte $a0,$16,$10,$08,$06,$04,$03            ; bdrum
    byte $30,$38,$40,$88                        ; sid2 extra cutoffs

filter_high:
    byte flt_h_1                                ; 01    ---
    byte flt_h_1+flt_h_step                     ; 02     .
    byte flt_h_1+flt_h_step*2                   ; 03     .  calculated filter cutoffs
    byte flt_h_1+flt_h_step*3                   ; 04     .
    byte flt_h_1+flt_h_step*4                   ; 05     .
    byte flt_h_1+flt_h_step*5                   ; 06     .
    byte flt_h_1+flt_h_step*6                   ; 07     .
    byte flt_h_1+flt_h_step*7                   ; 08     .
    byte flt_h_1+flt_h_step*8                   ; 09     .
    byte flt_h_1+flt_h_step*9                   ; 0a     .
    byte flt_h_1+flt_h_step*10                  ; 0b     .
    byte flt_h_1+flt_h_step*11                  ; 0c     .
    byte flt_h_1+flt_h_step*12                  ; 0d     .
    byte flt_h_1+flt_h_step*13                  ; 0e     .
    byte flt_h_1+flt_h_step*14                  ; 0f    ---
    byte $ff
    byte $00,$ff,$ff,$ff                        ; drum09 filterfx
    byte $70,$08,$05,$04,$03,$02,$01            ; bdrum
    byte $10,$18,$20,$60                        ; sid2 extra cutoffs

    endif

;## pulsetable ######################################################
;## aa 00-7f duration +, 80-ff duration -
;## bb amount (+ or -)
;## cc 00-fe - pulse width, ff continue
;## dd 00-3f pointer, 7f stop
;######################################################################
pulsetable:
;         aa  bb  cc  dd
    byte $7f,$00,$ff,$7f    ; 00
    byte $00,$00,$88,$00    ; 01
    byte $0e,$60,$ff,$00    ; 02
    byte $8e,$60,$ff,$02    ; 03
    byte $00,$00,$06,$00    ; 04
    byte $30,$30,$ff,$00    ; 05
    byte $c0,$30,$ff,$04    ; 06
    byte $00,$00,$00

;########################################################################
chord_table:
    byte $04,$05,$04,$05,$80        ;$00
    byte $00,$00,$07,$0c,$86        ;$05
    byte $00,$00,$0c,$11,$8b        ;$0a
    byte $00,$00,$09,$0e,$90        ;$0f
    byte $00,$00,$0e,$13,$95        ;$14
    byte $00,$00,$13,$18,$9a        ;$19
    byte $00,$00,$08,$0d,$9f        ;$14
    byte $00,$00,$07,$0a,$a3        ;$23
    byte $00,$00,$0c,$0f,$a8        ;$28
    byte $00,$00,$09,$0c,$ad        ;$2d
    byte $00,$00,$0e,$11,$b2        ;$32
    byte $00,$00,$13,$16,$b7        ;$37
    byte $00,$00,$08,$0b,$bc        ;$3c
    byte $00,$00,$05,$09,$c1        ;$41
    byte $00,$00,$0a,$0e,$c6        ;$46
    byte $00,$00,$07,$0b,$cb        ;$4b
    byte $00,$00,$0c,$10,$d0        ;$50
    byte $00,$00,$11,$15,$d5,$00    ;$55
    byte $00,$06,$0a,$da            ;$5a
    byte $00,$07,$0c,$e0            ;$5f
    byte $00,$07,$0a,$e3            ;$63
    byte $00,$05,$09,$e7            ;$67
;########################################################################
chordtable_offset:
    byte $00,$05,$0a,$0f,$14,$19,$1e,$23,$28,$2d,$32,$37,$3c,$41,$46,$4b,$50,$55,$5a,$5f,$63,$67

;########################################################################
;## command table    ####################################################
;## 0 - slide up
;## 1 - slide up
;## 2 - hifi vibrato
;##         c = feel, d = speed, e = depth
;## 3 - detune
;## 4 - adsr
;## 5 - lofi vibrato
;##         bc = speed, de = depth
;## 6 - waveform    (00 de)
;## 7 - portamento on (speed)
;## 8 - portamento off

;                      0   1   2   3   4   5   6   7
cmd_table_1:    byte $00,$00,$01,$08,$02,$02,$02,$00    ; a
cmd_table_2:    byte $0f,$00,$00,$00,$00,$00,$00,$00    ; bc
cmd_table_3:    byte $00,$01,$01,$00,$24,$34,$33,$00    ; de

;## instruments #########################################################
; 0 - hardsync
; 1 - modulator
; 2 - bass
; 3 - bdrum
; 4 - snare
; 5 - hihat
; 6 - hihat open
; 7 - short saw
; 8 - clap
; 9 - short saw 2
; a - square
; b - square 2

; c - modulator init

;         0   1   2   3   4   5   6   7   8   9   a   b      c   d   e   f
;        hds mod bas bdr snr hic hio saw clp saw sqr sqr    init

instrument_ad:  ; attack, decay
    byte $19,$00,$19,$0f,$11,$11,$02,$07,$00,$21,$00,$00,   $f0,$f0,$f0,$f0
instrument_sr:  ; sustain, release
    byte $69,$00,$49,$09,$46,$f4,$18,$58,$65,$19,$39,$3c,   $00,$00,$00,$00
instrument_hd:  ; hard restart, delay
    byte $00,$00,$00,$80,$80,$80,$80,$80,$a0,$40,$40,$42,   $00,$00,$80,$40
instrument_hw:  ; hr ware
    byte $00,$00,$00,$80,$80,$80,$80,$40,$80,$40,$10,$10,   $00,$00,$80,$10
instrument_fp:  ; filter pointer
    byte $10,$00,$00,$15,$00,$00,$00,$00,$00,$00,$00,$00,   $00,$00,$15,$00
instrument_pp:  ; pulse pointer
    byte $00,$00,$01,$87,$00,$00,$00,$85,$00,$85,$04,$04,   $00,$01,$87,$04
instrument_hr8sr:; hr type 8 sustain, release
    byte $00,$00,$00,$00,$00,$00,$00,$16,$16,$16,$00,$00,   $00,$00,$00,$00
instrument_wp:  ; waveform pointer
    byte $01,$03,$05,$07,$11,$16,$1e,$1a,$20,$1a,$23,$23,   $03,$05,$07,$23

;########################################################################
pattern_pointer:
    byte <ch1_patterns
    byte <ch2_patterns
    byte <ch3_patterns
    byte <ch4_patterns
    byte <ch5_patterns
    byte <ch6_patterns

    byte >ch1_patterns
    byte >ch2_patterns
    byte >ch3_patterns
    byte >ch4_patterns
    byte >ch5_patterns
    byte >ch6_patterns

;########################################################################
pattern_low:
    byte <pat_noteoff           ; $00
    byte <pat_hardsync02        ; $01
    byte <pat_modulator02       ; $02
    byte <pat_bass01            ; $03
    byte <pat_bass02            ; $04
    byte <pat_bass03            ; $05
    byte <pat_modulator01       ; $06
    byte <pat_hardsync10        ; $07
    byte <pat_drum01            ; $08
    byte <pat_hardsync_init     ; $09
    byte <pat_bass_init         ; $0a
    byte <pat_modulator_init    ; $0b
    byte <pat_hardsync11        ; $0c
    byte <pat_shortsaw_04       ; $0d
    byte <pat_drum02            ; $0e
    byte <pat_hardsync03        ; $0f
    byte <pat_hardsync04        ; $10
    byte <pat_hardsync05        ; $11
    byte <pat_hardsync08        ; $12
    byte <pat_shortsaw_01       ; $13
    byte <pat_shortsaw_02       ; $14
    byte <pat_shortsaw_03       ; $15
    byte <pat_drum07            ; $16
    byte <pat_hardsync01        ; $17
    byte <pat_hardsync09        ; $18
    byte <pat_shortsaw2_01      ; $19
    byte <pat_hardsync06        ; $1a
    byte <pat_square2_01        ; $1b
    byte <pat_bass05            ; $1c
    byte 0                      ; $1d   not used
    byte <pat_square_init       ; $1e
    byte <pat_drum_init         ; $1f
    byte <pat_square2_02        ; $20
    byte <pat_square2_03        ; $21
    byte <pat_square01          ; $22
    byte <pat_drum03            ; $23
    byte <pat_modulator03       ; $24
    byte <pat_bass04            ; $25
    byte <pat_square02          ; $26
    byte <pat_square03          ; $27
    byte <pat_square04          ; $28
    byte <pat_drum08            ; $29
    byte <pat_drum09            ; $2a
    byte <pat_drum04            ; $2b
    byte <pat_hardsync07        ; $2c
    byte <pat_square05          ; $2d
    byte <pat_noteoff_2         ; $2e
    byte <pat_drum10            ; $2f
    byte <pat_drum05            ; $30
    byte <pat_drum06            ; $31

;########################################################################
pattern_high:
    byte >pat_noteoff           ; $00
    byte >pat_hardsync02        ; $01
    byte >pat_modulator02       ; $02
    byte >pat_bass01            ; $03
    byte >pat_bass02            ; $04
    byte >pat_bass03            ; $05
    byte >pat_modulator01       ; $06
    byte >pat_hardsync10        ; $07
    byte >pat_drum01            ; $08
    byte >pat_hardsync_init     ; $09
    byte >pat_bass_init         ; $0a
    byte >pat_modulator_init    ; $0b
    byte >pat_hardsync11        ; $0c
    byte >pat_shortsaw_04       ; $0d
    byte >pat_drum02            ; $0e
    byte >pat_hardsync03        ; $0f
    byte >pat_hardsync04        ; $10
    byte >pat_hardsync05        ; $11
    byte >pat_hardsync08        ; $12
    byte >pat_shortsaw_01       ; $13
    byte >pat_shortsaw_02       ; $14
    byte >pat_shortsaw_03       ; $15
    byte >pat_drum07            ; $16
    byte >pat_hardsync01        ; $17
    byte >pat_hardsync09        ; $18
    byte >pat_shortsaw2_01      ; $19
    byte >pat_hardsync06        ; $1a
    byte >pat_square2_01        ; $1b
    byte >pat_bass05            ; $1c
    byte 0                      ; $1d   not used
    byte >pat_square_init       ; $1e
    byte >pat_drum_init         ; $1f
    byte >pat_square2_02        ; $20
    byte >pat_square2_03        ; $21
    byte >pat_square01          ; $22
    byte >pat_drum03            ; $23
    byte >pat_modulator03       ; $24
    byte >pat_bass04            ; $25
    byte >pat_square02          ; $26
    byte >pat_square03          ; $27
    byte >pat_square04          ; $28
    byte >pat_drum08            ; $29
    byte >pat_drum09            ; $2a
    byte >pat_drum04            ; $2b
    byte >pat_hardsync07        ; $2c
    byte >pat_square05          ; $2d
    byte >pat_noteoff_2         ; $2e
    byte >pat_drum10            ; $2f
    byte >pat_drum05            ; $30
    byte >pat_drum06            ; $31

;########################################################################
ch1_patterns:
    byte $a0,$09    ; $00   hardsync_init
    byte     $00    ; $01   note_off
    byte     $00    ; $02   note_off
    byte     $00    ; $03   note_off
    byte     $00    ; $04   note_off
    byte $98,$17    ; $05   hardsync01
    byte $9d,$17    ; $06   hardsync01
    byte $98,$17    ; $07   hardsync01
    byte $99,$17    ; $08   hardsync01
    byte $a1,$17    ; $09   hardsync01
    byte $9f,$17    ; $0a   hardsync01
    byte $9e,$17    ; $0b   hardsync01
    byte $9d,$17    ; $0c   hardsync01
    byte $a4,$00    ; $0d   note_off
    byte     $00    ; $0e   note_off
    byte     $00    ; $0f   note_off
    byte     $00    ; $10   note_off
    byte $a1,$01    ; $11   hardsync02
    byte $a3,$01    ; $12   hardsync02
    byte $a8,$0f    ; $13   hardsync03
    byte $a9,$0f    ; $14   hardsync03
    byte $aa,$10    ; $15   hardsync04
    byte $ab,$11    ; $16   hardsync05
    byte $ad,$1a    ; $17   hardsync06
    byte $b1,$2c    ; $18   hardsync07
    byte $98,$12    ; $19   hardsync08
    byte $9d,$18    ; $1a   hardsync09
    byte $98,$12    ; $1b   hardsync08
    byte $99,$18    ; $1c   hardsync09
    byte     $12    ; $1d   hardsync08
    byte $9a,$18    ; $1e   hardsync09
    byte $9b,$12    ; $1f   hardsync08
    byte $9c,$18    ; $20   hardsync09
    byte $a0,$00    ; $21   note_off
    byte     $00    ; $22   note_off
    byte     $00    ; $23   note_off
    byte     $00    ; $24   note_off
    byte     $00    ; $25   note_off
    byte     $00    ; $26   note_off
    byte     $00    ; $27   note_off
    byte     $00    ; $28   note_off
    byte $a7,$07    ; $29   hardsync10
    byte $a5,$07    ; $2a   hardsync10
    byte $aa,$07    ; $2b   hardsync10
    byte $a0,$07    ; $2c   hardsync10
    byte $ae,$07    ; $2d   hardsync10
    byte $ac,$07    ; $2e   hardsync10
    byte $a7,$07    ; $2f   hardsync10
    byte $a5,$07    ; $30   hardsync10
    byte $a0,$00    ; $31   note_off
    byte     $00    ; $32   note_off
    byte     $00    ; $33   note_off
    byte     $00    ; $34   note_off
    byte     $0c    ; $35   hardsync11
    byte $9e,$0c    ; $36   hardsync11
    byte $9c,$0c    ; $37   hardsync11
    byte     $0c    ; $38   hardsync11
    byte $a0,$00    ; $39   note_off
    byte     $00    ; $3a   note_off
    byte     $00    ; $3b   note_off
    byte     $00    ; $3c   note_off
    byte     $00    ; $3d   note_off
    byte     $00    ; $3e   note_off
    byte     $00    ; $3f   note_off
    byte     $00    ; $40   note_off
    byte     $00    ; $41   note_off
    byte     $00    ; $42   note_off
    byte     $00    ; $43   note_off
    byte     $00    ; $44   note_off
    byte $a1,$01    ; $45   hardsync02
    byte $a3,$01    ; $46   hardsync02
    byte $a8,$0f    ; $47   hardsync03
    byte $a9,$0f    ; $48   hardsync03
    byte $aa,$10    ; $49   hardsync04
    byte $ab,$11    ; $4a   hardsync05
    byte $ad,$1a    ; $4b   hardsync06
    byte $b1,$2c    ; $4c   hardsync07
    byte $98,$12    ; $4d   hardsync08
    byte $9d,$12    ; $4e   hardsync08
    byte $98,$12    ; $4f   hardsync08
    byte $99,$12    ; $50   hardsync08
    byte     $18    ; $51   hardsync09
    byte $9a,$18    ; $52   hardsync09
    byte $9b,$18    ; $53   hardsync09
    byte $9c,$18    ; $54   hardsync09
    byte $98,$12    ; $55   hardsync08
    byte $99,$18    ; $56   hardsync09
    byte $97,$12    ; $57   hardsync08
    byte $9a,$18    ; $58   hardsync09
    byte $99,$12    ; $59   hardsync08
    byte $9a,$18    ; $5a   hardsync09
    byte $9f,$12    ; $5b   hardsync08
    byte     $18    ; $5c   hardsync09
    byte $a0,$00    ; $5d   note_off
    byte     $00    ; $5e   note_off
    byte     $00    ; $5f   note_off
    byte     $00    ; $60   note_off
    byte     $00    ; $61   note_off
    byte     $00    ; $62   note_off
    byte     $00    ; $63   note_off
    byte     $00    ; $64   note_off
    byte $a9,$26    ; $65   square02
    byte $a5,$27    ; $66   square03
    byte $9b,$27    ; $67   square03
    byte $94,$2d    ; $68   square05
    byte $a0,$2e    ; $69   noteoff_2
    byte     $00    ; $6a   note_off
    byte     $00    ; $6b   note_off
    byte $f0,$01    ; loop to $01
;########################################################################
ch2_patterns:
    byte $a0,$0a    ; $00   bass_init
    byte     $05    ; $01   bass03
    byte     $05    ; $02   bass03
    byte     $05    ; $03   bass03
    byte     $05    ; $04   bass03
    byte     $05    ; $05   bass03
    byte     $05    ; $06   bass03
    byte     $05    ; $07   bass03
    byte     $05    ; $08   bass03
    byte     $05    ; $09   bass03
    byte     $05    ; $0a   bass03
    byte     $05    ; $0b   bass03
    byte     $05    ; $0c   bass03
    byte     $05    ; $0d   bass03
    byte     $05    ; $0e   bass03
    byte     $05    ; $0f   bass03
    byte     $05    ; $10   bass03
    byte     $03    ; $11   bass01
    byte     $03    ; $12   bass01
    byte     $03    ; $13   bass01
    byte     $03    ; $14   bass01
    byte     $03    ; $15   bass01
    byte     $03    ; $16   bass01
    byte     $03    ; $17   bass01
    byte     $03    ; $18   bass01
    byte     $03    ; $19   bass01
    byte     $03    ; $1a   bass01
    byte     $03    ; $1b   bass01
    byte     $03    ; $1c   bass01
    byte     $03    ; $1d   bass01
    byte     $03    ; $1e   bass01
    byte     $03    ; $1f   bass01
    byte     $04    ; $20   bass02
    byte $a5,$1c    ; $21   bass05
    byte $a0,$03    ; $22   bass01
    byte $99,$03    ; $23   bass01
    byte $94,$03    ; $24   bass01
    byte $a0,$00    ; $25   note_off
    byte     $00    ; $26   note_off
    byte     $00    ; $27   note_off
    byte     $00    ; $28   note_off
    byte     $25    ; $29   bass04
    byte $aa,$25    ; $2a   bass04
    byte $a5,$25    ; $2b   bass04
    byte $a0,$25    ; $2c   bass04
    byte     $25    ; $2d   bass04
    byte $9e,$25    ; $2e   bass04
    byte $99,$25    ; $2f   bass04
    byte $94,$25    ; $30   bass04
    byte $aa,$00    ; $31   note_off
    byte     $00    ; $32   note_off
    byte     $00    ; $33   note_off
    byte     $00    ; $34   note_off
    byte     $00    ; $35   note_off
    byte     $00    ; $36   note_off
    byte     $00    ; $37   note_off
    byte     $00    ; $38   note_off
    byte $a0,$2f    ; $39   drum10
    byte     $2f    ; $3a   drum10
    byte     $2f    ; $3b   drum10
    byte     $2f    ; $3c   drum10
    byte     $2f    ; $3d   drum10
    byte     $2f    ; $3e   drum10
    byte     $2f    ; $3f   drum10
    byte     $2f    ; $40   drum10
    byte     $2f    ; $41   drum10
    byte     $2f    ; $42   drum10
    byte     $2f    ; $43   drum10
    byte     $2f    ; $44   drum10
    byte     $03    ; $45   bass01
    byte     $03    ; $46   bass01
    byte     $03    ; $47   bass01
    byte     $03    ; $48   bass01
    byte     $03    ; $49   bass01
    byte     $03    ; $4a   bass01
    byte     $03    ; $4b   bass01
    byte     $03    ; $4c   bass01
    byte     $03    ; $4d   bass01
    byte     $03    ; $4e   bass01
    byte     $03    ; $4f   bass01
    byte     $03    ; $50   bass01
    byte     $03    ; $51   bass01
    byte     $04    ; $52   bass02
    byte     $03    ; $53   bass01
    byte     $04    ; $54   bass02
    byte $ac,$03    ; $55   bass01
    byte $a7,$03    ; $56   bass01
    byte $a5,$03    ; $57   bass01
    byte $a0,$03    ; $58   bass01
    byte     $03    ; $59   bass01
    byte $9b,$03    ; $5a   bass01
    byte $99,$03    ; $5b   bass01
    byte $94,$03    ; $5c   bass01
    byte $a0,$00    ; $5d   note_off
    byte     $00    ; $5e   note_off
    byte     $00    ; $5f   note_off
    byte     $00    ; $60   note_off
    byte     $00    ; $61   note_off
    byte     $00    ; $62   note_off
    byte     $00    ; $63   note_off
    byte     $00    ; $64   note_off
    byte     $00    ; $65   note_off
    byte     $00    ; $66   note_off
    byte     $00    ; $67   note_off
    byte     $00    ; $68   note_off
    byte     $00    ; $69   note_off
    byte     $00    ; $6a   note_off
    byte     $00    ; $6b   note_off
    byte $f0,$01    ; loop to $01
;########################################################################
ch3_patterns:
    byte $a0,$0b    ; $00   modulator_init
    byte     $00    ; $01   note_off
    byte     $00    ; $02   note_off
    byte     $00    ; $03   note_off
    byte     $00    ; $04   note_off
    byte     $06    ; $05   modulator01
    byte     $06    ; $06   modulator01
    byte     $06    ; $07   modulator01
    byte     $06    ; $08   modulator01
    byte     $06    ; $09   modulator01
    byte     $06    ; $0a   modulator01
    byte     $06    ; $0b   modulator01
    byte     $06    ; $0c   modulator01
    byte     $00    ; $0d   note_off
    byte     $00    ; $0e   note_off
    byte     $00    ; $0f   note_off
    byte     $00    ; $10   note_off
    byte     $02    ; $11   modulator02
    byte     $02    ; $12   modulator02
    byte     $02    ; $13   modulator02
    byte     $02    ; $14   modulator02
    byte     $02    ; $15   modulator02
    byte     $02    ; $16   modulator02
    byte     $02    ; $17   modulator02
    byte     $02    ; $18   modulator02
    byte     $02    ; $19   modulator02
    byte     $02    ; $1a   modulator02
    byte     $02    ; $1b   modulator02
    byte     $02    ; $1c   modulator02
    byte     $02    ; $1d   modulator02
    byte     $02    ; $1e   modulator02
    byte     $02    ; $1f   modulator02
    byte     $02    ; $20   modulator02
    byte     $00    ; $21   note_off
    byte     $00    ; $22   note_off
    byte     $00    ; $23   note_off
    byte     $00    ; $24   note_off
    byte     $00    ; $25   note_off
    byte     $00    ; $26   note_off
    byte     $00    ; $27   note_off
    byte     $00    ; $28   note_off
    byte     $24    ; $29   modulator03
    byte     $24    ; $2a   modulator03
    byte     $24    ; $43   modulator03
    byte     $24    ; $2c   modulator03
    byte     $24    ; $2d   modulator03
    byte     $24    ; $2e   modulator03
    byte     $24    ; $2f   modulator03
    byte     $24    ; $30   modulator03
    byte     $00    ; $31   note_off
    byte     $00    ; $32   note_off
    byte     $00    ; $33   note_off
    byte     $00    ; $34   note_off
    byte     $24    ; $35   modulator03
    byte     $24    ; $36   modulator03
    byte $a7,$24    ; $37   modulator03
    byte $aa,$24    ; $38   modulator03
    byte $ac,$24    ; $39   modulator03
    byte $a0,$00    ; $3a   note_off
    byte     $00    ; $3b   note_off
    byte     $00    ; $3c   note_off
    byte     $00    ; $3d   note_off
    byte     $00    ; $3e   note_off
    byte     $00    ; $3f   note_off
    byte     $00    ; $40   note_off
    byte     $00    ; $41   note_off
    byte     $00    ; $42   note_off
    byte     $00    ; $43   note_off
    byte     $00    ; $44   note_off
    byte     $02    ; $45   modulator02
    byte     $02    ; $46   modulator02
    byte     $02    ; $47   modulator02
    byte     $02    ; $48   modulator02
    byte     $02    ; $49   modulator02
    byte     $02    ; $4a   modulator02
    byte     $02    ; $4b   modulator02
    byte     $02    ; $4c   modulator02
    byte     $02    ; $4d   modulator02
    byte     $02    ; $4e   modulator02
    byte     $02    ; $4f   modulator02
    byte     $02    ; $50   modulator02
    byte     $02    ; $51   modulator02
    byte     $02    ; $52   modulator02
    byte     $02    ; $53   modulator02
    byte     $02    ; $54   modulator02
    byte $a7,$02    ; $55   modulator02
    byte $a0,$02    ; $56   modulator02
    byte $ac,$02    ; $57   modulator02
    byte $a7,$02    ; $58   modulator02
    byte $a0,$02    ; $59   modulator02
    byte $9b,$02    ; $5a   modulator02
    byte $99,$02    ; $5b   modulator02
    byte $ac,$02    ; $5c   modulator02
    byte $a0,$02    ; $5d   modulator02
    byte     $00    ; $5e   note_off
    byte     $00    ; $5f   note_off
    byte     $00    ; $60   note_off
    byte $ac,$22    ; $61   square01
    byte $a0,$22    ; $62   square01
    byte $9b,$22    ; $63   square01
    byte $94,$22    ; $64   square01
    byte $a0,$00    ; $65   note_off
    byte     $00    ; $66   note_off
    byte     $00    ; $67   note_off
    byte     $00    ; $68   note_off
    byte     $00    ; $69   note_off
    byte     $00    ; $6a   note_off
    byte     $00    ; $6b   note_off
    byte $f0,$01    ; loop to $01

;########################################################################
ch4_patterns:
    byte $a0,$1f    ; $00   drum_init
    byte     $00    ; $01   note_off
    byte     $00    ; $02   note_off
    byte     $00    ; $03   note_off
    byte     $00    ; $04   note_off
    byte     $08    ; $05   drum01
    byte     $08    ; $06   drum01
    byte     $08    ; $07   drum01
    byte     $08    ; $08   drum01
    byte     $08    ; $09   drum01
    byte     $08    ; $0a   drum01
    byte     $08    ; $0b   drum01
    byte     $08    ; $0c   drum01
    byte     $08    ; $0d   drum01
    byte     $08    ; $0e   drum01
    byte     $08    ; $0f   drum01
    byte     $08    ; $10   drum01
    byte     $0e    ; $11   drum02
    byte     $0e    ; $12   drum02
    byte     $0e    ; $13   drum02
    byte     $0e    ; $14   drum02
    byte     $0e    ; $15   drum02
    byte     $0e    ; $16   drum02
    byte     $0e    ; $17   drum02
    byte     $2b    ; $18   drum04
    byte     $23    ; $19   drum03
    byte     $23    ; $1a   drum03
    byte     $23    ; $1b   drum03
    byte     $23    ; $1c   drum03
    byte     $23    ; $1d   drum03
    byte     $23    ; $1e   drum03
    byte     $23    ; $1f   drum03
    byte     $23    ; $20   drum03
    byte     $08    ; $21   drum01
    byte     $08    ; $22   drum01
    byte     $08    ; $23   drum01
    byte     $08    ; $24   drum01
    byte     $08    ; $25   drum01
    byte     $08    ; $26   drum01
    byte     $08    ; $27   drum01
    byte     $08    ; $28   drum01
    byte     $23    ; $29   drum03
    byte     $23    ; $2a   drum03
    byte     $23    ; $2b   drum03
    byte     $23    ; $2c   drum03
    byte     $23    ; $2d   drum03
    byte     $23    ; $2e   drum03
    byte     $23    ; $2f   drum03
    byte     $23    ; $30   drum03
    byte     $08    ; $31   drum01
    byte     $08    ; $32   drum01
    byte     $08    ; $33   drum01
    byte     $00    ; $34   note_off
    byte     $2a    ; $35   drum09
    byte     $16    ; $36   drum07
    byte     $16    ; $37   drum07
    byte     $16    ; $38   drum07
    byte     $30    ; $39   drum05
    byte $a5,$30    ; $3a   drum05
    byte $9b,$30    ; $3b   drum05
    byte     $30    ; $3c   drum05
    byte $a0,$30    ; $3d   drum05
    byte $9e,$30    ; $3e   drum05
    byte $a7,$30    ; $3f   drum05
    byte $9b,$30    ; $40   drum05
    byte $a0,$30    ; $41   drum05
    byte $9e,$30    ; $42   drum05
    byte $a7,$30    ; $43   drum05
    byte $9b,$30    ; $44   drum05
    byte $a0,$31    ; $45   drum06
    byte     $31    ; $46   drum06
    byte     $31    ; $47   drum06
    byte     $31    ; $48   drum06
    byte     $31    ; $49   drum06
    byte     $31    ; $4a   drum06
    byte     $31    ; $4b   drum06
    byte     $31    ; $4c   drum06
    byte     $23    ; $4d   drum03
    byte     $23    ; $4e   drum03
    byte     $23    ; $4f   drum03
    byte     $23    ; $50   drum03
    byte     $31    ; $51   drum06
    byte     $31    ; $52   drum06
    byte     $31    ; $53   drum06
    byte     $31    ; $54   drum06
    byte $ac,$31    ; $55   drum06
    byte $a7,$31    ; $56   drum06
    byte $a5,$31    ; $57   drum06
    byte $a0,$31    ; $58   drum06
    byte     $31    ; $59   drum06
    byte $9b,$31    ; $5a   drum06
    byte $99,$31    ; $5b   drum06
    byte $a0,$31    ; $5c   drum06
    byte     $31    ; $5d   drum06
    byte     $31    ; $5e   drum06
    byte     $31    ; $5f   drum06
    byte     $31    ; $60   drum06
    byte     $08    ; $61   drum01
    byte     $08    ; $62   drum01
    byte     $00    ; $63   note_off
    byte     $00    ; $64   note_off
    byte     $00    ; $65   note_off
    byte     $00    ; $66   note_off
    byte     $00    ; $67   note_off
    byte     $00    ; $68   note_off
    byte     $00    ; $69   note_off
    byte     $00    ; $6a   note_off
    byte     $00    ; $6b   note_off
    byte $f0,$01    ; loop to $01
;########################################################################
ch5_patterns:
    byte $a0,$1e    ; $00   square_init
    byte     $00    ; $01   note_off
    byte     $00    ; $02   note_off
    byte     $00    ; $03   note_off
    byte     $00    ; $04   note_off
    byte $ac,$22    ; $05   square01
    byte $a0,$22    ; $06   square01
    byte $9b,$22    ; $07   square01
    byte $94,$22    ; $08   square01
    byte $ac,$22    ; $09   square01
    byte $a0,$22    ; $0a   square01
    byte $9b,$22    ; $0b   square01
    byte $94,$22    ; $0c   square01
    byte $a0,$00    ; $0d   note_off
    byte     $00    ; $0e   note_off
    byte     $00    ; $0f   note_off
    byte     $00    ; $10   note_off
    byte     $00    ; $11   note_off
    byte     $00    ; $12   note_off
    byte     $00    ; $13   note_off
    byte     $00    ; $14   note_off
    byte     $29    ; $15   drum08
    byte     $29    ; $16   drum08
    byte     $29    ; $17   drum08
    byte     $29    ; $18   drum08
    byte     $16    ; $19   drum07
    byte     $16    ; $1a   drum07
    byte     $16    ; $1b   drum07
    byte     $16    ; $1c   drum07
    byte     $16    ; $1d   drum07
    byte     $16    ; $1e   drum07
    byte     $16    ; $1f   drum07
    byte     $16    ; $20   drum07
    byte     $00    ; $21   note_off
    byte     $00    ; $22   note_off
    byte     $00    ; $23   note_off
    byte     $00    ; $24   note_off
    byte     $1b    ; $25   square2_01
    byte     $20    ; $26   square2_02
    byte     $21    ; $27   square2_03
    byte     $00    ; $28   note_off
    byte     $00    ; $29   note_off
    byte     $00    ; $2a   note_off
    byte     $00    ; $2b   note_off
    byte     $00    ; $2c   note_off
    byte     $1b    ; $2d   square2_01
    byte     $20    ; $2e   square2_02
    byte     $21    ; $2f   square2_03
    byte     $21    ; $30   square2_03
    byte $ac,$22    ; $31   square01
    byte $a0,$22    ; $32   square01
    byte $9b,$22    ; $33   square01
    byte $94,$22    ; $34   square01
    byte $a0,$2f    ; $35   drum10
    byte     $2f    ; $36   drum10
    byte     $2f    ; $37   drum10
    byte     $2f    ; $38   drum10
    byte     $16    ; $39   drum07
    byte     $16    ; $3a   drum07
    byte     $16    ; $3b   drum07
    byte     $16    ; $3c   drum07
    byte     $16    ; $3d   drum07
    byte     $16    ; $3e   drum07
    byte     $16    ; $3f   drum07
    byte     $16    ; $40   drum07
    byte $ac,$22    ; $41   square01
    byte $a0,$22    ; $42   square01
    byte $9b,$22    ; $43   square01
    byte $94,$22    ; $44   square01
    byte $a0,$2f    ; $45   drum10
    byte     $2f    ; $46   drum10
    byte     $2f    ; $47   drum10
    byte     $2f    ; $48   drum10
    byte     $16    ; $49   drum07
    byte     $16    ; $4a   drum07
    byte     $16    ; $4b   drum07
    byte     $16    ; $4c   drum07
    byte     $2f    ; $4d   drum10
    byte     $2f    ; $4e   drum10
    byte     $2f    ; $4f   drum10
    byte     $2f    ; $50   drum10
    byte     $16    ; $51   drum07
    byte     $16    ; $52   drum07
    byte     $16    ; $53   drum07
    byte     $16    ; $54   drum07
    byte $a0,$1b    ; $55   square2_01
    byte     $20    ; $56   square2_02
    byte     $21    ; $57   square2_03
    byte     $00    ; $58   note_off
    byte     $1b    ; $59   square2_01
    byte     $20    ; $5a   square2_02
    byte     $21    ; $5b   square2_03
    byte     $00    ; $5c   note_off
    byte     $1b    ; $5d   square2_01
    byte     $20    ; $5e   square2_02
    byte     $21    ; $5f   square2_03
    byte     $00    ; $60   note_off
    byte     $1b    ; $61   square2_01
    byte     $20    ; $62   square2_02
    byte     $21    ; $63   square2_03
    byte     $00    ; $64   note_off
    byte     $1b    ; $65   square2_01
    byte     $20    ; $66   square2_02
    byte     $21    ; $67   square2_03
    byte     $00    ; $68   note_off
    byte     $00    ; $69   note_off
    byte     $00    ; $6a   note_off
    byte     $00    ; $6b   note_off
    byte $f0,$01    ; loop to $01
;########################################################################
ch6_patterns:
    byte $a9,$1e    ; $00   square_init
    byte     $26    ; $01   square02
    byte $a5,$27    ; $02   square03
    byte $9b,$27    ; $03   square03
    byte $94,$28    ; $04   square04
    byte $a0,$27    ; $05   square03
    byte $a7,$27    ; $06   square03
    byte $a0,$27    ; $07   square03
    byte $9b,$27    ; $08   square03
    byte $a0,$19    ; $09   shortsaw2_01
    byte $a5,$19    ; $0a   shortsaw2_01
    byte $a0,$19    ; $0b   shortsaw2_01
    byte $9b,$19    ; $0c   shortsaw2_01
    byte $a0,$19    ; $0d   shortsaw2_01
    byte     $19    ; $0e   shortsaw2_01
    byte     $19    ; $0f   shortsaw2_01
    byte     $19    ; $10   shortsaw2_01
    byte     $19    ; $11   shortsaw2_01
    byte     $19    ; $12   shortsaw2_01
    byte     $19    ; $13   shortsaw2_01
    byte     $19    ; $14   shortsaw2_01
    byte     $19    ; $15   shortsaw2_01
    byte     $19    ; $16   shortsaw2_01
    byte     $19    ; $17   shortsaw2_01
    byte     $19    ; $18   shortsaw2_01
    byte     $13    ; $19   shortsaw_01
    byte     $14    ; $1a   shortsaw_02
    byte     $15    ; $1b   shortsaw_03
    byte     $15    ; $1c   shortsaw_03
    byte     $13    ; $1d   shortsaw_01
    byte     $14    ; $1e   shortsaw_02
    byte     $15    ; $1f   shortsaw_03
    byte     $15    ; $20   shortsaw_03
    byte $94,$0d    ; $21   shortsaw_04
    byte     $0d    ; $22   shortsaw_04
    byte     $0d    ; $23   shortsaw_04
    byte     $0d    ; $24   shortsaw_04
    byte $a0,$0d    ; $25   shortsaw_04
    byte     $0d    ; $26   shortsaw_04
    byte     $0d    ; $27   shortsaw_04
    byte     $0d    ; $28   shortsaw_04
    byte     $0d    ; $29   shortsaw_04
    byte     $0d    ; $2a   shortsaw_04
    byte     $0d    ; $2b   shortsaw_04
    byte     $0d    ; $2c   shortsaw_04
    byte     $0d    ; $2d   shortsaw_04
    byte     $0d    ; $2e   shortsaw_04
    byte     $0d    ; $2f   shortsaw_04
    byte     $0d    ; $30   shortsaw_04
    byte     $19    ; $31   shortsaw2_01
    byte $a5,$19    ; $32   shortsaw2_01
    byte $a0,$19    ; $33   shortsaw2_01
    byte $9b,$19    ; $34   shortsaw2_01
    byte $a0,$00    ; $35   note_off
    byte     $00    ; $36   note_off
    byte     $00    ; $37   note_off
    byte     $00    ; $38   note_off
    byte     $13    ; $39   shortsaw_01
    byte     $14    ; $3a   shortsaw_02
    byte     $15    ; $3b   shortsaw_03
    byte     $15    ; $3c   shortsaw_03
    byte     $13    ; $3d   shortsaw_01
    byte     $14    ; $3e   shortsaw_02
    byte     $15    ; $3f   shortsaw_03
    byte     $15    ; $40   shortsaw_03
    byte     $0d    ; $41   shortsaw_04
    byte     $0d    ; $42   shortsaw_04
    byte     $0d    ; $43   shortsaw_04
    byte     $0d    ; $44   shortsaw_04
    byte     $19    ; $45   shortsaw2_01
    byte     $19    ; $46   shortsaw2_01
    byte     $19    ; $47   shortsaw2_01
    byte     $19    ; $48   shortsaw2_01
    byte     $19    ; $49   shortsaw2_01
    byte     $19    ; $4a   shortsaw2_01
    byte     $19    ; $4b   shortsaw2_01
    byte     $19    ; $4c   shortsaw2_01
    byte     $13    ; $4d   shortsaw_01
    byte     $14    ; $4e   shortsaw_02
    byte     $15    ; $4f   shortsaw_03
    byte     $15    ; $50   shortsaw_03
    byte     $13    ; $51   shortsaw_01
    byte     $14    ; $52   shortsaw_02
    byte     $15    ; $53   shortsaw_03
    byte     $15    ; $54   shortsaw_03
    byte $a0,$0d    ; $55   shortsaw_04
    byte     $0d    ; $56   shortsaw_04
    byte     $0d    ; $57   shortsaw_04
    byte     $0d    ; $58   shortsaw_04
    byte     $0d    ; $59   shortsaw_04
    byte     $0d    ; $5a   shortsaw_04
    byte     $0d    ; $5b   shortsaw_04
    byte     $0d    ; $5c   shortsaw_04
    byte     $13    ; $5d   shortsaw_01
    byte     $14    ; $5e   shortsaw_02
    byte     $15    ; $5f   shortsaw_03
    byte     $15    ; $60   shortsaw_03
    byte     $13    ; $61   shortsaw_01
    byte     $14    ; $62   shortsaw_02
    byte     $15    ; $63   shortsaw_03
    byte     $15    ; $64   shortsaw_03
    byte     $00    ; $65   note_off
    byte     $00    ; $66   note_off
    byte     $00    ; $67   note_off
    byte     $00    ; $68   note_off
    byte     $00    ; $69   note_off
    byte     $00    ; $6a   note_off
    byte $a9,$00    ; $6b   note_off
    byte $f0,$01    ; loop to pattern

;########################################################################
;# pattern data #########################################################
;########################################################################
;# $c0 - instrument
;# $f0 - how many rows after until new command
;# $60 - effect column active
;# $bf - pattern end
;# $01 - note off
;# $02 - note on

;# command table:
;#      00-3f   - command table
;#      40-5f   - pulse table
;#      60-7f   - filter table
;#      81-9f   - chord table
;#      a0-af   - attack
;#      b0-bf   - decay
;#      c0-cf   - sustain
;#      d0-df   - release
;#      e0-ef   - global volume
;#      f0-ff   - song speed
;########################################################################
;########################################################################
pat_hardsync_init:
    byte $cc,$f0,$6a,$f1    ; $60+$0a A#0   set tempo   modulator init
    byte         $60,$70    ;         ---   flt $10     filter init
    byte     $fd,$60,$65    ;         ---   flt $05
    byte     $bf

pat_bass_init:
    byte $cd,$f0,$0c        ;     $0c C-1               bass init
    byte     $fe,$01        ;         ===          
    byte     $bf

pat_modulator_init:
    byte $cc,$f1,$0c        ;     $0c C-1               modulator init
    byte     $fd,$01        ;         ===
    byte     $bf

pat_drum_init:
    byte $ce,$f0,$0c        ;     $0c C-1               bdrum init
    byte         $61,$81    ;         ===   chr $21
    byte     $fd,$60,$7d    ;         ---   flt $1d
    byte     $bf

pat_square_init:
    byte $cf,$f0,$30        ;     $30 C-4               square init
    byte     $fe,$01        ;         ===          
    byte     $bf

;########################################################################
;########################################################################
pat_noteoff:
    byte     $f0,$01        ;         ===
    byte     $fe,$60,$03    ;         ---    cmd  $03   portamento off
    byte     $bf

pat_noteoff_2:                              ; shorter pattern to compensate misalignment
    byte     $f1,$00        ;         ---   ; of ch1
                            ;         ---
    byte     $fb,$01        ;         ===
    byte     $bf

;########################################################################
;########################################################################
pat_bass01:
    byte $c2,$f0,$7f,$02    ; $60+$1f G-2   cmd  $02    bass
    byte     $f1,$60,$03    ;         ---   cmd  $03
                            ;         ---
    byte     $f0,$01        ;         ===
    byte     $f1,$62,$01    ;         +++   cmd  $01
                            ;         ---
    byte     $f0,$7d,$03    ; $60+$1d F-2   cmd  $03
    byte         $01        ;         ===
    byte         $62,$01    ;         +++   cmd  $01
    byte         $61,$03    ;         ===   cmd  $03
    byte         $62,$01    ;         +++   cmd  $01
    byte         $61,$02    ;         ===   cmd  $02
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $62,$03    ;         +++   cmd  $03
    byte         $61,$01    ;         ===   cmd  $01
    byte     $bf

pat_bass02:
    byte $c2,$f0,$7f,$02    ; $60+$1f G-2   cmd  $02    bass
    byte     $f1,$60,$03    ;         ---   cmd  $03
                            ;         ---
    byte     $f0,$01        ;         ===
    byte     $f3,$62,$01    ;         +++   cmd  $01
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $f0,$7d,$03    ; $60+$1d F-2   cmd  $03
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$02        ;         +++
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $bf

pat_bass03:
    byte $c2,$f1,$1f        ; $1f     G-2               bass
                            ;         ---
    byte         $60,$06    ;         ---   cmd $06
                            ;         ---
    byte         $01        ;         ===
                            ;         ---
    byte     $f0,$1f        ; $1f     G-2
    byte     $f3,$60,$06    ;         ---   cmd $06
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $f2,$60,$05    ;         ---   cmd $05
                            ;         ---
                            ;         ---
    byte     $f1,$01        ;         ===
                            ;         ---
    byte     $bf

pat_bass04:
    byte     $f3,$00        ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
    byte $c2,$f0,$78,$03    ; $60+$18 C-2   cmd $03     bass
    byte     $f6,$61,$dd    ;         ===   rel $0d
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $f3,$60,$dc    ;         ---   rel $0c
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $bf

pat_bass05:
    byte $c2,$f0,$7f,$62    ; $60+$1f G-2   flt  $02    bass
    byte     $f1,$60,$03    ;         ---   cmd  $03
                            ;         ---
    byte     $f0,$01        ;         ===
    byte     $f1,$62,$01    ;         +++   cmd  $01
                            ;         ---
    byte     $f0,$7d,$03    ; $60+$1d F-2   cmd  $03
    byte         $01        ;         ===
    byte         $62,$01    ;         +++   cmd  $01
    byte         $61,$03    ;         ===   cmd  $03
    byte         $62,$01    ;         +++   cmd  $01
    byte         $61,$02    ;         ===   cmd  $02
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $62,$03    ;         +++   cmd  $03
    byte         $61,$01    ;         ===   cmd  $01
    byte     $bf

;########################################################################
;########################################################################
pat_modulator01:
    byte $c1,$f1,$73,$01    ; $60+$13 G-1   cmd $01     modulator
                            ;         ---
    byte     $f0,$60,$02    ;         ---   cmd $02
    byte         $60,$01    ;         ---   cmd $01
    byte     $f3,$60,$07    ;         ---   cmd $07
                            ;         ---
                            ;         ---
                            ;         ---
    byte         $60,$02    ;         ---   cmd $02
                            ;         ---
                            ;         ---
                            ;         ---
    byte         $60,$01    ;         ---   cmd $01
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $bf

pat_modulator02:
    byte $c1,$f0,$73,$02    ; $60+$13 G-1   cmd  $02    modulator
    byte         $60,$01    ;         ---   cmd  $01
    byte         $60,$02    ;         ---   cmd  $02
    byte         $60,$07    ;         ---   cmd  $07
    byte         $60,$01    ;         ---   cmd  $01
    byte         $60,$07    ;         ---   cmd  $07
    byte     $f1,$71,$01    ; $60+$11 F-1   cmd  $01
                            ;         ---
    byte     $f2,$60,$02    ;         ---   cmd  $02
                            ;         ---
                            ;         ---
    byte         $60,$01    ;         ---   cmd  $01
                            ;         ---
                            ;         ---
    byte     $f1,$60,$07    ;         ---   cmd  $07
                            ;         ---
    byte     $bf

pat_modulator03:
    byte $c1,$f0,$6c,$02    ; $60+$0c C-1   cmd $02     modulator
    byte         $60,$01    ;         ---   cmd $01
    byte         $60,$02    ;         ---   cmd $02
    byte         $60,$07    ;         ---   cmd $07
    byte         $60,$01    ;         ---   cmd $01
    byte     $f2,$60,$07    ;         ---   cmd $07
                            ;         ---
                            ;         ---
    byte         $60,$02    ;         ---   cmd $02
                            ;         ---
                            ;         ---
    byte         $60,$01    ;         ---   cmd $01
                            ;         ---
                            ;         ---
    byte     $f1,$60,$07    ;         ---   cmd $07
                            ;         ---
    byte     $bf

;########################################################################
;########################################################################
pat_hardsync01:
    byte $c0,$f3,$8b,$65    ; $60+$2b G-3   flt $05     hardsync
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $f1,$01        ;         ===
                            ;         ---
    byte     $f7,$2b        ;         G-3
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $f1,$01        ;         ===
                            ;         ---
    byte     $bf

pat_hardsync02:
    byte $c0,$f2,$8b,$64    ; $60+$2b A-3    flt $04    hardsync
                            ;         ---
                            ;         ---
    byte     $f0,$01        ;         ===
    byte     $f1,$02        ;         +++
                            ;         ---
    byte     $f0,$29        ;         F-3
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte $bf

pat_hardsync03:
    byte $c0,$f2,$8b,$65    ; $60+$2b A-3   flt $05     hardsync
                            ;         ---
                            ;         ---
    byte     $f0,$01        ;         ===
    byte     $f1,$02        ;         +++
                            ;         ---
    byte     $f0,$29        ;     $29 G-3
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte     $bf

pat_hardsync04:
    byte $c0,$f2,$8b,$67    ; $60+$2b A-3   flt $07     hardsync
                            ;         ---
                            ;         ---
    byte     $f0,$01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $29        ;     $29 G-3
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte     $bf

pat_hardsync05:
    byte $c0,$f2,$8b,$68    ; $60+$2b A-3   flt $08     hardsync
                            ;         ---
                            ;         ---
    byte     $f0,$01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $29        ;     $29 G-3
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte     $bf

pat_hardsync06:
    byte $c0,$f2,$8b,$6a    ; $60+$2b G-3   flt $0a     hardsync
    byte     $f0,$01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $29        ;     $29 F-3
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte         $02        ;         +++
    byte         $01        ;         ===
    byte     $bf

pat_hardsync07:
    byte $c0,$f1,$8b,$6b    ; $60+$2b G-3   flt $0b     hardsync
                            ;         ---
    byte     $f0,$60,$6b    ;         ---   flt $0b
    byte         $01        ;         ===
    byte         $62,$6c    ;         +++   flt $0c
    byte         $01        ;         ===
    byte         $89,$6c    ; $60+$2b F-3   flt $0c
    byte         $01        ;         ===
    byte         $62,$6d    ;         +++   flt $0d
    byte         $01        ;         ===
    byte         $62,$6d    ;         +++   flt $0d
    byte         $01        ;         ===
    byte         $62,$6e    ;         +++   flt $0e
    byte         $01        ;         ===
    byte         $62,$6f    ;         +++   flt $0f
    byte         $01        ;         ===
    byte     $bf

pat_hardsync08:
    byte $c0,$f0,$2b        ;     $2b A-3                hardsync
    byte         $60,$6b    ;         ---   flt $0b
    byte         $60,$61    ;         ---   flt $01
    byte         $61,$62    ;         ===   flt $02
    byte         $62,$6b    ;         +++   flt $0b
    byte         $60,$69    ;         ---   flt $09
    byte         $89,$65    ; $60+$29 G-3   flt $05
    byte         $61,$64    ;         ===   flt $04
    byte         $62,$69    ;         +++   flt $09
    byte         $61,$6a    ;         ===   flt $0a
    byte         $62,$62    ;         +++   flt $02
    byte         $61,$61    ;         ===   flt $01
    byte         $62,$69    ;         +++   flt $09
    byte         $61,$6a    ;         ===   flt $0a
    byte         $62,$6c    ;         +++   flt $0c
    byte             $01    ;         ===
    byte $bf

pat_hardsync09:
    byte $c0,$f0,$2b        ;     $2b G-3               hardsync
    byte     $f1,$60,$65    ;         ---   flt $05
                            ;         ---
    byte     $f0,$01        ;         ===
    byte     $f3,$62,$69    ;         +++   flt $09
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $f0,$89,$6b    ; $60+$29 F-3   flt $0b
    byte         $01        ;         ===
    byte         $62,$6c    ;         +++   flt $0c
    byte         $01        ;         ===
    byte     $f3,$62,$60    ;         +++   flt $00
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $bf

pat_hardsync10:
    byte $c0,$f0,$24        ;     $24 D-3               hardsync
    byte         $60,$6b    ;         ---   flt $0b
    byte         $60,$61    ;         ---   flt $01
    byte         $61,$62    ;         ===   flt $02
    byte         $62,$6b    ;         +++   flt $0b
    byte         $60,$69    ;         ---   flt $09
    byte         $89,$65    ; $60+$29 G-3   flt $05
    byte         $61,$64    ;         ===   flt $04
    byte         $62,$69    ;         +++   flt $09
    byte         $61,$6a    ;         ===   flt $0a
    byte         $62,$65    ;         +++   flt $05
    byte         $61,$63    ;         ===   flt $03
    byte         $62,$69    ;         +++   flt $09
    byte         $61,$6a    ;         ===   flt $0a
    byte         $62,$6c    ;         +++   flt $0c
    byte         $61,$6d    ;         ===   flt $0d
    byte     $bf

pat_hardsync11:
    byte $c0,$f3,$29        ;     $29 F-3               hardsync
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $f0,$1d        ;     $1d F-2
    byte     $fa,$01        ;         ===
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $bf

;########################################################################
;########################################################################
pat_square01:
    byte $ca,$f0,$90,$05    ; $60+$30 C-4   cmd $05     square
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$8b,$05    ; $60+$2b G-3   cmd $05
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$8e,$05    ; $60+$2e A#3   cmd $05
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$89,$05    ; $60+$29 F-3   cmd $05
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $bf

pat_square02:
    byte $ca,$f0,$91,$04    ; $60+$31 C#4   cmd $04     square
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$8c,$04    ; $60+$2c G#3   cmd $04
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$8e,$04    ; $60+$2e A#3   cmd $04
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$89,$04    ; $60+$29 F-3   cmd $04
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $bf

pat_square03:
    byte $ca,$f0,$90,$04    ; $60+$30 C-4   cmd $04     square
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$8b,$04    ; $60+$2b G-3   cmd $04
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$8e,$04    ; $60+$2e A#3   cmd $04
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$89,$04    ; $60+$29 F-3   cmd $04
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $bf

pat_square04:
    byte $ca,$f0,$92,$04    ; $60+$32 D-4   cmd $04     square
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$8b,$04    ; $60+$2b G-3   cmd $04
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$90,$04    ; $60+$30 C-4   cmd $04
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$8b,$04    ; $60+$2b G-3   cmd $04
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $bf

pat_square05:
    byte $ca,$f0,$92,$04    ; $60+$32 D-4   cmd $04     square
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$8b,$05    ; $60+$2b G-3   cmd $05
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f0,$8e,$06    ; $60+$2e A#3   cmd $06
    byte     $f2,$01        ;         ===
                            ;         ---
                            ;         ---
    byte     $f1,$89,$06    ; $60+$29 F-3   cmd $06
    byte                    ;         ---
    byte         $60,$dc    ;         ---   rel $0c
                            ;         ---
    byte     $bf

pat_square2_01:
    byte $cb,$f0,$90,$93    ; $60+$30 C-4   crh $13     square 2
    byte     $fe,$01        ;         ===
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $bf

pat_square2_02:
    byte $cb,$f0,$90,$94    ; $60+$30 C-4   chr $14     square 2
    byte     $fe,$01        ;         ===
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $bf

pat_square2_03:
    byte $cb,$f0,$90,$95    ; $60+$30 C-4   chr $15     square 2
    byte $fe,$61,$dd        ;         ===   rel $0d
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $bf

;########################################################################
;########################################################################
pat_shortsaw_01:  
    byte $c7,$f1,$9c,$81    ; $60+$3c C-5   chr $01     short saw
                            ;         ---
    byte         $97,$82    ; $60+$37 G-4   chr $02
                            ;         ---
    byte         $9a,$83    ; $60+$3a A#4   chr $03
                            ;         ---
    byte         $95,$84    ; $60+$35 F-4   chr $04
                            ;         ---
    byte         $97,$82    ; $60+$37 G-4   chr $02
                            ;         ---
    byte         $90,$85    ; $60+$30 C-4   chr $05
                            ;         ---
    byte         $9a,$83    ; $60+$3a A#4   chr $03
                            ;         ---
    byte         $9b,$86    ; $60+$3b B-4   chr $06
                            ;         ---
    byte     $bf

pat_shortsaw_02:
    byte $c7,$f1,$9c,$87    ; $60+$3c C-5   chr $07     short saw
                            ;         ---
    byte         $97,$88    ; $60+$37 G-4   chr $08
                            ;         ---
    byte         $9a,$89    ; $60+$29 A#4   chr $09
                            ;         ---
    byte         $95,$8a    ; $60+$2a F-4   chr $0a
                            ;         ---
    byte         $97,$88    ; $60+$28 G-4   chr $08
                            ;         ---
    byte         $90,$8b    ; $60+$2b C-4   chr $0b
                            ;         ---
    byte         $9a,$89    ; $60+$29 A#4   chr $09
                            ;         ---
    byte         $9b,$8c    ; $60+$2c B-4   chr $0c
                            ;         ---
    byte     $bf

pat_shortsaw_03:
    byte $c7,$f1,$9c,$8d    ; $60+$3c C-5   chr $0d     short saw
                            ;         ---
    byte         $97,$8e    ; $60+$37 G-4   chr $0e
                            ;         ---
    byte         $9a,$8f    ; $60+$3a A#4   chr $0f
                            ;         ---
    byte         $95,$90    ; $60+$35 F-4   chr $10
                            ;         ---
    byte         $97,$8e    ; $60+$37 G-4   chr $0e
                            ;         ---
    byte         $90,$91    ; $60+$31 C-4   chr $11
                            ;         ---
    byte         $9a,$8f    ; $60+$2f A#4   chr $0f
                            ;         ---
    byte         $9b,$92    ; $60+$32 B-4   chr $12
                            ;         ---
    byte     $bf

pat_shortsaw_04:
    byte $c7,$f1,$3c        ;     $3c C-5               short saw
                            ;         ---
    byte         $37        ;     $37 G-4
                            ;         ---
    byte         $3a        ;     $3a A#4
                            ;         ---
    byte         $35        ;     $35 F-4
                            ;         ---
    byte         $37        ;     $37 G-4
                            ;         ---
    byte         $30        ;     $30 C-4
                            ;         ---
    byte         $3a        ;     $3a A#4
                            ;         ---
    byte         $3b        ;     $3b B-4
                            ;         ---
    byte         $bf

pat_shortsaw2_01:
    byte $c9,$f1,$90,$04    ; $60+$30 C-4   cmd $04     short saw 2
                            ;         ---
    byte         $9c,$04    ; $60+$3c C-5   cmd $04
                            ;         ---
    byte         $8b,$04    ; $60+$2b G-3   cmd $04
                            ;         ---
    byte         $97,$04    ; $60+$37 G-4   cmd $04
                            ;         ---
    byte         $8e,$04    ; $60+$2e A#3   cmd $04
                            ;         ---
    byte         $9a,$04    ; $60+$3a A#4   cmd $04
                            ;         ---
    byte         $89,$04    ; $60+$29 F-3   cmd $04
                            ;         ---
    byte         $95,$04    ; $60+$35 F-4   cmd $04
                            ;         ---
    byte     $bf

;########################################################################
;########################################################################
pat_drum01:
    byte $c3,$f5,$07        ;     $07 G-0               bdrum
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $f9,$07        ;     $07 G-0
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $bf

pat_drum02:
    byte $c3,$f3,$07        ;     $07 G-0               bdrum
                            ;         ---
                            ;         ---
                            ;         ---
    byte $c4,$f1,$bb,$7f    ; $60+$5b G-7   flt $1f     snare
                            ;         ---
    byte $c3,$f3,$07        ;     $07 G-0               bdrum
                            ;         ---
                            ;         ---
                            ;         ---
    byte $c4,$f5,$bb,$7f    ; $60+$5b G-7   flt $1f     snare
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $bf

pat_drum03:
    byte $c3,$f5,$07        ;     $07 G-0               bdrum
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $f1,$07        ;     $07 G-0
                            ;         ---
    byte $c4,    $bb,$7f    ; $60+$5b G-7   flt $1f     snare
                            ;         ---
    byte $c3,$f3,$07        ;     $07 G-0               bdrum
                            ;         ---
                            ;         ---
                            ;         ---
    byte $c4,$f1,$bb,$7f    ; $60+$5b G-7   flt $1f     snare
                            ;         ---
    byte     $bf

pat_drum04:
    byte $c3,$f5,$07        ; $60+$07 G-0               bdrum
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $f3,$07        ;     $07 G-0
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $f0,$07        ;     $07 G-0
    byte $c4,    $bb,$62    ; $60+$5b G-7   flt $02     snare
    byte         $bb,$63    ; $60+$5b G-7   flt $03
    byte         $bb,$65    ; $60+$5b G-7   flt $05
    byte         $bb,$68    ; $60+$5b G-7   flt $08
    byte         $bb,$6b    ; $60+$5b G-7   flt $0b
    byte     $bf

pat_drum05:
    byte $c3,$f1,$0c        ; $60+$0c C-1               bdrum
                            ;         ---
    byte         $01        ;         ===
                            ;         ---
    byte $c4,    $af,$7e    ; $60+$4f G-6  flt $1e      snare
                            ;         ---
    byte $c3,    $73,$7c    ; $60+$13 G-1  flt $1c      bdrum
                            ;         ---
    byte         $01        ;         ===
                            ;         ---
    byte     $f0,$76,$7e    ; $60+$16 A#1  flt $1e
    byte         $61,$d6    ;         ===  rel $06
    byte $c4,$f1,$af,$7d    ; $60+$4f G-6  flt $1d      snare
                            ;         ---
    byte $c3,$f0,$71,$68    ; $60+$13 G-1  flt $08      bdrum
    byte         $61,$d6    ;         ===  rel $06
    byte     $bf

pat_drum06:
    byte $c3,$f1,$13        ; $60+$13 G-1               bdrum
                            ;         ---
    byte         $01        ;         ===
                            ;         ---
    byte $c4,    $af,$7e    ; $60+$4f G-6  flt $1e      snare
                            ;         ---
    byte $c3,    $71,$7c    ; $60+$11 F-1  flt $1c      bdrum
                            ;         ---
    byte         $01        ;         ===
                            ;         ---
    byte     $f0,$71,$7e    ; $60+$11 F-1  flt $1e
    byte         $61,$d6    ;         ===  rel $06
    byte $c4,$f1,$af,$7c    ; $60+$4f G-6  flt $1c      snare
                            ;         ---
    byte $c3,$f0,$71,$68    ; $60+$11 F-1  flt $08      bdrum
    byte         $61,$d6    ;         ===  rel $06
    byte     $bf

pat_drum07:
    byte $c5,$f1,$5b        ;     $5b G-7               hihat 
                            ;         ---
    byte     $f0,$5b        ;     $5b G-7
    byte $c4,$f1,$5b        ;     $5b G-7               snare
                            ;         ---
    byte $c8,$f0,$5b        ;     $5b G-7               clap
    byte $c5,$f1,$5b        ;     $5b G-7               hihat
                            ;         ---
    byte $c4,    $5b        ;     $5b G-7               snare
    byte $c6,    $5b        ;     $5b G-7               hihat open
    byte $c4,    $5b        ;     $5b G-7               snare
    byte $c6,$f0,$5b        ;     $5b G-7               hihat open
    byte $c4,    $5b        ;     $5b G-7               snare
    byte $bf

pat_drum08:
    byte $c5,$f3,$5b        ;     $5b G-7               hihat
                            ;         ---
                            ;         ---
                            ;         ---
    byte         $5b        ;     $5b G-7
                            ;         ---
                            ;         ---
                            ;         ---
    byte     $f1,$5b        ;     $5b G-7
                            ;         ---
    byte $c6,    $5b        ;     $5b G-7               hihat open
                            ;         ---
    byte $c4,    $5b        ;     $5b G-7               snare
                            ;         ---
    byte $c6,$f0,$5b        ;     $5b G-7               hihat open
    byte $c4,    $5b        ;     $5b G-7               snare
    byte     $bf

pat_drum09:
    byte $c5,$f1,$bb,$71    ; $60+$5b G-7   flt $11     hihat
                            ;         ---
    byte     $f0,$5b        ;     $5b G-7
    byte $c4,$f1,$5b        ;     $5b G-7               snare
                            ;         ---
    byte $c8,$f0,$5b        ;     $5b G-7               clap
    byte $c5,$f1,$5b        ;     $5b G-7               hihat
                            ;         ---
    byte $c4,    $5b        ;     $5b G-7               snare
                            ;         ---
    byte $c6,    $5b        ;     $5b G-7               hihat open
                            ;         ---
    byte $c4,    $5b        ;     $5b G-7               snare
                            ;         ---
    byte $c6,$f0,$5b        ;     $5b G-7               hihat open
    byte $c4,    $5b        ;     $5b G-7               snare
    byte     $bf

pat_drum10:
    byte $c5,$f2,$5b        ;     $5b G-7               hihat
                            ;         ---
                            ;         ---
    byte $c4,$f0,$5b        ;     $5b G-7               snare
    byte $c6,$f1,$b6,$c3    ; $60+$56 D-7  sus $03      hihat open
                            ;         ---
    byte $c5,$f2,$5b        ;     $5b G-7               hihat
                            ;         ---
                            ;         ---
    byte $c4,$f0,$5b        ;     $5b G-7               snare
    byte $c5,$f1,$5b        ;     $5b G-7               hihat
                            ;         ---
    byte $c6,    $b6,$c3    ; $60+$56 D-7  sus $03      hihat open
                            ;         ---
    byte     $f0,$01        ;         ===
    byte         $5b        ;     $5b G-7
    byte     $bf
