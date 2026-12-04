-- Memoria de program pentru Secventa COM - instructiunea COM Ws,Wd.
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
                  --Instructiune specifica COM Ws,Wd
                  --INW0 = ffff, INW1 = 0000
                  --LOOP:
                  x"808101",     -- 0  mov       0x1020, w1     ;INW0=ffff
                  x"808112",     -- 1  mov       0x1022, w2     ;INW1=0000
                  x"EA8181",     -- 2  com       w1,w3          ;w3=0000, not(ffff), N=0 Z=1 (caz nominal)
                  x"888123",     -- 3  mov       w3, 0x1024
                  x"330006",     -- 4  bra       N, STOP        ; no jump, N=0
                  x"320001",     -- 5  bra       Z, NEXT        ; jump to NEXT
                  x"370004",     -- 6  bra       STOP           ; jump to stop
                  --NEXT:
                  x"EA8202",     -- 7  com       w2,w4          ;w4=ffff, not(0000), N=1 Z=0
                  x"888124",     -- 8  mov       w4, 0x1024
                  x"320001",     -- 9  bra       Z, STOP        ; no jump, Z=0
                  x"330001",     --10  bra       N, END         ; jump to END
                  --STOP:
                  x"37FFFF",     --11  bra       STOP           ; infinite loop
                  --END:
                  x"37FFF3",     --12  bra       LOOP           ; return to start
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
