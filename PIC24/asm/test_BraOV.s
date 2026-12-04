; Salt conditionat BRA OV, Expr
; INW0 = 0x7fff, INW1 = 0x0001
    .text
    .global __reset
__reset:
LOOP:
    mov       0x1020, w1     ;INW0=7fff
    mov       0x1022, w2     ;INW1=0001
    add       w2,w2,w7       ;0002, OV=0
    bra       OV, STOP       ; no jump
    add       w1,w2,w3       ;8000, OV=1
    mov       w3, 0x1024
    bra       OV, END        ; jump to END
STOP:
    bra       STOP           ; infinite loop
END:
    bra       LOOP           ; return to start
    .end
