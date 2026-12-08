library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
    port (

        SrcA : in std_logic_vector(31 downto 0);
        SrcB : in std_logic_vector(31 downto 0);

        ALUResult : out std_logic_vector(31 downto 0);

        ALUControl : in std_logic_vector(2 downto 0);
        
        shamt : in std_logic_vector(4 downto 0);
        zero : out std_logic;
        overflow : out std_logic
    );
end entity alu;

architecture behave of alu is
begin
    process (SrcA, SrcB, ALUControl)
        variable res : std_logic_vector(31 downto 0);
        variable ov  : std_logic;
    begin
        ov  := '0';
        res := (others => '0');

    case ALUControl is
        when "000" => res := SrcA and SrcB;

        when "001" => res := SrcA or SrcB;

        when "010" => res := std_logic_vector(unsigned(SrcA) + unsigned(SrcB));
        
        ov  := (SrcA(31) xnor SrcB(31)) and (SrcA(31) xor res(31));

        when "011" => res := SrcA xor SrcB;


        when "110" => res := std_logic_vector(unsigned(SrcA) - unsigned(SrcB));
        
        ov  := (SrcA(31) xor SrcB(31)) and (SrcA(31) xor res(31));

        when others => res := (others => '0');
        end case;

        ALUResult <= res;
        overflow  <= ov;

        if 
            res = x"00000000" then zero <= '1';
        else
            zero <= '0'; end if;
    end process;
end architecture behave;