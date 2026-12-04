library IEEE;
use IEEE.STD_LOGIC_1164.all;

entity aludec is
  port(
    funct : in  std_logic_vector(5 downto 0);
    ALUOp : in  std_logic_vector(1 downto 0);
    ALUControl : out std_logic_vector(2 downto 0)
  );
end aludec;

architecture behave of aludec is

begin
  process(ALUOp, funct)
  begin
    case ALUOp is
      when "00" => ALUControl <= "010";
      when "01" => ALUControl <= "110";
      when others =>
        case funct is
          when "100000" => ALUControl <= "010"; 
          when "100010" => ALUControl <= "110"; 
          when "100100" => ALUControl <= "000"; 
          when "100101" => ALUControl <= "001";
          when "100110" => ALUControl <= "011"; 
          when "000000" => ALUControl <= "100"; 
          when others => ALUControl <= "101"; 
        end case;
    end case;
  end process;
end behave;