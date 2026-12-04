-- De aici iese urmatoarea adresa: sau PC+2, sau adresa de salt.
-- PC creste din 2 in 2, pentru ca o instructiune ocupa 2 octeti.

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity PC_Update is
   Port (
      NF     : in  STD_LOGIC;                       --indicatorul N, de la ALU
      OVF    : in  STD_LOGIC;                       --indicatorul OV, de la ALU
      ZF     : in  STD_LOGIC;                       --indicatorul Z, de la ALU
      CF     : in  STD_LOGIC;                       --indicatorul C, de la ALU
      BrType : in  STD_LOGIC_VECTOR (2 downto 0);   --tipul saltului, Instr(18:16)
      Offset : in  STD_LOGIC_VECTOR (15 downto 0);  --ofsetul din instructiune, Instr(15:0)
      Branch : in  STD_LOGIC;                       --generat de blocul de control
      PC     : in  STD_LOGIC_VECTOR (5 downto 0);
      New_PC : out STD_LOGIC_VECTOR (5 downto 0)
   );
end PC_Update;

architecture Behavioral of PC_Update is
   signal PC_p2 : std_logic_vector(5 downto 0);   --adresa instructiunii care urmeaza
   signal depl  : std_logic_vector(5 downto 0);   --ofsetul deplasat stanga cu o pozitie
   signal Cond  : std_logic;                      --indicatorul selectat de tipul saltului
begin

   --Instructiunea are 2 octeti, deci se aduna 2 la adresa curenta.
   PC_p2 <= PC + 2;

   --Deplasamentul se inmulteste cu 2, adica se muta cu o pozitie la stanga.
   depl(0)          <= '0';
   depl(5 downto 1) <= Offset(4 downto 0);

   --(000 OV, 001 C, 010 Z, 011 N, 111 salt neconditionat)
   with BrType select
      Cond <= OVF when "000",
              CF  when "001",
              ZF  when "010",
              NF  when "011",
              '1' when "111",
              '0' when others;

   New_PC <= (PC_p2 + depl) when (Branch = '1') and (Cond = '1') else PC_p2;

end Behavioral;
