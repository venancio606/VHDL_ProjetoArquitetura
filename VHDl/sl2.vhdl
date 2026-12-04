library ieee;
use ieee.std_logic_1164.all;

entity sl2 is
    port (
        a : in std_logic_vector(31 downto 0);
        
        y : out std_logic_vector(31 downto 0)
    );
end entity sl2;