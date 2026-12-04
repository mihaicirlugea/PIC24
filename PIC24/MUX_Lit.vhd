-- Alege intre cei doi literali si il extinde la 16 biti.
-- Am avut nevoie de el pentru ca lit5 si lit10 nu stau pe aceiasi biti.

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity MUX_Lit is
   port(
      I0  : in  std_logic_vector(4 downto 0);    --lit5,  Instr(4:0),  la SUBR
      I1  : in  std_logic_vector(9 downto 0);    --lit10, Instr(13:4), la IOR #lit10,Wn
      Sel : in  std_logic;                       --LitSrc
      Y   : out std_logic_vector(15 downto 0)    --literalul extins la 16 biti
   );
end MUX_Lit;

architecture Behavioral of MUX_Lit is
   signal SLit5  : std_logic_vector(15 downto 0);   --lit5  extins cu zerouri
   signal SLit10 : std_logic_vector(15 downto 0);   --lit10 extins cu zerouri
begin

   --Amandoi literalii sunt fara semn, deci extind cu zerouri, nu cu semnul.
   SLit5(15 downto 5)   <= (others => '0');
   SLit5( 4 downto 0)   <= I0;

   SLit10(15 downto 10) <= (others => '0');
   SLit10( 9 downto 0)  <= I1;

   Y <= SLit5 when Sel = '0' else SLit10;

end Behavioral;
