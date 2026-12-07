library ieee;
use ieee.std_logic_1164.all;

entity mips is
    port (
        clk, rst : in std_logic;

        Result, WriteData : out std_logic_vector(31 downto 0);

        zero, overflow : out std_logic;
        
        PC, PCBranch : out std_logic_vector(31 downto 0)
    );
end entity mips;


