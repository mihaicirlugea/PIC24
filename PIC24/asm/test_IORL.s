; Instructiune specifica IOR #lit10,Wn
; INW0 = 0x8000, INW1 = 0x0000
    .text
    .global __reset
__reset:
LOOP:
    mov       0x1020, w1     ;INW0=8000
    mov       0x1022, w2     ;INW1=0000
    ior       #0x155,w2      ;w2=0155, N=0 Z=0 (caz nominal)
    mov       w2, 0x1024
    bra       N, STOP        ; no jump, N=0
    bra       Z, STOP        ; no jump, Z=0
    ior       #0x155,w1      ;w1=8155, N=1
    mov       w1, 0x1024
    bra       N, NEXT        ; jump to NEXT
    bra       STOP           ; jump to stop
NEXT:
    mov       0x1022, w3     ;w3=0000
    ior       #0x000,w3      ;w3=0000, Z=1
    mov       w3, 0x1024
    bra       Z, END         ; jump to END
STOP:
    bra       STOP           ; infinite loop
END:
    bra       LOOP           ; return to start
    .end
