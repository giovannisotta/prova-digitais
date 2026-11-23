-- BLOCO: multiplicador por 2 (shift de 1 posicao a esquerda)
-- Entradas : A0..A5      (A5 = bit mais significativo)
-- Saidas   : P0..P6      P = A * 2  (7 bits)
-- Sem portas logicas: so fiacao. P0 e fixo em 0.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mult6_x2_blk is
    port (
        A0, A1, A2, A3, A4, A5         : in  std_logic;
        P0, P1, P2, P3, P4, P5, P6     : out std_logic
    );
end mult6_x2_blk;

architecture rtl of mult6_x2_blk is
begin
    P0 <= '0';
    P1 <= A0;
    P2 <= A1;
    P3 <= A2;
    P4 <= A3;
    P5 <= A4;
    P6 <= A5;
end rtl;
