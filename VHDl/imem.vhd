library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- synthesis translate_off
use std.textio.all;
use ieee.std_logic_textio.all;
-- synthesis translate_on


entity imem is
    port (
        addr : in std_logic_vector(7 downto 0);
        RD : out std_logic_vector(31 downto 0)
    );
end entity imem;

architecture behave of imem is
    type ramtype is array (255 downto 0) of std_logic_vector(31 downto 0);
    signal mem : ramtype := (others => (others => '0'));

    attribute ram_init_file : string;
    attribute ram_init_file of mem : signal is "memfile.mif";
begin
    -- synthesis translate_off
    carrega : process
        file f : text;
        variable l : line;
        variable w : std_logic_vector(31 downto 0);
        variable i : integer := 0;
        variable tmp : ramtype := (others => (others => '0'));
        variable st : file_open_status;
    begin
        file_open(st, f, "memfile.dat", read_mode);
        if st = open_ok then
            while not endfile(f) and i < 256 loop
                readline(f, l);
                if l'length > 0 then
                    hread(l, w);
                    tmp(i) := w;
                    i := i + 1;
                end if;
            end loop;
            file_close(f);
        end if;
        mem <= tmp;
        wait;
    end process carrega;
    -- synthesis translate_on

    RD <= mem(to_integer(unsigned(addr)));
end architecture behave;
