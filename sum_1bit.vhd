library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder is
    port (
        A    : in  std_logic;
        B    : in  std_logic;
        Ci   : in  std_logic;
        S    : out std_logic;
        Cout : out std_logic
    );
end full_adder;

architecture rtl of full_adder is
begin

    S <= A xor B xor Ci;

    Cout <= (A and B) or (A and Ci) or (B and Ci);

end rtl;
