-- Memoria de program pentru Secventa OV - indicatorul de depasire.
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
                  --Secventa OV - indicatorul de depasire
                  --INW0 = 7fff, INW1 = 0001
                  --LOOP:
                  x"808101",     -- 0  mov       0x1020, w1     ;INW0=7fff
                  x"808112",     -- 1  mov       0x1022, w2     ;INW1=0001
                  x"408182",     -- 2  add       w1,w2,w3       ;w3=8000, OV=1
                  x"410402",     -- 3  add       w2,w2,w8       ;w8=2   , OV=0
                  x"418203",     -- 4  add       w3,w3,w4       ;w4=0000, OV=1
                  x"418402",     -- 5  add       w3,w2,w8       ;          OV=0
                  x"510283",     -- 6  sub       w2,w3,w5       ;w5=8001, OV=1
                  x"508402",     -- 7  sub       w1,w2,w8       ;          OV=0
                  x"528381",     -- 8  sub       w5,w1,w7       ;w6=0002, OV=1
                  x"608282",     -- 9  and       w1,w2,w5       ;OV nemodificat
                  x"708302",     --10  ior       w1,w2,w6       ;OV nemodificat
                  x"888121",     --11  mov       w1, 0x1024
                  x"888122",     --12  mov       w2, 0x1024
                  x"888123",     --13  mov       w3, 0x1024
                  x"888124",     --14  mov       w4, 0x1024
                  x"888125",     --15  mov       w5, 0x1024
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
