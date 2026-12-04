-- Memoria de program pentru Secventa N - indicatorul de semn.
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
                  --Secventa N - indicatorul de semn
                  --INW0 = 7fff, INW1 = 0001
                  --LOOP:
                  x"808101",     -- 0  mov       0x1020, w1     ;INW0=7fff
                  x"808112",     -- 1  mov       0x1022, w2     ;INW1=0001
                  x"408182",     -- 2  add       w1,w2,w3       ;8000, N=1
                  x"418183",     -- 3  add       w3,w3,w3       ;0000, N=0
                  x"518202",     -- 4  sub       w3,w2,w4       ;ffff, N=1
                  x"520184",     -- 5  sub       w4,w4,w3       ;0000, N=0
                  x"620284",     -- 6  and       w4,w4,w5       ;ffff, N=1
                  x"620282",     -- 7  and       w4,w2,w5       ;0001, N=0
                  x"720301",     -- 8  ior       w4,w1,w6       ;ffff, N=1
                  x"708301",     -- 9  ior       w1,w1,w6       ;7fff, N=0
                  x"888121",     --10  mov       w1, 0x1024
                  x"888122",     --11  mov       w2, 0x1024
                  x"888123",     --12  mov       w3, 0x1024
                  x"888124",     --13  mov       w4, 0x1024
                  x"888125",     --14  mov       w5, 0x1024
                  x"888126",     --15  mov       w6, 0x1024
                  x"37FFEF",     --16  bra       LOOP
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
