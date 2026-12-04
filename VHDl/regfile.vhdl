library ieee;
use ieee.std_logic_1164.all;

entity regfile is
    port (
            -- rst : in std_logic;  usada para carregar os valores iniciais dos registradores (ver Sec¸ao 7.) 
        clk, WE3 : in std_logic;
        rA1, rA2, wa3 : in std_logic_vector(4 downto 0);
        WD3 : in std_logic_vector(31 downto 0);
        RD1, RD2 : out std_logic_vector(31 downto 0)
    );
end entity regfile;