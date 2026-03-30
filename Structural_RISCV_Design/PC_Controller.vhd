----------------------------------------------------------------
--Project of Group 2
--Members:
--Kaan Yasar         kaan.yasar@tum.de
--Melis Cetinkaya    melis.cetinkaya@tum.de

--This File is written by Melis Cetinkaya

----------------------------------------------------------------

-- 18 Bit adder for PC
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity PC_Adder is
    Port ( a, b : in std_logic_vector (17 downto 0);
            y   : out std_logic_vector (17 downto 0));
end PC_Adder;

architecture Behavioral of PC_Adder is

begin
    process(a, b)
        constant c_in : std_logic := '0' ;
        variable a_and_b, a_xor_b, abc, c:
                  std_logic_vector(17 downto 0 );
        begin -- iterative description
        for i in 0 to 17 loop
            a_and_b(i) := a(i) AND  b(i);
            a_xor_b(i) := a(i) XOR  b(i);
            if i = 0 then --first stage with c_in
                abc(i) := c_in AND a_xor_b(i);
                y(i)<= c_in XOR a_xor_b(i);
            else --next stage with c(i)
                abc(i):= c(i-1) AND a_xor_b(i);
                y(i)<= c(i-1) XOR a_xor_b(i);
            end if;
            c(i) := a_and_b(i) OR abc(i);
        end loop;
    end process;
end Behavioral;
--------------------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity PcCtrl is
        Port (  imm : in std_logic_vector (31 downto 0);
                PC_en, Pmem_en : in std_logic;
                condition_branch: in std_logic;
                Opcode : in std_logic_vector (6 downto 0); 
                Jalr_addr : in std_logic_vector (31 downto 0); 
                PC_addr_in : in std_logic_vector (17 downto 0);
                PC_addr_out : out std_logic_vector (17 downto 0);
                clk, rst : in std_logic;
                Instr_fet: out std_logic);
                             
end PcCtrl;

architecture Behavioral of PcCtrl is

Component PC_adder
Port ( a, b : in std_logic_vector (17 downto 0);
            y   : out std_logic_vector (17 downto 0));
end component;

Signal op1, res_sum : std_logic_vector (17 downto 0);    

begin

adder: PC_adder PORT MAP ( a => op1, b => PC_addr_in, y => res_sum);

p1: process (PC_en, clk, opcode, res_sum, Pmem_en)
begin
    if rst = '1' then
        PC_addr_out <= (others => '0');
        Instr_fet <= '0';
    else
        if condition_branch = '1' or Opcode = "1101111" then
        op1 <= imm (17 downto 0);
        else
        op1 <= "000000000000000100" ;   -- PC = PC + 4
        end if;
        if clk = '1' and PC_en = '1' and PC_en'event then
            if Opcode  = "1100011" and condition_branch = '1' then --Branch
                  PC_addr_out <= res_sum;
            elsif Opcode = "1101111" then --Jal
                  PC_addr_out <= res_sum;
            elsif Opcode = "1100111" then --Jalr
                  PC_addr_out <= Jalr_addr(17 downto 0) ;
            elsif PC_addr_in(17 downto 2) = X"ffff" then
                  PC_addr_out <= "000000000000000000";
            else
                 PC_addr_out <= res_sum;
            end if;
        end if;
        
        if Pmem_en = '1' and clk'event and clk = '0' then
            Instr_fet <= '1';
        end if;
        if clk'event AND clk = '1' then
            Instr_fet <= '0';
        end if;
     end if;
end process p1;


end Behavioral;