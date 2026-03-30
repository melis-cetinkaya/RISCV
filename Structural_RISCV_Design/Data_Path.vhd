----------------------------------------------------------------
--Project of Group 2
--Members:
--Kaan Yasar         kaan.yasar@tum.de
--Melis Cetinkaya    melis.cetinkaya@tum.de

--This File is written by Melis Cetinkaya and Kaan Yasar

----------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Data_Path is
  Port (
  Mem_data_out : in std_logic_vector(31 downto 0);
  mem_data_in : out std_logic_vector(31 downto 0);
  clk, res : in std_logic;
  DMEM_en, PMEM_en :out std_logic;
  mem_addr, PC_out : out std_logic_vector(17 downto 0);
  mem_rd_wr : out std_logic;
  mem_whb : out std_logic_vector(1 downto 0)
  );
end Data_Path;

architecture RTL of Data_Path is

-- Component Declarations 
Component Instruction_Decoder
    Port (
    Instr : in std_logic_vector(31 downto 0);
    Instr_fetc, res : in std_logic;
    PC: in std_logic_vector(17 downto 0);
    rs1_in, rs2_in : in std_logic_vector(31 downto 0);
    func : out std_logic_vector(3 downto 0);
    Opcode: out std_logic_vector(6 downto 0);
    func3: out std_logic_vector(2 downto 0);
    Imm, Operand1, Operand2, st_data : out std_logic_vector(31 downto 0);
    rs1, rs2, rd : out std_logic_vector(4 downto 0);
    reg_mux : out std_logic_vector(2 downto 0)
    );
end Component;

Component Tmp 
    Port(
    res_alu, st_data : in std_logic_vector(31 downto 0);
    TMP_en, clk : in std_logic;
    Opcode5 : in std_logic;
    func3 : in std_logic_vector(2 downto 0);
    rd_wr : out std_logic;
    addr: out std_logic_vector(17 downto 0);
    mem_data: out std_logic_vector(31 downto 0);
    whb: out std_logic_vector(1 downto 0)
    );
end Component;

Component PcCtrl 
        Port (  imm : in std_logic_vector (31 downto 0);
                PC_en, Pmem_en : in std_logic;
                condition_branch: in std_logic;
                Opcode : in std_logic_vector (6 downto 0); 
                Jalr_addr : in std_logic_vector (31 downto 0); 
                PC_addr_in : in std_logic_vector (17 downto 0);
                PC_addr_out : out std_logic_vector (17 downto 0);
                clk, rst : in std_logic;
                Instr_fet: out std_logic);
                             
end Component;

Component Controller 
    Port (clk, rst : in std_logic;
          Opcode : in std_logic_vector (6 downto 0);        
          PMEM_en, PC_en, RF_en, TMP_en, DMEM_en, active : out std_logic);
end Component;

Component Alu
    Port ( op1, op2 : in std_logic_vector(31 downto 0);
           operation : in std_logic_vector(3 downto 0);
           res : out std_logic_vector(31 downto 0);
           condition : out std_logic
    );
end Component;

Component reg_file 
        Port( rd_in : in std_logic_vector (31 downto 0);
            rst       : in std_logic; 
            enable    : in std_logic;
            clk       : in std_logic; 
            rs1_out, rs2_out     : out std_logic_vector (31 downto 0);
           addr_rs1, addr_rs2, addr_rd :  in std_logic_vector(4 downto 0));
end component;

--Alu
Signal op1, op2: std_logic_vector (31 downto 0);
Signal operation: std_logic_vector (3 downto 0);
Signal condition_branch : std_logic;
Signal res_alu: std_logic_vector (31 downto 0);


--Instruction Decoder 
Signal rs1_in, rs2_in: std_logic_vector(31 downto 0);
Signal Imm, store_data : std_logic_vector(31 downto 0);
Signal Instr_fetched : std_logic;
Signal PC : std_logic_vector (17 downto 0);
Signal Opcode : std_logic_vector (6 downto 0);
Signal Func3, regmux : std_logic_vector (2 downto 0);
Signal rs1, rs2, rd : std_logic_vector (4 downto 0);

--Controller
Signal PC_en, P_mem_en, RF_en, TMP_en, active : std_logic ;

-- Register File 
Signal wr_data : std_logic_vector (31 downto 0);

begin
-- Output Signal for PMEM 
PC_out <= PC;
PMEM_en <= P_mem_en;

a : Alu PORT MAP( op1 => op1, op2 => op2, operation => operation, res => res_alu, condition => condition_branch);
Instr_Decoder : Instruction_Decoder PORT MAP ( Instr => Mem_data_out, Instr_fetc => Instr_fetched, res => res, PC => PC, rs1_in => rs1_in, rs2_in => rs2_in, func => operation, Opcode => Opcode, func3 => func3, Imm => Imm, Operand1 => Op1, Operand2 => Op2, st_data => store_data, rs1 => rs1, rs2 => rs2, rd => rd, reg_mux => regmux);
FSM: Controller PORT MAP ( clk => clk, rst => res, Opcode => Opcode, PMEM_en => P_mem_en, PC_en => PC_en, RF_en => RF_en, TMP_en => TMP_en, DMEM_en => DMEM_en, active => active) ;
PcCrl : PcCtrl PORT MAP ( imm => Imm, PC_en => PC_en, Pmem_en => P_mem_en, condition_branch => condition_branch, Opcode => Opcode, Jalr_addr => res_alu, PC_addr_in => PC, PC_addr_out => PC, clk => clk, rst => res, Instr_fet => Instr_fetched); 
temp : TMP PORT MAP ( res_alu => res_alu , st_data => store_data, TMP_en => TMP_en, clk => clk, Opcode5 => Opcode(5), func3 => func3, rd_wr => mem_rd_wr, addr => mem_addr, mem_data => mem_data_in, whb => mem_whb);
RF : reg_file PORT MAP (rd_in => wr_data, rst => res, enable => RF_en, clk => clk, rs1_out => rs1_in, rs2_out => rs2_in, addr_rs1 => rs1, addr_rs2 => rs2, addr_rd => rd);

-- Register Multiplexer Process Written by Kaan Yasar
process(regmux, mem_data_out, PC, res_alu)
begin
case regmux is
when "000" => --LB
    wr_data(7 downto 0) <= mem_data_out(7 downto 0); 
    wr_data(31 downto 8) <= (others => mem_data_out(7));
when "001" => --LH
    wr_data(15 downto 0) <= mem_data_out(15 downto 0); 
    wr_data(31 downto 16) <= (others => mem_data_out(15));
when "010" => --LW
    wr_data<= mem_data_out;
when "100" => --LBU
    wr_data(7 downto 0) <= mem_data_out(7 downto 0); 
    wr_data(31 downto 8) <= (others => '0');
when "101" => --LHU
    wr_data(15 downto 0) <= mem_data_out(15 downto 0); 
    wr_data(31 downto 16) <= (others => '0');
when "110" => --Res Alu
    wr_data <= res_alu;
when "111" => --PC+4
    wr_data(17 downto 0) <= PC;
    wr_data(31 downto 18) <= (others => '0');
when others =>
    wr_data <= X"00000000";
end case;
end process;
end RTL;