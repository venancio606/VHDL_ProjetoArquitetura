library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mips is
    port (
        clk, rst : in  std_logic;
        Result, WriteData : out std_logic_vector(31 downto 0);
        zero: out std_logic;
        overflow : out std_logic;
        PC, PCBranch : out std_logic_vector(31 downto 0)
    );
end entity mips;


architecture struct of mips is

    component mux2
        generic (width : positive := 32);
        port (
            d0: in  std_logic_vector(width - 1 downto 0);
            d1: in  std_logic_vector(width - 1 downto 0);
            s: in  std_logic;
            y: out std_logic_vector(width - 1 downto 0)
        );
    end component;

    component flopr
        generic (width : positive);
        port (
            rst: in  std_logic;
            clk: in  std_logic;
            d : in  std_logic_vector(width - 1 downto 0);
            q: out std_logic_vector(width - 1 downto 0)
        );
    end component;

    component imem
        port (
            addr: in  std_logic_vector(7 downto 0);
            RD: out std_logic_vector(31 downto 0)
        );
    end component;

    component adder
        port (
            a: in  std_logic_vector(31 downto 0);
            b : in  std_logic_vector(31 downto 0);
            y: out std_logic_vector(31 downto 0)
        );
    end component;

    component controller
        port (
            Op, Funct : in  std_logic_vector(5 downto 0);
            MemtoReg  : out std_logic;
            MemWrite : out std_logic;
            Branch  : out std_logic;
            ALUSrc: out std_logic;
            RegDst : out std_logic;
            RegWrite : out std_logic;
            ALUControl : out std_logic_vector(2 downto 0)
        );
    end component;

    component regfile
        port (
            rst: in  std_logic;
            clk: in  std_logic;
            WE3: in  std_logic;
            rA1: in  std_logic_vector(4 downto 0);
            rA2: in  std_logic_vector(4 downto 0);
            wa3  : in  std_logic_vector(4 downto 0);
            WD3: in  std_logic_vector(31 downto 0);
            RD1 : out std_logic_vector(31 downto 0);
            RD2 : out std_logic_vector(31 downto 0)
        );
    end component;

    component signext
        port (
            a: in  std_logic_vector(15 downto 0);
            y: out std_logic_vector(31 downto 0)
        );
    end component;

    component alu
        port (
            SrcA: in  std_logic_vector(31 downto 0);
            SrcB: in  std_logic_vector(31 downto 0);
            ALUControl : in  std_logic_vector(2 downto 0);
            shamt: in  std_logic_vector(4 downto 0);
            ALUResult: out std_logic_vector(31 downto 0);
            zero: out std_logic;
            overflow : out std_logic
        );
    end component;

    component sl2
        port (
            a: in  std_logic_vector(31 downto 0);
            y: out std_logic_vector(31 downto 0)
        );
    end component;

    signal PCNext: std_logic_vector(31 downto 0);
    signal PCPlus4 : std_logic_vector(31 downto 0);
    signal PCSrc : std_logic;
    signal Instr   : std_logic_vector(31 downto 0);
    signal SignImm  : std_logic_vector(31 downto 0);
    signal SignImmSh : std_logic_vector(31 downto 0);
    signal SrcA : std_logic_vector(31 downto 0);
    signal SrcB : std_logic_vector(31 downto 0);
    signal WriteReg: std_logic_vector(4 downto 0);
    signal ALUResult: std_logic_vector(31 downto 0);

    
    signal MemtoReg : std_logic;
    signal MemWrite: std_logic;
    signal Branch: std_logic;
    signal ALUSrc : std_logic;
    signal RegDst: std_logic;
    signal RegWrite : std_logic;
    signal RegWriteEn : std_logic;   
    signal ALUControl : std_logic_vector(2 downto 0);

begin

    pcmux: mux2
        generic map(
            width => 32
        )
        port map(
            d0 => PCPlus4,
            d1 => PCBranch,
            s => PCSrc,
            y => PCNext
        );

    pcreg: flopr
        generic map(
            width => 32
        )
        port map(
            rst => rst,
            clk => clk,
            d => PCNext,
            q => PC
        );

    imem1: imem
        port map(
            addr => PC(9 downto 2),
            RD   => Instr
        );

    pcadd1: adder
        port map(
            a => PC,
            b => x"00000004",
            y => PCPlus4
        );

    cont: controller
        port map(
            Op => Instr(31 downto 26),
            Funct  => Instr(5 downto 0),
            MemtoReg => MemtoReg,
            MemWrite => MemWrite,
            Branch => Branch,
            ALUSrc => ALUSrc,
            RegDst  => RegDst,
            RegWrite  => RegWrite,
            ALUControl => ALUControl
        );

    rf: regfile
        port map(
            rst => rst,
            clk => clk,
            WE3 => RegWriteEn,
            rA1 => Instr(25 downto 21),
            rA2 => Instr(20 downto 16),
            wa3 => WriteReg,
            WD3 => Result,
            RD1 => SrcA,
            RD2 => WriteData
        );

    wrmux: mux2
        generic map(
            width => 5
        )
        port map(
            d0 => Instr(20 downto 16),
            d1 => Instr(15 downto 11),
            s => RegDst,
            y => WriteReg
        );

    se: signext
        port map(
            a => Instr(15 downto 0),
            y => SignImm
        );

    srcbmux: mux2
        generic map(
            width => 32
        )
        port map(
            d0 => WriteData,
            d1 => SignImm,
            s  => ALUSrc,
            y  => SrcB
        );

    mainalu: alu
        port map(
            SrcA => SrcA,
            SrcB  => SrcB,
            ALUControl => ALUControl,
            shamt => Instr(10 downto 6),
            ALUResult => ALUResult,
            zero => zero,
            overflow => overflow
        );

    immsh: sl2
        port map(
            a => SignImm,
            y => SignImmSh
        );

    pcadd2: adder
        port map(
            a => SignImmSh,
            b => PCPlus4,
            y => PCBranch
        );

    PCSrc <= Branch and zero;
    Result <= ALUResult;
    RegWriteEn <= RegWrite and (not overflow);

end architecture struct;
