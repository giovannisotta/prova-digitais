library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fa_5bit is
    port (
        A    : in  std_logic_vector(4 downto 0);
        B    : in  std_logic_vector(4 downto 0);
        Ci   : in  std_logic;
        S    : out std_logic_vector(4 downto 0);
        Cout : out std_logic
    );
end fa_5bit;

architecture rtl of fa_5bit is
    component full_adder
        port (
            A, B, Ci : in  std_logic;
            S, Cout  : out std_logic
        );
    end component;

    signal C : std_logic_vector(4 downto 1);
begin

    FA0: full_adder port map (A(0), B(0), Ci,   S(0), C(1));
    FA1: full_adder port map (A(1), B(1), C(1), S(1), C(2));
    FA2: full_adder port map (A(2), B(2), C(2), S(2), C(3));
    FA3: full_adder port map (A(3), B(3), C(3), S(3), c(4));
	 FA4: full_adder port map (A(4), B(4), C(4), S(4), Cout);

  end rtl;
