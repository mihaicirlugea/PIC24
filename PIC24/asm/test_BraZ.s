; Salt conditionat BRA Z, Expr
; INW0 = 0xffff, INW1 = 0x0001
    .text
    .global __reset
__reset:
LOOP:
    mov       0x1020, w1     ;INW0=ffff
    mov       0x1022, w2     ;INW1=0001
    add       w2,w2,w7       ;0002, Z=0
    bra       Z, STOP        ; no jump
    add       w1,w2,w3       ;0000, Z=1
    mov       w3, 0x1024
    bra       Z, END         ; jump to END
STOP:
    bra       STOP           ; infinite loop
END:
    bra       LOOP           ; return to start
    .end
