-- Memoria de program pentru Secventa SUBR - instructiunea SUBR Wb,#lit5,Wd.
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
                  --Instructiune specifica SUBR Wb,#lit5,Wd
                  --INW0 = 8000, INW1 = 0005
                  --LOOP:
                  x"808101",     -- 0  mov       0x1020, w1     ;INW0=8000
                  x"808112",     -- 1  mov       0x1022, w2     ;INW1=0005
                  x"1101F5",     -- 2  subr      w2,#0x15,w3    ;w3=0010, 15h-05h, N=0 OV=0 Z=0 C=1 (caz nominal)
                  x"888123",     -- 3  mov       w3, 0x1024
                  x"33000C",     -- 4  bra       N, STOP        ; no jump, N=0
                  x"110265",     -- 5  subr      w2,#0x05,w4    ;w4=0000, 05h-05h, Z=1 C=1
                  x"888124",     -- 6  mov       w4, 0x1024
                  x"320001",     -- 7  bra       Z, NEXT1       ; jump to NEXT1
                  x"370008",     -- 8  bra       STOP           ; jump to stop
                  --NEXT1:
                  x"1182E5",     -- 9  subr      w3,#0x05,w5    ;w5=fff5, 05h-10h, N=1 C=0 (imprumut)
                  x"888125",     --10  mov       w5, 0x1024
                  x"310005",     --11  bra       C, STOP        ; no jump, C=0
                  x"330001",     --12  bra       N, NEXT2       ; jump to NEXT2
                  x"370003",     --13  bra       STOP           ; jump to stop
                  --NEXT2:
                  x"108360",     --14  subr      w1,#0x00,w6    ;w6=8000, 00h-8000h, OV=1 N=1 C=0
                  x"888126",     --15  mov       w6, 0x1024
                  x"300001",     --16  bra       OV, END        ; jump to END
                  --STOP:
                  x"37FFFF",     --17  bra       STOP           ; infinite loop
                  --END:
                  x"37FFED",     --18  bra       LOOP           ; return to start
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
