-- Memoria de program. Varianta de test, cu un singur bit plimbat.

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity ROM32X24 is
   Port (
      Addr : in  STD_LOGIC_VECTOR (4 downto 0);
      Data : out STD_LOGIC_VECTOR (23 downto 0));
end ROM32X24;

architecture Behavioral of ROM32X24 is
   type tROM is array (0 to 31) of std_logic_vector(23 downto 0);

   constant ROM : tROM :=(
                  --test
                  x"000001",     -- 0  walking one
                  x"000002",     -- 1  walking one
                  x"000004",     -- 2  walking one
                  x"000008",     -- 3  walking one
                  x"000010",     -- 4  walking one
                  x"000020",     -- 5  walking one
                  x"000040",     -- 6  walking one
                  x"000080",     -- 7  walking one
                  x"000100",     -- 8  walking one
                  x"000200",     -- 9  walking one
                  x"000400",     --10  walking one
                  x"000800",     --11  walking one
                  x"001000",     --12  walking one
                  x"002000",     --13  walking one
                  x"004000",     --14  walking one
                  x"008000",     --15  walking one
                  x"010000",     --16  walking one
                  x"020000",     --17  walking one
                  x"040000",     --18  walking one
                  x"080000",     --19  walking one
                  x"100000",     --20  walking one
                  x"200000",     --21  walking one
                  x"400000",     --22  walking one
                  x"800000",     --23  walking one
                  x"000000",     --24  nop
                  x"000000",     --25  nop
                  x"000000",     --26  nop
                  x"000000",     --27  nop
                  x"000000",     --28  nop
                  x"000000",     --29  nop
                  x"000000",     --30  nop
                  x"000000"      --31  nop
                  );
begin

   Data <= ROM(conv_integer(Addr));

end Behavioral;
