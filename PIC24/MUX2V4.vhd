-- Multiplexor de 4 biti. Il folosesc de doua ori in schema:
-- o data pentru registrul destinatie, o data pentru primul registru sursa.

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity MUX2V4 is
   port(
      I0  : in  std_logic_vector(3 downto 0);
      I1  : in  std_logic_vector(3 downto 0);
      Sel : in  std_logic;
      Y   : out std_logic_vector(3 downto 0)
   );
end MUX2V4;

architecture Behavioral of MUX2V4 is
begin

   Y <= I0 when Sel = '0' else I1;

end Behavioral;
