----------------------------------------------------------------
--Project of Group 2
--Members:
--Kaan Yasar         kaan.yasar@tum.de
--Melis Cetinkaya    melis.cetinkaya@tum.de

--This File is written by Kaan Yasar

----------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Instruction_type is
    Port (
    res, Instruction_fetched : in std_logic;
    Instr : in std_logic_vector(31 downto 0);
    func : out std_logic_vector(3 downto 0); 
    imm_extd : out std_logic_vector(31 downto 0);
    Opcd1 : out std_logic_vector(6 downto 0);
    Opcd2 : out std_logic_vector(6 downto 0);
    Fnc3 : out std_logic_vector(2 downto 0);
    rs1, rs2, rd : out std_logic_vector(4 downto 0);
    reg_mux : out std_logic_vector(2 downto 0)
    );
end Instruction_type;

architecture Behavioral of Instruction_type is

begin
        -- table of reg mux
--            reg_mux <= "000"; --Load Byte
--            reg_mux <= "001"; --Load Half
--            reg_mux <= "010"; --Load Word
--            reg_mux <= "100"; --Load Byte Unsigned
--            reg_mux <= "101"; --Load Half Unsigned
--            reg_mux <= "110"; --Result Alu
--            reg_mux <= "111"; --PC + 4

        -- table of func (operation for ALU)
--            func <= "0000"; --add
--            func <= "0001"; --sub
--            func <= "0010"; --and
--            func <= "0011"; --or
--            func <= "0100"; --xor
--            func <= "0101"; --sll
--            func <= "0110"; --slr
--            func <= "0111"; --sar
--            func <= "1000"; --slt
--            func <= "1111"; --sltu
--            func <= "1100"; --less than(branch)
--            func <= "1001"; --equal (branch)
--            func <= "1010"; --unequal(branch)
--            func <= "1011"; --greater than(branch)
--            func <= "1101"; -- less than unsigned (branch)
--            func <= "1110"; -- greater than unsigned (branch)

    
    p1: process(Instruction_fetched)
    begin
    if res ='0' then
    if Instruction_fetched'EVENT AND Instruction_fetched = '1' then
    
    rd(4 downto 0) <= Instr(11 downto 7);
    rs1(4 downto 0) <= Instr(19 downto 15);
    rs2(4 downto 0) <= Instr(24 downto 20);
    Fnc3 <= Instr(14 downto 12);
    Opcd1 <= Instr(6 downto 0);
    Opcd2 <= Instr(6 downto 0);
 
    case Instr(6 downto 0) is
    when "0000000" => --code nop
        func <= "0000";
    when "0000001" => --code stop
        null;
    when "0000011" => --code load
        reg_mux <= Instr(14 downto 12);
        func <= "0000";
        imm_extd(4 downto 0) <= Instr(24 downto 20);
        imm_extd(11 downto 5) <= Instr(31 downto 25);
        imm_extd(31 downto 12) <= (others => Instr(31));
    when "0100011"=> --code store
        func <= "0000";
        imm_extd(4 downto 0) <= Instr(11 downto 7);
        imm_extd(11 downto 5) <= Instr(31 downto 25);
        imm_extd(31 downto 12) <= (others => Instr(31));
    when "0010011"=> --code imm
        reg_mux <= "110"; --res alu
        if Instr(14 downto 12) = "000" then   --ADDI
            func <= "0000";
        elsif Instr(14 downto 12) = "001" then  --SLLI
            func <= "0101";
        elsif Instr(14 downto 12) = "010" then  --SLTI
            func <= "1111";
        elsif Instr(14 downto 12) = "011" then   -- SLTIU
            func <= "1000";
        elsif Instr(14 downto 12) = "100" then
            func <= "0100";
        elsif Instr(14 downto 12) = "101" then
            if Instr(30) = '0' then
                func <= "0110";
            else
                func <= "0111";
            end if;
        elsif Instr(14 downto 12) = "110" then
            func <= "0011";
        elsif Instr(14 downto 12) = "111" then
            func <= "0010";
        end if;
        imm_extd(4 downto 0) <= Instr(24 downto 20);
        imm_extd(11 downto 5) <= Instr(31 downto 25);
        imm_extd(31 downto 12) <= (others => Instr(31));
    when "0110111"=> --code lui
        reg_mux <= "110"; --res alu
        func <= "0000"; --add
        imm_extd(31 downto 25) <= Instr(31 downto 25);
        imm_extd(24 downto 20) <= Instr(24 downto 20);
        imm_extd(19 downto 15) <= Instr(19 downto 15);
        imm_extd(14 downto 12) <= Instr(14 downto 12);
        imm_extd(11 downto 0) <= (others => '0');
    when "0010111"=> --code auipc
        reg_mux <= "110"; --res alu
        func <= "0000"; --add
        imm_extd(31 downto 25) <= Instr(31 downto 25);
        imm_extd(24 downto 20) <= Instr(24 downto 20);
        imm_extd(19 downto 15) <= Instr(19 downto 15);
        imm_extd(14 downto 12) <= Instr(14 downto 12);
        imm_extd(11 downto 0) <= (others => '0');
    when "0110011"=> --code r2r
        reg_mux <= "110"; --res alu
        if Instr(14 downto 12) = "000" then
            if Instr(30) = '0' then
                func <= "0000";
            else
                func <= "0001";
            end if;
        elsif Instr(14 downto 12) = "001" then
            func <= "0101";
        elsif Instr(14 downto 12) = "010" then
            func <= "1111";
        elsif Instr(14 downto 12) = "011" then
            func <= "1000";
        elsif Instr(14 downto 12) = "100" then
            func <= "0100";
        elsif Instr(14 downto 12) = "101" then
            if Instr(30) = '0' then
                func <= "0110";
            else
                func <= "0111";
            end if;
        elsif Instr(14 downto 12) = "110" then
            func <= "0011";
        elsif Instr(14 downto 12) = "111" then
            func <= "0010";
        end if;
    when "1101111"=> --code jal
        reg_mux <= "111"; --PC + 4
        imm_extd(0) <= '0';
        imm_extd(10 downto 1) <= Instr(30 downto 21);
        imm_extd(11) <= Instr(20);
        imm_extd(19 downto 12) <= Instr(19 downto 12);
        imm_extd(31 downto 20) <= (others => Instr(31));
    when "1100111"=> --code jalr
        reg_mux <= "110"; --res alu
        func <= "0000"; --add
        imm_extd(4 downto 0) <= Instr(24 downto 20);
        imm_extd(11 downto 5) <= Instr(31 downto 25);
        imm_extd(31 downto 12) <= (others => Instr(31));
    when "1100011"=> --code branch
        if Instr(14 downto 12) = "000" then --BEQ
            func <= "1001";
        elsif Instr(14 downto 12) = "001" then --BUEQ
            func <= "1010";
        elsif Instr(14 downto 12) = "100" then --BLT
            func <= "1100";
        elsif Instr(14 downto 12) = "101" then --BGE
            func <= "1011";
        elsif Instr(14 downto 12) = "110" then -- BLTU
            func <= "1101" ;
        elsif Instr(14 downto 12) = "111" then -- BGEU
            func <= "1110" ;
        end if;
        imm_extd(0) <= '0';
        imm_extd(10 downto 5) <= Instr(30 downto 25);
        imm_extd(11) <= Instr(7);
        imm_extd(4 downto 1) <= Instr(11 downto 8);
        imm_extd(31 downto 12) <= (others => Instr(31));
        
    when others => 
        report "no opcode detected in ins fet";
    end case;
    end if;
    elsif res = '1' then
        func <= "0000";
        imm_extd <= X"00000000";
        Opcd1 <= "0000000";
        Opcd2 <= "0000000";
        rs1 <= "00000";
        rs2 <= "00000";
        rd <= "00000";
    end if;
    end process;

end Behavioral;

-----------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Set_Operand is
    Port(
    Imm_data, rs1_data, rs2_data : in std_logic_vector(31 downto 0);
    Operand1, Operand2, store_data : out std_logic_vector(31 downto 0);
    Opcode: in std_logic_vector(6 downto 0);
    PC : in std_logic_vector (17 downto 0)
    );
end Set_Operand;

architecture Behavioral of Set_Operand is
begin
p1:process(Opcode, rs1_data, rs2_data, Imm_data, PC)
begin
    case Opcode is
    when "0000000" => --code nop
        Operand1 <= X"00000000";
        Operand2 <= X"00000000";
    when "0000011" => --code load
        Operand1 <= rs1_data; 
        Operand2 <= Imm_data;
    when "0100011"=> --code store
        Operand1 <= rs1_data; 
        Operand2 <= Imm_data;
        store_data <= rs2_data;
    when "0010011"=> --code imm
        Operand1 <= rs1_data; 
        Operand2 <= Imm_data;
    when "0110111"=> --code lui
        Operand1 <= Imm_data;
        Operand2 <= X"00000000";
    when "0010111"=> --code auipc
        Operand1 <= Imm_data;
        Operand2(17 downto 0) <= PC;
        Operand2(31 downto 18) <= (others => '0');
    when "0110011"=> --code r2r
        Operand1 <= rs1_data;
        Operand2 <= rs2_data;
    when "1101111"=> --code jal
        null;
    when "1100111"=> --code jalr
        Operand1 <= rs1_data;
        Operand2 <= Imm_data;
    when "1100011"=> --code branch
        Operand1 <= rs1_data;
        Operand2 <= rs2_data;
    when others =>
        report "no opcode detected in set op";
    end case;
end process;
end Behavioral;

-----------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Instruction_Decoder is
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
end Instruction_Decoder;

architecture Behavioral of Instruction_Decoder is
    
    Component Instruction_type
    Port (
    res, Instruction_fetched : in std_logic;
    Instr : in std_logic_vector(31 downto 0);
    func : out std_logic_vector(3 downto 0); 
    imm_extd : out std_logic_vector(31 downto 0);
    Opcd1 : out std_logic_vector(6 downto 0);
    Opcd2 : out std_logic_vector(6 downto 0);
    Fnc3 : out std_logic_vector(2 downto 0);
    rs1, rs2, rd : out std_logic_vector(4 downto 0);
    reg_mux : out std_logic_vector(2 downto 0)
    );
    end Component;
    
    Component Set_Operand
    Port(
    Imm_data, rs1_data, rs2_data : in std_logic_vector(31 downto 0);
    Operand1, Operand2, store_data : out std_logic_vector(31 downto 0);
    Opcode: in std_logic_vector(6 downto 0);
    PC : in std_logic_vector (17 downto 0)
    );
    end Component;
    
    Signal alu_func: std_logic_vector(3 downto 0);
    Signal Op: std_logic_vector(6 downto 0);
    Signal PC_sig: std_logic_vector (17 downto 0);
    Signal Imm_sig: std_logic_vector(31 downto 0);

begin

    Imm <= Imm_sig;
    func <= alu_func;
    Pc_sig <= PC;

    in_typ: Instruction_Type PORT MAP(
        res => res,
        Instruction_fetched => Instr_fetc,
        Instr => Instr,
        func => alu_func,
        imm_extd => Imm_sig,
        Opcd1 => Opcode,
        Opcd2 => op,
        Fnc3 => func3,
        rs1 => rs1,
        rs2 => rs2,
        rd => rd,
        reg_mux => reg_mux
        );
    
    set_op: Set_Operand PORT MAP(
        Imm_Data => Imm_sig,
        rs1_data => rs1_in,
        rs2_data => rs2_in,
        Opcode => Op,
        Pc => Pc_sig,
        Operand1 => Operand1,
        Operand2 => Operand2,
        store_data =>st_data
        );
    
end Behavioral;