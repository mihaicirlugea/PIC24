# miniPIC24

Procesor simplificat cu set de instructiuni PIC24, descris in VHDL (Xilinx ISE). Executa 15 instructiuni: ADD, SUB, AND, IOR, SUBR, LSR, COM, IOR cu literal, doua variante de MOV (registru <-> memorie) si cinci salturi (BRA, BRA OV/C/Z/N).

## Caracteristici

- numarator de program pe 6 biti, memorie de program de 32 x 24 biti (ROM)
- 16 registre generale de 16 biti (W0-W15)
- memorie de date de 16 locatii de 16 biti, plus doua porturi de intrare (INW0, INW1) si unul de iesire (OUTW0)
- indicatori de conditie N, OV, Z, C
- 13 programe de test in assembler, fiecare cu memoria ROM si testbench-ul lui

## Structura

- `PIC24/` - proiectul ISE (`PIC24.ise`), schema (`PIC24.sch`), sursele VHDL, testbench-urile si programele de test (`PIC24/asm/`)
- `miniPIC24_Documentatie.docx` - documentatie tehnica: arhitectura, encodingul instructiunilor, descrierea modulelor, semnalele de control si rezultatele simularilor
