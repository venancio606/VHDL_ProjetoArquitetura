library ieee;
use ieee.std_logic_1164.all;

entity flopr is
    generic (width : positive);
    port (
        rst : in std_logic;
        clk : in std_logic;
        d : in std_logic_vector(width - 1 downto 0);
        q : out std_logic_vector(width - 1 downto 0)
    );
end entity flopr;
