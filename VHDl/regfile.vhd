library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std_unsigned.all;

entity regfile is
    port (
        rst : in std_logic;  --usada para carregar os valores iniciais dos registradores (ver Sec¸ao 7.) colocar no relatorio que usamos o rst para carregar os valores iniciais dos registradores
        clk, WE3 : in std_logic;
        rA1, rA2, wa3 : in std_logic_vector(4 downto 0);
        WD3 : in std_logic_vector(31 downto 0);
        RD1, RD2 : out std_logic_vector(31 downto 0)
    );
end entity regfile;

architecture behave of regfile is
    type ramtype is array (31 downto 0) of
        std_logic_vector(31 downto 0);

    constant initial_values : ramtype := (
        8 => x"00000005",   -- $t0: exemplo
        9 => x"FFFFFFFD",   -- $t1: exemplo
        others => (others => '0')
    );

    signal mem : ramtype;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                mem <= initial_values;
            elsif WE3 = '1' and wa3 /= "00000" then
                mem(to_integer(wa3)) <= WD3;
            end if;
        end if;
    end process;

    process (all)
    begin
        if to_integer(rA1) = 0 then
            RD1 <= x"00000000";
        else
            RD1 <= mem(to_integer(rA1));
        end if;

        if to_integer(rA2) = 0 then
            RD2 <= x"00000000";
        else
            RD2 <= mem(to_integer(rA2));
        end if;
    end process;
end architecture behave;