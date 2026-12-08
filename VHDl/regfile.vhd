library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity regfile is
    port (
        rst, clk, WE3 : in  std_logic;  
        rA1, rA2, wa3: in  std_logic_vector(4 downto 0);
        WD3 : in  std_logic_vector(31 downto 0);
        RD1, RD2 : out std_logic_vector(31 downto 0)
    );
end entity regfile;

architecture behave of regfile is
    type ramtype is array (31 downto 0) of std_logic_vector(31 downto 0);

    constant initial_values : ramtype := (
        8 => x"00000005",   
        9 => x"FFFFFFFD",  
        others => (others => '0')
    );

    signal mem : ramtype;
begin
    
    process (clk, rst)
    begin
        if rst = '1' then
            mem <= initial_values;
        elsif rising_edge(clk) then
            if WE3 = '1' and wa3 /= "00000" then  
                mem(to_integer(unsigned(wa3))) <= WD3;
            end if;
        end if;
    end process;

    RD1 <= x"00000000" when rA1 = "00000" else mem(to_integer(unsigned(rA1)));
    RD2 <= x"00000000" when rA2 = "00000" else mem(to_integer(unsigned(rA2)));
end architecture behave;
