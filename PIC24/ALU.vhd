-- ALU. Face cele opt operatii si scoate cei patru indicatori.
-- Indicatorii stau in bistabili, cu Clock Enable venit din ctrl.

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity ALU is
   Port(
      Clk     : in  std_logic;
      RdData1 : in  std_logic_vector(15 downto 0);  --continut Wb
      RdData2 : in  std_logic_vector(15 downto 0);  --continut Ws / Wns / Wn
      Lit     : in  std_logic_vector(15 downto 0);  --literalul, extins la 16 biti
      ALUOP   : in  std_logic_vector(2 downto 0);
      CE_NF   : in  std_logic;                      --Clock Enable pentru indicatorul N
      CE_OVF  : in  std_logic;                      --Clock Enable pentru indicatorul OV
      CE_ZF   : in  std_logic;                      --Clock Enable pentru indicatorul Z
      CE_CF   : in  std_logic;                      --Clock Enable pentru indicatorul C
      Y       : out std_logic_vector(15 downto 0);
      NF      : out std_logic;                      --indicatorul de semn
      OVF     : out std_logic;                      --indicatorul de depasire
      ZF      : out std_logic;                      --indicatorul de zero
      CF      : out std_logic                       --indicatorul de transport
   );
end ALU;

architecture Behavioral of ALU is
   signal sY     : std_logic_vector(15 downto 0);  --Y va fi o copie a lui sY
   signal OP1    : std_logic_vector(15 downto 0);  --primul operand  (descazutul)
   signal OP2    : std_logic_vector(15 downto 0);  --al doilea operand (scazatorul)
   signal CYR_A  : std_logic_vector(16 downto 0);  --rezultatul adunarii, cu transport
   signal CYR_S  : std_logic_vector(16 downto 0);  --rezultatul scaderii, cu transport
   signal ZERO   : std_logic_vector(15 downto 0);  --vector de zerouri, pentru deplasare
   signal SLSR_0 : std_logic_vector(15 downto 0);  --deplasarea cu Wns(3:0) pozitii
   signal SLSR   : std_logic_vector(15 downto 0);  --rezultatul final al deplasarii
   signal OV_A   : std_logic;                      --depasirea la adunare
   signal OV_S   : std_logic;                      --depasirea la scadere
   signal sC     : std_logic;                      --transportul, inainte de memorare
   signal sOV    : std_logic;                      --depasirea, inainte de memorare
   signal sZ     : std_logic;                      --zero, inainte de memorare
begin

   --Y e port de iesire si nu-l pot citi in expresii, asa ca lucrez cu sY.
   Y <= sY;

   --Alegerea operanzilor. Numai la SUBR se inverseaza ordinea:
   --acolo descazutul e literalul, nu registrul, asa scrie in manual.
   with ALUOP select
      OP1 <= Lit     when "100",
             RdData1 when others;

   with ALUOP select
      OP2 <= RdData1 when "100",
             RdData2 when others;

   --Pun un bit in plus la stanga si atunci bitul 16 iese chiar transportul.
   --La scadere, '1' si '0' fac ca C=1 sa insemne "nu a fost imprumut".
   CYR_A <= ('0' & OP1) + ('0' & OP2);
   CYR_S <= ('1' & OP1) - ('0' & OP2);

   --Deplasarea la dreapta. Daca Wns trece de 15, manualul cere sa iasa
   --0x0000, asa cere manualul -- de asta e si linia cu SLSR de mai jos.
   ZERO <= (others => '0');

   with RdData2(3 downto 0) select
      SLSR_0 <= RdData1                                    when "0000",
                ZERO( 0 downto 0) & RdData1(15 downto  1)  when "0001",
                ZERO( 1 downto 0) & RdData1(15 downto  2)  when "0010",
                ZERO( 2 downto 0) & RdData1(15 downto  3)  when "0011",
                ZERO( 3 downto 0) & RdData1(15 downto  4)  when "0100",
                ZERO( 4 downto 0) & RdData1(15 downto  5)  when "0101",
                ZERO( 5 downto 0) & RdData1(15 downto  6)  when "0110",
                ZERO( 6 downto 0) & RdData1(15 downto  7)  when "0111",
                ZERO( 7 downto 0) & RdData1(15 downto  8)  when "1000",
                ZERO( 8 downto 0) & RdData1(15 downto  9)  when "1001",
                ZERO( 9 downto 0) & RdData1(15 downto 10)  when "1010",
                ZERO(10 downto 0) & RdData1(15 downto 11)  when "1011",
                ZERO(11 downto 0) & RdData1(15 downto 12)  when "1100",
                ZERO(12 downto 0) & RdData1(15 downto 13)  when "1101",
                ZERO(13 downto 0) & RdData1(15 downto 14)  when "1110",
                ZERO(14 downto 0) & RdData1(15 downto 15)  when "1111",
                x"0000"                                    when others;

   SLSR <= SLSR_0 when RdData2(15 downto 4) = 0 else x"0000";

   --Rezultatul, ales dupa ALUOP.
   with ALUOP select
      sY <= CYR_A(15 downto 0)  when "000",   --ADD  Wb,Ws,Wd
            CYR_S(15 downto 0)  when "001",   --SUB  Wb,Ws,Wd
            RdData1 and RdData2 when "010",   --AND  Wb,Ws,Wd
            RdData1 or  RdData2 when "011",   --IOR  Wb,Ws,Wd
            CYR_S(15 downto 0)  when "100",   --SUBR Wb,#lit5,Wd : lit5 - Wb
            SLSR                when "101",   --LSR  Wb,Wns,Wnd
            not RdData2         when "110",   --COM  Ws,Wd : complement fata de 1
            Lit or  RdData2     when "111",   --IOR  #lit10,Wn
            x"0000"             when others;

   --C vine de la sumator sau de la scazator. La operatiile logice ramane 0.
   with ALUOP select
      sC <= CYR_A(16) when "000",
            CYR_S(16) when "001",
            CYR_S(16) when "100",
            '0'       when others;

   --OV inseamna ca semnul rezultatului e gresit matematic: la adunare, doi
   --operanzi de acelasi semn dau alt semn; la scadere, semne diferite si
   --rezultatul iese cu alt semn decat descazutul.
   OV_A <= '1' when (OP1(15) =  OP2(15)) and (CYR_A(15) /= OP1(15)) else '0';
   OV_S <= '1' when (OP1(15) /= OP2(15)) and (CYR_S(15) /= OP1(15)) else '0';

   with ALUOP select
      sOV <= OV_A when "000",
             OV_S when "001",
             OV_S when "100",
             '0'  when others;

   --Z: rezultatul e zero sau nu.
   sZ <= '1' when sY = x"0000" else '0';

   --Fiecare indicator in bistabilul lui. Daca CE e 0, isi tine valoarea veche,
   --si de asta AND si IOR nu strica transportul.
   NF  <= sY(15) when rising_edge(Clk) and CE_NF  = '1';
   OVF <= sOV    when rising_edge(Clk) and CE_OVF = '1';
   ZF  <= sZ     when rising_edge(Clk) and CE_ZF  = '1';
   CF  <= sC     when rising_edge(Clk) and CE_CF  = '1';

end Behavioral;
