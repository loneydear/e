; hello.asm — "Hello, World!" for the Commodore 64
; Assembled with ca65, linked with ld65 (part of cc65 toolchain)
;
; Prints a message using the C64 KERNAL ROM CHROUT routine ($FFD2),
; then loops forever.

.segment "BASIC"
        ; SYS 2064 — tiny BASIC stub so you can type RUN
        .byte $0b,$08           ; next line pointer (0x080B)
        .byte $0a,$00           ; line number 10
        .byte $9e               ; BASIC token for SYS
        .byte $20,"2064"        ; " 2064"
        .byte $00               ; end of line
        .byte $00,$00           ; end of BASIC program

.segment "CODE"

CHROUT  = $FFD2                 ; KERNAL: output a character
GETIN   = $FFE4                 ; KERNAL: read a keypress (non-blocking)

start:
        ldx #0
loop:
        lda message,x           ; load next character
        beq done                ; zero byte = end of string
        jsr CHROUT              ; print it
        inx
        bne loop
done:
        jsr GETIN               ; wait for any key
        beq done
        rts                     ; return to BASIC

message:
        .byte 13                ; carriage return (move to new line)
        .byte "HELLO, WORLD!"
        .byte 13
        .byte 0                 ; null terminator
