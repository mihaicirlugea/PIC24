-- Cele 16 registre W0-W15. Doua porturi de citire, unul de scriere.

library IEEE;

use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity File_Regs is
   Port(
      Clk     : in  STD_LOGIC;
      WrEn    : in  STD_LOGIC;                       --validare scriere (RegWr)
      RdReg1  : in  STD_LOGIC_VECTOR (3 downto 0);   --numarul registrului Wb
      RdReg2  : in  STD_LOGIC_VECTOR (3 downto 0);   --numarul registrului Ws / Wns / Wn
      WrReg   : in  STD_LOGIC_VECTOR (3 downto 0);   --numarul registrului destinatie
      WRData  : in  STD_LOGIC_VECTOR (15 downto 0);  --data de scris
      RdData1 : out STD_LOGIC_VECTOR (15 downto 0);  --continut Wb
      RdData2 : out STD_LOGIC_VECTOR (15 downto 0)   --continut Ws / Wns / Wn
   );
end File_Regs;

architecture Behavioral of File_Regs is
   type tRegs is array (0 to 15) of std_logic_vector(15 downto 0);
   signal s16Regs16 : tRegs;
begin

   --Citirea e o simpla indexare. La PIC24, W0 e un registru obisnuit, deci nu
   --exista logica de fortare la zero si nici semnalele RdData1_lcl / RdData2_lcl.
   RdData1 <= s16Regs16( conv_integer(RdReg1) );
   RdData2 <= s16Regs16( conv_integer(RdReg2) );

   --Scrierea: demultiplexorul si bistabilul, intr-o singura linie.
   s16Regs16( conv_integer(WrReg) ) <= WRData when rising_edge(Clk) and WrEn = '1' ;

end Behavioral;
