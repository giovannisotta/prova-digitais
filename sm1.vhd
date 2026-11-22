library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sm1 is
    port (
        Q : in  std_logic_vector(3 downto 0);
        D : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of sm1 is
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

end rtl;
