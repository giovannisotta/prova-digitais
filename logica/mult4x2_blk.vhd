-- BLOCO: multiplicador 4 bits x 2 bits = 6 bits (GATE LEVEL)
-- Entradas : A0..A3 (4 bits) e B0, B1 (2 bits)
-- Saidas   : P0..P5      P = A * B  (maximo 15*3 = 45)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mult4x2_blk is
    port (
        A0, A1, A2, A3         : in  std_logic;
        B0, B1                 : in  std_logic;
        P0, P1, P2, P3, P4, P5 : out  std_logic
    );
end mult4x2_blk;

architecture gate of mult4x2_blk is
    signal p00, p10, p20, p30 : std_logic;   -- Ai and B0
    signal p01, p11, p21, p31 : std_logic;   -- Ai and B1
    signal k1, k2, k3         : std_logic;   -- vai-uns
begin
    -- produtos parciais (portas AND)
    p00 <= A0 and B0;
    p10 <= A1 and B0;
    p20 <= A2 and B0;
    p30 <= A3 and B0;
    p01 <= A0 and B1;
    p11 <= A1 and B1;
    p21 <= A2 and B1;
    p31 <= A3 and B1;

    -- coluna 0
    P0 <= p00;

    -- coluna 1: meio somador
    P1 <= p10 xor p01;
    k1 <= p10 and p01;

    -- coluna 2: somador completo
    P2 <= p20 xor p11 xor k1;
    k2 <= (p20 and p11) or (k1 and (p20 xor p11));

    -- coluna 3: somador completo
    P3 <= p30 xor p21 xor k2;
    k3 <= (p30 and p21) or (k2 and (p30 xor p21));

    -- coluna 4: meio somador (o vai-um e o bit 5)
    P4 <= p31 xor k3;
    P5 <= p31 and k3;
end gate;
