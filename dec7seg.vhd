library ieee;
use ieee.std_logic_1164.all;

entity dec7seg is
    port (
        S   : in  std_logic_vector(3 downto 0);
        HEX : out std_logic_vector(6 downto 0)  -- HEX(0)=a ... HEX(6)=g, ativo em 0
    );
end entity;

architecture estrutura of dec7seg is
    signal s3, s2, s1, s0 : std_logic;
begin
    s3 <= S(3);
    s2 <= S(2);
    s1 <= S(1);
    s0 <= S(0);
	 
	 -- a
    HEX(0) <= (not s3 and not s2 and not s1 and s0) or (not s3 and s2 and not s1 and not s0)
              or (s3 and not s2 and s1 and s0) or (s3 and s2 and not s1 and s0);

    -- b
    HEX(1) <= (s3 and s2 and not s0) or (s2 and s1 and not s0)
              or (s3 and s1 and s0) or (not s3 and s2 and not s1 and s0);

    -- c
    HEX(2) <= (s3 and s2 and not s0) or (s3 and s2 and s1)
              or (not s3 and not s2 and s1 and not s0);

    -- d 
    HEX(3) <= (not s2 and not s1 and s0) or (not s3 and s2 and not s1 and not s0)
              or (s2 and s1 and s0) or (s3 and not s2 and s1 and not s0);

    -- e
    HEX(4) <= (not s3 and s0) or (not s2 and not s1 and s0)
              or (not s3 and s2 and not s1);

    -- f
    HEX(5) <= (not s3 and not s2 and s0) or (not s3 and not s2 and s1)
              or (not s3 and s1 and s0) or (s3 and s2 and not s1 and s0);

    -- g
    HEX(6) <= (not s3 and not s2 and not s1) or (not s3 and s2 and s1 and s0)
              or (s3 and s2 and not s1 and not s0);

end architecture;