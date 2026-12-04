library ieee;
use ieee.std_logic_1164.all;

entity controller is
    port (
        Op : in std_logic_vector(5 downto 0);
        Funct : in std_logic_vector(5 downto 0);

        MemtoReg : out std_logic;
        MemWrite : out std_logic;
        Branch : out std_logic;
        ALUSrc : out std_logic;
        RegDst : out std_logic;
        RegWrite : out std_logic;
        
        ALUControl : out std_logic_vector(2 downto 0)
    );
end entity controller;