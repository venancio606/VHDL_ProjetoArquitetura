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

  signal controls : std_logic_vector(7 downto 0);  -- vetor de controle que vai ser usado para controlar os sinais de controle do processador
begin
  process(op)
  begin
    case op is
      when "000000" => controls <= "11000010"; 
      when others => controls <= "00000000"; 
    end case;
  end process;

  RegWrite <= controls(7);  -- vai pegar o bit 7 do vetor de controle e vai atribuir ao sinal RegWrite vai vai ser assim para todos os sinais de controle do processador abaixo
  RegDst <= controls(6);  -- vai pegar o bit 6
  ALUSrc <= controls(5);  -- o 5
  Branch <= controls(4);  -- o 4
  MemWrite <= controls(3); -- o 3
  MemtoReg <= controls(2); -- o 2
  ALUOp <= controls(1 downto 0);
end behave;