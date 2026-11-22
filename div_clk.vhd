library ieee;
use ieee.std_logic_1164.all;

entity div_clk is
    port (
        clk_in : in  std_logic;
		  reset_n: in 	std_logic;
        f1     : out std_logic;  -- 0,25 Hz
        f2     : out std_logic;  -- 0,5 Hz
        f3     : out std_logic;  -- 1 Hz
        f4     : out std_logic   -- 2 Hz
    );
end entity;

architecture comportamento of div_clk is
    constant LIM1 : integer := 80-1;	--100000000 - 1;
    constant LIM2 : integer := 40-1;	--50000000  - 1;
    constant LIM3 : integer := 20-1;	--25000000  - 1;
    constant LIM4 : integer := 10-1; --12500000  - 1;

    signal cont1 : integer range 0 to LIM1 := 0;
    signal cont2 : integer range 0 to LIM2 := 0;
    signal cont3 : integer range 0 to LIM3 := 0;
    signal cont4 : integer range 0 to LIM4 := 0;

    signal c1, c2, c3, c4 : std_logic := '0';
begin
    process (clk_in)
    begin
        if rising_edge(clk_in) then
            if reset_n = '0' then
                cont1 <= 0;  c1 <= '0';
                cont2 <= 0;  c2 <= '0';
                cont3 <= 0;  c3 <= '0';
                cont4 <= 0;  c4 <= '0';
            else 

                if cont1 = LIM1 then
                    cont1 <= 0;
                    c1    <= not c1;
                else
                    cont1 <= cont1 + 1;
                end if;

                if cont2 = LIM2 then
                    cont2 <= 0;
                    c2    <= not c2;
                else
                    cont2 <= cont2 + 1;
                end if;

                if cont3 = LIM3 then
                    cont3 <= 0;
                    c3    <= not c3;
                else
                    cont3 <= cont3 + 1;
                end if;

                if cont4 = LIM4 then
                    cont4 <= 0;
                    c4    <= not c4;
                else
                    cont4 <= cont4 + 1;
                end if;
            end if;
        end if;
    end process;

    f1 <= c1;
    f2 <= c2;
    f3 <= c3;
    f4 <= c4;
end architecture;
