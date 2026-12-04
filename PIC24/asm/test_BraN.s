; Salt conditionat BRA N, Expr
; INW0 = 0x7fff, INW1 = 0x0001
    .text
    .global __reset
__reset:
LOOP:
    mov       0x1020, w1     ;INW0=7fff
    mov       0x1022, w2     ;INW1=0001
    add       w2,w2,w7       ;0002, N=0
    bra       N, STOP        ; no jump
    add       w1,w2,w3       ;8000, N=1
    mov       w3, 0x1024
    bra       N, END         ; jump to END
STOP:
    bra       STOP           ; infinite loop
END:
    bra       LOOP           ; return to start
    .end
