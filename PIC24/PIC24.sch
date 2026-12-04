VERSION 6
BEGIN SCHEMATIC
    BEGIN ATTR DeviceFamilyName "spartan3"
        DELETE all:0
        EDITNAME all:0
        EDITTRAIT all:0
    END ATTR
    BEGIN NETLIST
        SIGNAL Clk
        SIGNAL INW0(15:0)
        SIGNAL INW1(15:0)
        SIGNAL OUTW0(15:0)
        SIGNAL New_PC(5:0)
        SIGNAL Instr(23:0)
        SIGNAL Instr(18:16)
        SIGNAL Instr(15:0)
        SIGNAL Instr(8:4)
        SIGNAL RegDest
        SIGNAL RegSrc
        SIGNAL LitSrc
        SIGNAL MemWr
        SIGNAL Mem2Reg
        SIGNAL RegWr
        SIGNAL Branch
        SIGNAL ALUOP(2:0)
        SIGNAL CE_NF
        SIGNAL CE_OVF
        SIGNAL CE_ZF
        SIGNAL CE_CF
        SIGNAL NF
        SIGNAL OVF
        SIGNAL ZF
        SIGNAL CF
        SIGNAL RdReg1(3:0)
        SIGNAL WrReg(3:0)
        SIGNAL Lit(15:0)
        SIGNAL RdData1(15:0)
        SIGNAL RdData2(15:0)
        SIGNAL WRData(15:0)
        SIGNAL ALU_Out(15:0)
        SIGNAL MemOut(15:0)
        SIGNAL PC(5:1)
        SIGNAL PC(5:0)
        SIGNAL Instr(18:15)
        SIGNAL Instr(14:11)
        SIGNAL Instr(3:0)
        SIGNAL Instr(10:7)
        SIGNAL Instr(4:0)
        SIGNAL Instr(13:4)
        SIGNAL Instr(23:19)
        PORT Input Clk
        PORT Input INW0(15:0)
        PORT Input INW1(15:0)
        PORT Output OUTW0(15:0)
        BEGIN BLOCKDEF ALU
            TIMESTAMP 2026 8 31 16 12 45
            RECTANGLE N 64 -576 320 0 
            LINE N 64 -544 0 -544 
            LINE N 64 -480 0 -480 
            LINE N 64 -416 0 -416 
            LINE N 64 -352 0 -352 
            LINE N 64 -288 0 -288 
            RECTANGLE N 0 -236 64 -212 
            LINE N 64 -224 0 -224 
            RECTANGLE N 0 -172 64 -148 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            LINE N 320 -544 384 -544 
            LINE N 320 -416 384 -416 
            LINE N 320 -288 384 -288 
            LINE N 320 -160 384 -160 
            RECTANGLE N 320 -44 384 -20 
            LINE N 320 -32 384 -32 
        END BLOCKDEF
        BEGIN BLOCKDEF ctrl
            TIMESTAMP 2026 8 31 16 12 46
            RECTANGLE N 64 -768 320 0 
            RECTANGLE N 0 -748 64 -724 
            LINE N 64 -736 0 -736 
            LINE N 320 -736 384 -736 
            LINE N 320 -672 384 -672 
            LINE N 320 -608 384 -608 
            LINE N 320 -544 384 -544 
            LINE N 320 -480 384 -480 
            LINE N 320 -416 384 -416 
            LINE N 320 -352 384 -352 
            LINE N 320 -288 384 -288 
            LINE N 320 -224 384 -224 
            LINE N 320 -160 384 -160 
            LINE N 320 -96 384 -96 
            RECTANGLE N 320 -44 384 -20 
            LINE N 320 -32 384 -32 
        END BLOCKDEF
        BEGIN BLOCKDEF DataMem
            TIMESTAMP 2026 8 31 16 12 46
            RECTANGLE N 64 -384 368 0 
            LINE N 64 -352 0 -352 
            LINE N 64 -288 0 -288 
            RECTANGLE N 0 -236 64 -212 
            LINE N 64 -224 0 -224 
            RECTANGLE N 0 -172 64 -148 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 368 -364 432 -340 
            LINE N 368 -352 432 -352 
            RECTANGLE N 368 -44 432 -20 
            LINE N 368 -32 432 -32 
        END BLOCKDEF
        BEGIN BLOCKDEF File_Regs
            TIMESTAMP 2026 8 31 16 12 46
            RECTANGLE N 64 -384 384 0 
            LINE N 64 -352 0 -352 
            LINE N 64 -288 0 -288 
            RECTANGLE N 0 -236 64 -212 
            LINE N 64 -224 0 -224 
            RECTANGLE N 0 -172 64 -148 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 384 -364 448 -340 
            LINE N 384 -352 448 -352 
            RECTANGLE N 384 -44 448 -20 
            LINE N 384 -32 448 -32 
        END BLOCKDEF
        BEGIN BLOCKDEF MUX_Lit
            TIMESTAMP 2026 8 31 16 12 47
            RECTANGLE N 64 -192 320 0 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -172 384 -148 
            LINE N 320 -160 384 -160 
        END BLOCKDEF
        BEGIN BLOCKDEF MUX2V16
            TIMESTAMP 2026 8 31 16 12 47
            RECTANGLE N 64 -192 320 0 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -172 384 -148 
            LINE N 320 -160 384 -160 
        END BLOCKDEF
        BEGIN BLOCKDEF MUX2V4
            TIMESTAMP 2026 8 31 16 12 48
            RECTANGLE N 64 -192 320 0 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -172 384 -148 
            LINE N 320 -160 384 -160 
        END BLOCKDEF
        BEGIN BLOCKDEF PC_Update
            TIMESTAMP 2026 8 31 16 12 48
            RECTANGLE N 64 -512 320 0 
            LINE N 64 -480 0 -480 
            LINE N 64 -416 0 -416 
            LINE N 64 -352 0 -352 
            LINE N 64 -288 0 -288 
            LINE N 64 -224 0 -224 
            RECTANGLE N 0 -172 64 -148 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -492 384 -468 
            LINE N 320 -480 384 -480 
        END BLOCKDEF
        BEGIN BLOCKDEF ProgCnt
            TIMESTAMP 2026 8 31 16 12 48
            RECTANGLE N 64 -128 320 0 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -108 384 -84 
            LINE N 320 -96 384 -96 
        END BLOCKDEF
        BEGIN BLOCKDEF ROM32X24
            TIMESTAMP 2026 8 31 16 12 49
            RECTANGLE N 64 -64 320 0 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -44 384 -20 
            LINE N 320 -32 384 -32 
        END BLOCKDEF
        BEGIN BLOCK U_ALU ALU
            PIN Clk Clk
            PIN CE_NF CE_NF
            PIN CE_OVF CE_OVF
            PIN CE_ZF CE_ZF
            PIN CE_CF CE_CF
            PIN RdData1(15:0) RdData1(15:0)
            PIN RdData2(15:0) RdData2(15:0)
            PIN Lit(15:0) Lit(15:0)
            PIN ALUOP(2:0) ALUOP(2:0)
            PIN NF NF
            PIN OVF OVF
            PIN ZF ZF
            PIN CF CF
            PIN Y(15:0) ALU_Out(15:0)
        END BLOCK
        BEGIN BLOCK U_Ctrl ctrl
            PIN OP(4:0) Instr(23:19)
            PIN RegDest RegDest
            PIN RegSrc RegSrc
            PIN LitSrc LitSrc
            PIN MemWr MemWr
            PIN Mem2Reg Mem2Reg
            PIN RegWr RegWr
            PIN Branch Branch
            PIN CE_NF CE_NF
            PIN CE_OVF CE_OVF
            PIN CE_ZF CE_ZF
            PIN CE_CF CE_CF
            PIN ALUOP(2:0) ALUOP(2:0)
        END BLOCK
        BEGIN BLOCK U_DataMem DataMem
            PIN Clk Clk
            PIN Wr MemWr
            PIN INW0(15:0) INW0(15:0)
            PIN INW1(15:0) INW1(15:0)
            PIN Addr(4:0) Instr(8:4)
            PIN DataIn(15:0) RdData2(15:0)
            PIN OUTW0(15:0) OUTW0(15:0)
            PIN DataOut(15:0) MemOut(15:0)
        END BLOCK
        BEGIN BLOCK U_Regs File_Regs
            PIN Clk Clk
            PIN WrEn RegWr
            PIN RdReg1(3:0) RdReg1(3:0)
            PIN RdReg2(3:0) Instr(3:0)
            PIN WrReg(3:0) WrReg(3:0)
            PIN WRData(15:0) WRData(15:0)
            PIN RdData1(15:0) RdData1(15:0)
            PIN RdData2(15:0) RdData2(15:0)
        END BLOCK
        BEGIN BLOCK U_MUX_Lit MUX_Lit
            PIN Sel LitSrc
            PIN I0(4:0) Instr(4:0)
            PIN I1(9:0) Instr(13:4)
            PIN Y(15:0) Lit(15:0)
        END BLOCK
        BEGIN BLOCK U_MuxData MUX2V16
            PIN Sel Mem2Reg
            PIN I0(15:0) ALU_Out(15:0)
            PIN I1(15:0) MemOut(15:0)
            PIN Y(15:0) WRData(15:0)
        END BLOCK
        BEGIN BLOCK U_MUX_RegD MUX2V4
            PIN Sel RegDest
            PIN I0(3:0) Instr(3:0)
            PIN I1(3:0) Instr(10:7)
            PIN Y(3:0) WrReg(3:0)
        END BLOCK
        BEGIN BLOCK U_New_Pc PC_Update
            PIN NF NF
            PIN OVF OVF
            PIN ZF ZF
            PIN CF CF
            PIN Branch Branch
            PIN BrType(2:0) Instr(18:16)
            PIN Offset(15:0) Instr(15:0)
            PIN PC(5:0) PC(5:0)
            PIN New_PC(5:0) New_PC(5:0)
        END BLOCK
        BEGIN BLOCK U_PC ProgCnt
            PIN Clk Clk
            PIN New_PC(5:0) New_PC(5:0)
            PIN PC(5:0) PC(5:0)
        END BLOCK
        BEGIN BLOCK U_ROM ROM32X24
            PIN Addr(4:0) PC(5:1)
            PIN Data(23:0) Instr(23:0)
        END BLOCK
        BEGIN BLOCK U_MUX_RdR1 MUX2V4
            PIN Sel RegSrc
            PIN I0(3:0) Instr(18:15)
            PIN I1(3:0) Instr(14:11)
            PIN Y(3:0) RdReg1(3:0)
        END BLOCK
    END NETLIST
    BEGIN SHEET 1 5440 3520
        BEGIN BRANCH Clk
            WIRE 352 784 400 784
        END BRANCH
        BEGIN BRANCH INW0(15:0)
            WIRE 3952 1216 3984 1216
        END BRANCH
        BEGIN BRANCH INW1(15:0)
            WIRE 3968 1280 3984 1280
        END BRANCH
        BEGIN BRANCH OUTW0(15:0)
            WIRE 4416 1088 4480 1088
        END BRANCH
        BEGIN INSTANCE U_PC 400 880 R0
            BEGIN DISPLAY 0 -248 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        IOMARKER 352 784 Clk R180 28
        BEGIN INSTANCE U_MuxData 4944 1440 R0
            BEGIN DISPLAY 0 -312 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN INSTANCE U_DataMem 3984 1440 R0
            BEGIN DISPLAY 0 -504 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        IOMARKER 4480 1088 OUTW0(15:0) R0 28
        BEGIN INSTANCE U_ALU 3104 1600 R0
            BEGIN DISPLAY 0 -696 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN INSTANCE U_ROM 1088 816 R0
            BEGIN DISPLAY 0 -184 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN BRANCH New_PC(5:0)
            WIRE 224 848 224 1088
            WIRE 224 1088 896 1088
            WIRE 896 1088 896 1232
            WIRE 224 848 400 848
            WIRE 800 1232 832 1232
            WIRE 832 1232 896 1232
            BEGIN DISPLAY 832 1232 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE U_MUX_RdR1 1760 928 R0
            BEGIN DISPLAY 0 -312 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN INSTANCE U_MUX_RegD 1792 1344 R0
            BEGIN DISPLAY 0 -312 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN INSTANCE U_MUX_Lit 1760 1696 R0
            BEGIN DISPLAY 0 -312 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN INSTANCE U_Ctrl 1744 2704 R0
            BEGIN DISPLAY 0 -888 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        IOMARKER 3968 1280 INW1(15:0) R180 28
        IOMARKER 3952 1216 INW0(15:0) R180 28
        BEGIN BRANCH Clk
            WIRE 3072 1056 3104 1056
            BEGIN DISPLAY 3072 1056 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Clk
            WIRE 3952 1088 3984 1088
            BEGIN DISPLAY 3952 1088 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE U_New_Pc 416 1712 R0
            BEGIN DISPLAY 0 -632 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN BRANCH Instr(18:16)
            WIRE 400 1552 416 1552
            BEGIN DISPLAY 400 1552 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Instr(15:0)
            WIRE 400 1616 416 1616
            BEGIN DISPLAY 400 1616 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Instr(8:4)
            WIRE 3952 1344 3984 1344
            BEGIN DISPLAY 3952 1344 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegDest
            WIRE 2128 1968 2192 1968
            BEGIN DISPLAY 2192 1968 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegDest
            WIRE 1760 1184 1792 1184
            BEGIN DISPLAY 1760 1184 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegSrc
            WIRE 2128 2032 2160 2032
            BEGIN DISPLAY 2160 2032 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH LitSrc
            WIRE 1744 1536 1760 1536
            BEGIN DISPLAY 1744 1536 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH LitSrc
            WIRE 2128 2096 2176 2096
            BEGIN DISPLAY 2176 2096 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegSrc
            WIRE 1744 768 1760 768
            BEGIN DISPLAY 1744 768 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH MemWr
            WIRE 2128 2160 2176 2160
            BEGIN DISPLAY 2176 2160 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH MemWr
            WIRE 3952 1152 3984 1152
            BEGIN DISPLAY 3952 1152 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Mem2Reg
            WIRE 2128 2224 2176 2224
            BEGIN DISPLAY 2176 2224 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Mem2Reg
            WIRE 4896 1280 4944 1280
            BEGIN DISPLAY 4896 1280 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegWr
            WIRE 2128 2288 2144 2288
            BEGIN DISPLAY 2144 2288 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Branch
            WIRE 2128 2352 2160 2352
            BEGIN DISPLAY 2160 2352 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Branch
            WIRE 384 1488 416 1488
            BEGIN DISPLAY 384 1488 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ALUOP(2:0)
            WIRE 2128 2672 2176 2672
            BEGIN DISPLAY 2176 2672 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ALUOP(2:0)
            WIRE 3088 1568 3104 1568
            BEGIN DISPLAY 3088 1568 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_NF
            WIRE 2128 2416 2160 2416
            BEGIN DISPLAY 2160 2416 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_NF
            WIRE 3072 1120 3104 1120
            BEGIN DISPLAY 3072 1120 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_OVF
            WIRE 2128 2480 2160 2480
            BEGIN DISPLAY 2160 2480 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_OVF
            WIRE 3072 1184 3104 1184
            BEGIN DISPLAY 3072 1184 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_ZF
            WIRE 2128 2544 2176 2544
            BEGIN DISPLAY 2176 2544 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_CF
            WIRE 2128 2608 2176 2608
            BEGIN DISPLAY 2176 2608 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_ZF
            WIRE 3072 1248 3104 1248
            BEGIN DISPLAY 3072 1248 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_CF
            WIRE 3072 1312 3104 1312
            BEGIN DISPLAY 3072 1312 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH NF
            WIRE 384 1232 416 1232
            BEGIN DISPLAY 384 1232 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH NF
            WIRE 3488 1056 3536 1056
            BEGIN DISPLAY 3536 1056 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH OVF
            WIRE 368 1296 416 1296
            BEGIN DISPLAY 368 1296 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ZF
            WIRE 368 1360 416 1360
            BEGIN DISPLAY 368 1360 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CF
            WIRE 368 1424 416 1424
            BEGIN DISPLAY 368 1424 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ZF
            WIRE 3488 1312 3520 1312
            BEGIN DISPLAY 3520 1312 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CF
            WIRE 3488 1440 3536 1440
            BEGIN DISPLAY 3536 1440 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH OVF
            WIRE 3488 1184 3536 1184
            BEGIN DISPLAY 3536 1184 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE U_Regs 2528 2176 R0
            BEGIN DISPLAY 0 -504 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN BRANCH RdData2(15:0)
            WIRE 3472 1888 3936 1888
            WIRE 3936 1408 3984 1408
            WIRE 3936 1408 3936 1888
            BEGIN DISPLAY 3936 1408 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Clk
            WIRE 2512 1824 2528 1824
            BEGIN DISPLAY 2512 1824 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegWr
            WIRE 2496 1888 2528 1888
            BEGIN DISPLAY 2496 1888 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Lit(15:0)
            WIRE 2144 1504 2144 1536
            WIRE 2144 1504 2176 1504
            WIRE 2176 1504 3072 1504
            WIRE 3072 1504 3104 1504
            BEGIN DISPLAY 2176 1504 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
            BEGIN DISPLAY 3072 1504 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RdData1(15:0)
            WIRE 2688 1360 2688 1680
            WIRE 2688 1680 3248 1680
            WIRE 3248 1680 3248 1824
            WIRE 2688 1360 3072 1360
            WIRE 3072 1360 3072 1376
            WIRE 3072 1376 3104 1376
            WIRE 2976 1824 3008 1824
            WIRE 3008 1824 3248 1824
            WIRE 3056 1376 3072 1376
            BEGIN DISPLAY 3008 1824 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
            BEGIN DISPLAY 3056 1376 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH MemOut(15:0)
            WIRE 4416 1408 4464 1408
            WIRE 4464 1408 4896 1408
            WIRE 4896 1408 4944 1408
            BEGIN DISPLAY 4464 1408 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
            BEGIN DISPLAY 4896 1408 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RdReg1(3:0)
            WIRE 2144 768 2176 768
            WIRE 2176 768 2432 768
            WIRE 2432 768 2432 1952
            WIRE 2432 1952 2512 1952
            WIRE 2512 1952 2528 1952
            BEGIN DISPLAY 2176 768 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
            BEGIN DISPLAY 2512 1952 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH WrReg(3:0)
            WIRE 2176 1184 2192 1184
            WIRE 2192 1184 2368 1184
            WIRE 2368 1184 2368 2080
            WIRE 2368 2080 2496 2080
            WIRE 2496 2080 2528 2080
            BEGIN DISPLAY 2192 1184 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
            BEGIN DISPLAY 2496 2080 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ALU_Out(15:0)
            WIRE 3488 1568 3504 1568
            WIRE 3504 1568 4704 1568
            WIRE 4704 1344 4704 1568
            WIRE 4704 1344 4944 1344
            BEGIN DISPLAY 3504 1568 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
            BEGIN DISPLAY 4704 1344 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RdData2(15:0)
            WIRE 2736 1440 2736 1632
            WIRE 2736 1632 3360 1632
            WIRE 3360 1632 3360 1888
            WIRE 3360 1888 3376 1888
            WIRE 3360 1888 3360 2144
            WIRE 2736 1440 3040 1440
            WIRE 3040 1440 3104 1440
            WIRE 2976 2144 3024 2144
            WIRE 3024 2144 3360 2144
            BEGIN DISPLAY 3024 2144 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
            BEGIN DISPLAY 3040 1440 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 3376 1888 3472 1888
        BEGIN BRANCH WRData(15:0)
            WIRE 2512 2144 2528 2144
            WIRE 2512 2144 2512 2512
            WIRE 2512 2512 5424 2512
            WIRE 5328 1280 5376 1280
            WIRE 5376 1280 5424 1280
            WIRE 5424 1280 5424 2512
            BEGIN DISPLAY 2512 2144 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
            BEGIN DISPLAY 5376 1280 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH PC(5:1)
            WIRE 944 800 1056 800
            WIRE 1056 800 1088 800
            WIRE 944 800 944 864
            WIRE 1088 784 1088 800
            BEGIN DISPLAY 1056 800 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH PC(5:0)
            WIRE 208 1680 368 1680
            WIRE 368 1680 416 1680
            WIRE 208 1680 208 1872
            WIRE 208 1872 1024 1872
            WIRE 784 784 848 784
            WIRE 848 784 848 864
            WIRE 848 864 848 944
            WIRE 848 944 1024 944
            WIRE 1024 944 1024 1872
            BEGIN DISPLAY 368 1680 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
            BEGIN DISPLAY 848 784 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 848 864 944 864
        BUSTAP 1552 832 1648 832
        BEGIN BRANCH Instr(18:15)
            WIRE 1648 832 1760 832
        END BRANCH
        BUSTAP 1552 896 1648 896
        BEGIN BRANCH Instr(14:11)
            WIRE 1648 896 1760 896
        END BRANCH
        BUSTAP 1552 1312 1648 1312
        BEGIN BRANCH Instr(10:7)
            WIRE 1648 1312 1792 1312
        END BRANCH
        BUSTAP 1552 1600 1648 1600
        BEGIN BRANCH Instr(4:0)
            WIRE 1648 1600 1760 1600
        END BRANCH
        BUSTAP 1552 1664 1648 1664
        BEGIN BRANCH Instr(13:4)
            WIRE 1648 1664 1760 1664
        END BRANCH
        BEGIN BRANCH Instr(23:0)
            WIRE 1472 784 1488 784
            WIRE 1488 784 1552 784
            WIRE 1552 784 1552 832
            WIRE 1552 832 1552 896
            WIRE 1552 896 1552 1248
            WIRE 1552 1248 1552 1312
            WIRE 1552 1312 1552 1600
            WIRE 1552 1600 1552 1664
            WIRE 1552 1664 1552 1728
            WIRE 1552 1728 1552 1952
            BEGIN DISPLAY 1488 784 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 1552 1728 1648 1728
        BEGIN BRANCH Instr(23:19)
            WIRE 1648 1728 1712 1728
            WIRE 1712 1728 1712 1968
            WIRE 1712 1968 1744 1968
        END BRANCH
        BEGIN BRANCH Instr(3:0)
            WIRE 2496 2016 2528 2016
            BEGIN DISPLAY 2496 2016 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Instr(3:0)
            WIRE 1728 1248 1792 1248
            BEGIN DISPLAY 1728 1248 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
    END SHEET
END SCHEMATIC
