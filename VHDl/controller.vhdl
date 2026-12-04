library IEEE;
use IEEE.STD_LOGIC_1164.all;

entity controller is
  port(
    Op, Funct: in  std_logic_vector(5 downto 0);
    MemtoReg, MemWrite, Branch, ALUSrc, RegDst, RegWrite  : out std_logic;
    ALUControl : out std_logic_vector(2 downto 0)
  );
end controller;

architecture struct of controller is
  component maindec
    port(
      op : in  std_logic_vector(5 downto 0);
      MemtoReg : out std_logic;
      MemWrite : out std_logic;
      Branch : out std_logic;
      ALUSrc : out std_logic;
      RegDst : out std_logic;
      RegWrite : out std_logic;
      ALUOp : out std_logic_vector(1 downto 0)
    );
  end component;

  component aludec
    port(
      funct : in  std_logic_vector(5 downto 0);
      ALUOp : in  std_logic_vector(1 downto 0);
      ALUControl : out std_logic_vector(2 downto 0)
    );
  end component;

  signal ALUOp : std_logic_vector(1 downto 0);
  signal ALUCtrl : std_logic_vector(2 downto 0);
  signal RegWriteMain : std_logic;
  signal FunctInvalid : std_logic;
begin

  md: maindec
    port map(
      op  => Op,
      MemtoReg => MemtoReg,
      MemWrite => MemWrite,
      Branch  => Branch,
      ALUSrc => ALUSrc,
      RegDst => RegDst,
      RegWrite => RegWriteMain,
      ALUOp => ALUOp
    );

  ad: aludec
    port map(
      funct => Funct,
      ALUOp => ALUOp,
      ALUControl => ALUCtrl
    );

  ALUControl <= ALUCtrl;
  FunctInvalid <= ALUCtrl(2) and (not ALUCtrl(1)) and ALUCtrl(0); 
  RegWrite <= RegWriteMain and (not FunctInvalid);
end struct;