; Secventa N - indicatorul de semn
; INW0 = 0x7fff, INW1 = 0x0001
    .text
    .global __reset
__reset:
LOOP:
    mov       0x1020, w1     ;INW0=7fff
    mov       0x1022, w2     ;INW1=0001
    add       w1,w2,w3       ;8000, N=1
    add       w3,w3,w3       ;0000, N=0
    sub       w3,w2,w4       ;ffff, N=1
    sub       w4,w4,w3       ;0000, N=0
    and       w4,w4,w5       ;ffff, N=1
    and       w4,w2,w5       ;0001, N=0
    ior       w4,w1,w6       ;ffff, N=1
    ior       w1,w1,w6       ;7fff, N=0
    mov       w1, 0x1024
    mov       w2, 0x1024
    mov       w3, 0x1024
    mov       w4, 0x1024
    mov       w5, 0x1024
    mov       w6, 0x1024
    bra       LOOP
    .end
