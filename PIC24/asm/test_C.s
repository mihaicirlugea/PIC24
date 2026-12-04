; Secventa C - indicatorul de transport
; INW0 = 0xffff, INW1 = 0x0001
    .text
    .global __reset
__reset:
LOOP:
    mov       0x1020, w1     ;INW0=ffff
    mov       0x1022, w2     ;INW1=0001
    add       w1,w2,w3       ;0000, C=1
    and       w1,w2,w5       ;C nemodificat
    add       w3,w2,w3       ;0001, C=0
    sub       w3,w2,w4       ;0000, C=1
    ior       w1,w2,w6       ;C nemodificat
    sub       w4,w2,w4       ;ffff, C=0
    mov       w1, 0x1024
    mov       w2, 0x1024
    mov       w3, 0x1024
    mov       w4, 0x1024
    mov       w5, 0x1024
    mov       w6, 0x1024
    bra       LOOP
    .end
