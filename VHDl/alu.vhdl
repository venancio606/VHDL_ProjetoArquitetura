library ieee;
use ieee.std_logic_1164.all;

entity alu is
    port (
        --shamt : in std_logic_vector(4 downto 0); tem q olhar c vamos usar isso ou nn 


        SrcA : in std_logic_vector(31 downto 0);
        SrcB : in std_logic_vector(31 downto 0);

        ALUResult : out std_logic_vector(31 downto 0);

        ALUControl : in std_logic_vector(2 downto 0);
        
        zero : out std_logic;
        overflow : out std_logic
    );
end entity alu;