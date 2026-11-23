-- BLOCO: somador de 7 bits + 7 bits (GATE LEVEL, ripple carry)
-- Entradas : A0..A6, B0..B6 e Cin
-- Saidas   : S0..S6 e Cout       S = A + B + Cin
-- Entrada que nao for usada deve ser ligada FORA do bloco a '0' (GND).
-- Ex.: operando de 6 bits -> A6 = '0'.   Sem carry de entrada -> Cin = '0'.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder7_blk is
    port (
        A0, A1, A2, A3, A4, A5, A6 : in  std_logic;
        B0, B1, B2, B3, B4, B5, B6 : in  std_logic;
        Cin                        : in  std_logic;
        S0, S1, S2, S3, S4, S5, S6 : out std_logic;
        Cout                       : out std_logic
    );
end adder7_blk;

architecture gate of adder7_blk is
    signal c1, c2, c3, c4, c5, c6 : std_logic;   -- vai-um que entra em cada bit
begin
    -- bit 0
    S0 <= A0 xor B0 xor Cin;
    c1 <= (A0 and B0) or (Cin and (A0 xor B0));
    -- bit 1
    S1 <= A1 xor B1 xor c1;
    c2 <= (A1 and B1) or (c1 and (A1 xor B1));
    -- bit 2
    S2 <= A2 xor B2 xor c2;
    c3 <= (A2 and B2) or (c2 and (A2 xor B2));
    -- bit 3
    S3 <= A3 xor B3 xor c3;
    c4 <= (A3 and B3) or (c3 and (A3 xor B3));
    -- bit 4
    S4 <= A4 xor B4 xor c4;
    c5 <= (A4 and B4) or (c4 and (A4 xor B4));
    -- bit 5
    S5 <= A5 xor B5 xor c5;
    c6 <= (A5 and B5) or (c5 and (A5 xor B5));
    -- bit 6
    S6   <= A6 xor B6 xor c6;
    Cout <= (A6 and B6) or (c6 and (A6 xor B6));
end gate;
