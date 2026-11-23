-- BLOCO: multiplicador por 4 (shift de 2 posicoes a esquerda)
-- Entradas : A0..A3      (A3 = bit mais significativo)
-- Saidas   : P0..P5      P = A * 4  (6 bits)
-- Sem portas logicas: so fiacao. P0 e P1 sao fixos em 0.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mult4_x4_blk is
    port (
        A0, A1, A2, A3         : in  std_logic;
        P0, P1, P2, P3, P4, P5 : out std_logic
    );
end mult4_x4_blk;

architecture rtl of mult4_x4_blk is
begin
    P0 <= '0';
    P1 <= '0';
    P2 <= A0;
    P3 <= A1;
    P4 <= A2;
    P5 <= A3;
end rtl;
