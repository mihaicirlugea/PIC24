; Instructiune specifica SUBR Wb,#lit5,Wd
; INW0 = 0x8000, INW1 = 0x0005
    .text
    .global __reset
__reset:
LOOP:
    mov       0x1020, w1     ;INW0=8000
    mov       0x1022, w2     ;INW1=0005
    subr      w2,#0x15,w3    ;w3=0010, 15h-05h, N=0 OV=0 Z=0 C=1 (caz nominal)
    mov       w3, 0x1024
    bra       N, STOP        ; no jump, N=0
    subr      w2,#0x05,w4    ;w4=0000, 05h-05h, Z=1 C=1
    mov       w4, 0x1024
    bra       Z, NEXT1       ; jump to NEXT1
    bra       STOP           ; jump to stop
NEXT1:
    subr      w3,#0x05,w5    ;w5=fff5, 05h-10h, N=1 C=0 (imprumut)
    mov       w5, 0x1024
    bra       C, STOP        ; no jump, C=0
    bra       N, NEXT2       ; jump to NEXT2
    bra       STOP           ; jump to stop
NEXT2:
    subr      w1,#0x00,w6    ;w6=8000, 00h-8000h, OV=1 N=1 C=0
    mov       w6, 0x1024
    bra       OV, END        ; jump to END
STOP:
    bra       STOP           ; infinite loop
END:
    bra       LOOP           ; return to start
    .end
