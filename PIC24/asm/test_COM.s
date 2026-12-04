; Instructiune specifica COM Ws,Wd
; INW0 = 0xffff, INW1 = 0x0000
    .text
    .global __reset
__reset:
LOOP:
    mov       0x1020, w1     ;INW0=ffff
    mov       0x1022, w2     ;INW1=0000
    com       w1,w3          ;w3=0000, not(ffff), N=0 Z=1 (caz nominal)
    mov       w3, 0x1024
    bra       N, STOP        ; no jump, N=0
    bra       Z, NEXT        ; jump to NEXT
    bra       STOP           ; jump to stop
NEXT:
    com       w2,w4          ;w4=ffff, not(0000), N=1 Z=0
    mov       w4, 0x1024
    bra       Z, STOP        ; no jump, Z=0
    bra       N, END         ; jump to END
STOP:
    bra       STOP           ; infinite loop
END:
    bra       LOOP           ; return to start
    .end
