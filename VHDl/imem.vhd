library ieee;
use ieee.std_logic_1164.all;

entity imem is
    port (
        addr : in std_logic_vector(7 downto 0);

        RD : out std_logic_vector(31 downto 0)
    );
end entity imem;
