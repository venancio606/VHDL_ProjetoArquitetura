library ieee;
use ieee.std_logic_1164.all;

entity mux2 is
    generic (width : positive);
    port (
        d0 : in std_logic_vector(width - 1 downto 0);
        d1 : in std_logic_vector(width - 1 downto 0);
        s : in std_logic;
        y : out std_logic_vector(width - 1 downto 0)
    );
end entity mux2;