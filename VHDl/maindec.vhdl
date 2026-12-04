library IEEE;
use IEEE.STD_LOGIC_1164.all;

entity maindec is
  port(
    Op : in  std_logic_vector(5 downto 0);
    MemtoReg, MemWrite, Branch, ALUSrc, RegDst, RegWrite  : out std_logic;
    ALUOp    : out std_logic_vector(1 downto 0)
  );
end maindec;

architecture behave of maindec is

  signal controls : std_logic_vector(7 downto 0);
begin
  process(op)
  begin
    case op is
      when "000000" => controls <= "11000010"; 
      when others => controls <= "00000000"; 
    end case;
  end process;

  RegWrite <= controls(7);
  RegDst <= controls(6);
  ALUSrc <= controls(5);
  Branch <= controls(4);
  MemWrite <= controls(3);
  MemtoReg <= controls(2);
  ALUOp <= controls(1 downto 0);
end behave;