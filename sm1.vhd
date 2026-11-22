library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sm1 is
    port (
        CLK   : in  std_logic;
        RST_N : in  std_logic;
        EN    : in  std_logic;
        W1    : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of sm1 is
    signal Q, D : std_logic_vector(3 downto 0);
begin

    D(3) <= (not Q(3) and not Q(2)) or (not Q(2) and not Q(1))
            or (not Q(3) and not Q(1) and not Q(0)) or (not Q(3) and Q(1) and Q(0));

    D(2) <= (not Q(3) and not Q(0)) or (not Q(3) and Q(2) and not Q(1))
            or (Q(3) and Q(1) and not Q(0)) or (Q(3) and not Q(2) and not Q(1) and Q(0));

    D(1) <= (not Q(3) and not Q(1) and Q(0)) or (not Q(3) and Q(1) and not Q(0))
            or (not Q(2) and Q(1) and Q(0)) or (Q(3) and Q(1) and Q(0))
            or (not Q(2) and not Q(1) and Q(0));

    D(0) <= (Q(3) and not Q(2)) or (not Q(3) and Q(2) and not Q(0))
            or (Q(2) and not Q(1) and not Q(0)) or (not Q(2) and not Q(1) and Q(0));

    process(CLK, RST_N)
    begin
        if RST_N = '0' then
            Q <= "1111";
        elsif rising_edge(CLK) then
            if EN = '1' then
                Q <= D;
            end if;
        end if;
    end process;

    W1 <= Q;

end rtl;
