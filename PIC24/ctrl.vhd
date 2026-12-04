-- Blocul de control. Se uita la opcod si scoate toate semnalele.
-- Nu are ceas si nu are stare, e logica pura.

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Opcodul sta pe Instr(23:19). Am verificat: ies 11 valori diferite,
-- deci 5 biti ajung, nu-mi trebuie mai multi.

entity ctrl is
   port(
      OP      : in  std_logic_vector(4 downto 0);   --Instr(23:19)
      ALUOP   : out std_logic_vector(2 downto 0);
      RegDest : out std_logic;
      RegSrc  : out std_logic;
      LitSrc  : out std_logic;
      MemWr   : out std_logic;
      Mem2Reg : out std_logic;
      RegWr   : out std_logic;
      Branch  : out std_logic;
      CE_NF   : out std_logic;
      CE_OVF  : out std_logic;
      CE_ZF   : out std_logic;
      CE_CF   : out std_logic
   );
end ctrl;

architecture Behavioral of ctrl is
begin

   -- 1) ALUOP
   --(000 adunare, 001 scadere, 010 AND, 011 IOR,
   -- 100 SUBR, 101 LSR, 110 COM, 111 IOR literal)
   with OP select
      ALUOP <= "000" when b"01000",     --ADD  Wb,Ws,Wd
               "001" when b"01010",     --SUB  Wb,Ws,Wd
               "010" when b"01100",     --AND  Wb,Ws,Wd
               "011" when b"01110",     --IOR  Wb,Ws,Wd
               "100" when b"00010",     --SUBR Wb,#lit5,Wd
               "101" when b"11011",     --LSR  Wb,Wns,Wnd
               "110" when b"11101",     --COM  Ws,Wd
               "111" when b"10110",     --IOR  #lit10,Wn
               "000" when others;       --MOV si BRA nu folosesc ALU

   -- 2) RegDest : '1' selecteaza Instr(10:7), '0' selecteaza Instr(3:0)
   RegDest <= '1' when (OP = b"01000") or (OP = b"01010") or (OP = b"01100") or
                       (OP = b"01110") or (OP = b"00010") or (OP = b"11011") or
                       (OP = b"11101")
              else '0';

   -- 3) RegSrc : '1' selecteaza Instr(14:11), '0' selecteaza Instr(18:15)
   --    numai LSR are registrul de baza Wb pe bitii 14:11
   RegSrc <= '1' when OP = b"11011" else '0';

   -- 4) LitSrc : '1' selecteaza lit10 = Instr(13:4), '0' selecteaza lit5 = Instr(4:0)
   LitSrc <= '1' when OP = b"10110" else '0';

   -- 5) MemWr : singura instructiune care scrie in memoria de date
   MemWr <= '1' when OP = b"10001" else '0';     --MOV Wns,f

   -- 6) Mem2Reg : singura instructiune la care data provine din memorie
   Mem2Reg <= '1' when OP = b"10000" else '0';   --MOV f,Wnd

   -- 7) RegWr : toate instructiunile scriu un registru, cu exceptia
   --    lui MOV Wns,f (scrie in memorie) si a salturilor
   RegWr <= '0' when (OP = b"10001") or (OP = b"00110") else '1';

   -- 8) Branch : activ numai pentru cele 5 instructiuni de salt
   with OP select
      Branch <= '1' when b"00110",
                '0' when others;

   -- 9) CE_NF : indicatorul N este afectat de toate instructiunile
   --    care trec prin ALU (manual, coloana Status Affected)
   CE_NF <= '1' when (OP = b"01000") or (OP = b"01010") or (OP = b"01100") or
                     (OP = b"01110") or (OP = b"00010") or (OP = b"11011") or
                     (OP = b"11101") or (OP = b"10110")
            else '0';

   --10) CE_OVF : numai ADD, SUB si SUBR afecteaza depasirea
   CE_OVF <= '1' when (OP = b"01000") or (OP = b"01010") or (OP = b"00010")
             else '0';

   --11) CE_ZF : acelasi set ca la indicatorul N
   CE_ZF <= '1' when (OP = b"01000") or (OP = b"01010") or (OP = b"01100") or
                     (OP = b"01110") or (OP = b"00010") or (OP = b"11011") or
                     (OP = b"11101") or (OP = b"10110")
            else '0';

   --12) CE_CF : numai ADD, SUB si SUBR afecteaza transportul
   CE_CF <= '1' when (OP = b"01000") or (OP = b"01010") or (OP = b"00010")
            else '0';

end Behavioral;
