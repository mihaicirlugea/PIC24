-- Memoria de program pentru Secventa A - toate instructiunile comune.
-- Locatiile nefolosite raman 000000, ca sa nu execute gunoi.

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
                  --Secventa A (all) - toate instructiunile comune
                  --INW0 = aaab, INW1 = 5555
                  --LOOP:
                  x"808101",     -- 0  mov       0x1020, w1     ;INW0=aaab
                  x"808112",     -- 1  mov       0x1022, w2     ;INW1=5555
                  x"408182",     -- 2  add       w1,w2,w3
                  x"508202",     -- 3  sub       w1,w2,w4
                  x"608282",     -- 4  and       w1,w2,w5
                  x"708302",     -- 5  ior       w1,w2,w6
                  x"888121",     -- 6  mov       w1,0x1024
                  x"888122",     -- 7  mov       w2,0x1024
                  x"888123",     -- 8  mov       w3,0x1024
                  x"888124",     -- 9  mov       w4,0x1024
                  x"888125",     --10  mov       w5,0x1024
                  x"888126",     --11  mov       w6,0x1024
                  x"37FFF3",     --12  bra       LOOP
                  x"000000",     --13  nop
                  x"000000",     --14  nop
                  x"000000",     --15  nop
                  x"000000",     --16  nop
                  x"000000",     --17  nop
                  x"000000",     --18  nop
                  x"000000",     --19  nop
                  x"000000",     --20  nop
                  x"000000",     --21  nop
                  x"000000",     --22  nop
                  x"000000",     --23  nop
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
