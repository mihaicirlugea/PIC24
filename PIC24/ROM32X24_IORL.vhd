-- Memoria de program pentru Secventa IORL - instructiunea IOR #lit10,Wn.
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
                  --Instructiune specifica IOR #lit10,Wn
                  --INW0 = 8000, INW1 = 0000
                  --LOOP:
                  x"808101",     -- 0  mov       0x1020, w1     ;INW0=8000
                  x"808112",     -- 1  mov       0x1022, w2     ;INW1=0000
                  x"B31552",     -- 2  ior       #0x155,w2      ;w2=0155, N=0 Z=0 (caz nominal)
                  x"888122",     -- 3  mov       w2, 0x1024
                  x"330009",     -- 4  bra       N, STOP        ; no jump, N=0
                  x"320008",     -- 5  bra       Z, STOP        ; no jump, Z=0
                  x"B31551",     -- 6  ior       #0x155,w1      ;w1=8155, N=1
                  x"888121",     -- 7  mov       w1, 0x1024
                  x"330001",     -- 8  bra       N, NEXT        ; jump to NEXT
                  x"370004",     -- 9  bra       STOP           ; jump to stop
                  --NEXT:
                  x"808113",     --10  mov       0x1022, w3     ;w3=0000
                  x"B30003",     --11  ior       #0x000,w3      ;w3=0000, Z=1
                  x"888123",     --12  mov       w3, 0x1024
                  x"320001",     --13  bra       Z, END         ; jump to END
                  --STOP:
                  x"37FFFF",     --14  bra       STOP           ; infinite loop
                  --END:
                  x"37FFF0",     --15  bra       LOOP           ; return to start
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
