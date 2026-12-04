; Instructiune specifica LSR Wb,Wns,Wnd
; INW0 = 0xffff, INW1 = 0x0001
    .text
    .global __reset
__reset:
LOOP:
    mov       0x1020, w1     ;INW0=ffff
    mov       0x1022, w2     ;INW1=0001
    lsr       w1,w2,w3       ;w3=7fff, ffff deplasat cu 1, N=0 Z=0 (caz nominal)
    mov       w3, 0x1024
    bra       N, STOP        ; no jump, N=0
    bra       Z, STOP        ; no jump, Z=0
    sub       w2,w2,w4       ;w4=0000, numar de deplasari zero
    lsr       w1,w4,w5       ;w5=ffff, deplasare cu 0 pozitii, N=1
    mov       w5, 0x1024
    bra       N, NEXT        ; jump to NEXT
    bra       STOP           ; jump to stop
NEXT:
    lsr       w2,w2,w6       ;w6=0000, 0001 deplasat cu 1, Z=1
    mov       w6, 0x1024
    bra       Z, END         ; jump to END
STOP:
    bra       STOP           ; infinite loop
END:
    bra       LOOP           ; return to start
    .end
