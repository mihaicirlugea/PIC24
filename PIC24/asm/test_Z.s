; Secventa Z - indicatorul de zero
; INW0 = 0xffff, INW1 = 0x0001
    .text
    .global __reset
__reset:
LOOP:
    mov       0x1020, w1     ;INW0=ffff
    mov       0x1022, w2     ;INW1=0001
    add       w1,w2,w3       ;0000, Z=1
    add       w2,w2,w7       ;0002, Z=0
    sub       w2,w2,w4       ;0000, Z=1
    sub       w4,w2,w4       ;ffff, Z=0
    and       w1,w3,w5       ;0000, Z=1
    and       w1,w1,w5       ;ffff Z=0
    ior       w3,w3,w6       ;0000 Z=1
    ior       w1,w2,w6       ;FFFF Z=0
    mov       w1, 0x1024
    mov       w2, 0x1024
    mov       w3, 0x1024
    mov       w4, 0x1024
    mov       w5, 0x1024
    mov       w6, 0x1024
    bra       LOOP
    .end
