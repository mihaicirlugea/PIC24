-- Multiplexor de 16 biti. Alege ce se scrie inapoi in registru:
-- rezultatul de la ALU sau ce s-a citit din memorie.

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity MUX2V16 is
   port(
      I0  : in  std_logic_vector(15 downto 0);
      I1  : in  std_logic_vector(15 downto 0);
      Sel : in  std_logic;
      Y   : out std_logic_vector(15 downto 0)
   );
end MUX2V16;

architecture Behavioral of MUX2V16 is
begin

   Y <= I0 when Sel = '0' else I1;

end Behavioral;
