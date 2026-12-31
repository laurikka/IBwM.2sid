;# sid header file #####################################################################
;    org $1000-$7c
    ascii "PSID"                            ; magicid PSID or RSID
    byte 0,3                                ; version 3
    byte 0,$7c                              ; dataoffset - $76 for v1, 7c for v2 and v3
    byte $00,$00                            ; load address if no header
    byte $10,$00                            ; init address
    byte $10,$03                            ; playaddress
    byte 0,1                                ; songs
    byte 0,1                                ; startsong
    byte 0,0,0,0                            ; speed bit per song, 0 vblank, 1 cia
;    org $1000-$7c+$16
    org $16
    ascii "IBwM"                            ; title,    31 characters
    org $36
    ascii "Laurikka"                        ; author,   31 characters
    org $56
    ascii "2026 Laurikka"                   ; released, 31 characters
    org $76
    byte 0,%10010100                        ; v2 flags, bits 4-5: 01 MOS6581, 10 = MOS8580
                                            ; v3 flags, bits 6-7: 01 MOS6581, 10 = MOS8580
    byte 0                                  ; v2 startpage
    byte 0                                  ; v2 pagelength
    byte $42                                ; second sid address
    byte 0                                  ; reserved, leave at 0
;##########################################################################################
