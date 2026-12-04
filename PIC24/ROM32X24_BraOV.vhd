-- Memoria de program pentru Secventa BraOV - saltul dupa OV.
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
                  --Salt conditionat BRA OV, Expr
                  --INW0 = 7fff, INW1 = 0001
                  --LOOP:
                  x"808101",     -- 0  mov       0x1020, w1     ;INW0=7fff
                  x"808112",     -- 1  mov       0x1022, w2     ;INW1=0001
                  x"410382",     -- 2  add       w2,w2,w7       ;0002, OV=0
                  x"300003",     -- 3  bra       OV, STOP       ; no jump
                  x"408182",     -- 4  add       w1,w2,w3       ;8000, OV=1
                  x"888123",     -- 5  mov       w3, 0x1024
                  x"300001",     -- 6  bra       OV, END        ; jump to END
                  --STOP:
                  x"37FFFF",     -- 7  bra       STOP           ; infinite loop
                  --END:
                  x"37FFF7",     -- 8  bra       LOOP           ; return to start
                  x"000000",     -- 9  nop
                  x"000000",     --10  nop
                  x"000000",     --11  nop
                  x"000000",     --12  nop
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
