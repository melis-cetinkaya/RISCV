----------------------------------------------------------------
--Project of Group 2
--Members:
--Kaan Yasar         kaan.yasar@tum.de
--Melis Cetinkaya    melis.cetinkaya@tum.de

--This File is written by Melis Cetinkaya

----------------------------------------------------------------

-- Register Declaration
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg is 
    Port( d_in     : in std_logic_vector (31 downto 0);
            rst    : in std_logic; 
            enable : in std_logic;
            clk    : in std_logic; 
            d_out  : out std_logic_vector (31 downto 0));
end entity;

architecture RTL of reg is
begin
        process(rst, clk)
        begin
            if rst = '1' then -- Reset action
                d_out <= X"00000000" ;
            elsif clk = '0' AND clk'event then
                if enable = '1' then
                    d_out <= d_in ;
                end if;
            end if;
        end process;
end RTL;
-----------------------------------------------------------------
-- Register File
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg_file is
        Port( rd_in : in std_logic_vector (31 downto 0);
            rst       : in std_logic; 
            enable    : in std_logic;
            clk       : in std_logic; 
            rs1_out, rs2_out     : out std_logic_vector (31 downto 0);
           addr_rs1, addr_rs2, addr_rd :  in std_logic_vector(4 downto 0));
end entity;

architecture RTL of reg_file is

    --Component Declaration
    component reg
         Port( d_in     : in std_logic_vector (31 downto 0);
                rst    : in std_logic; 
                enable : in std_logic;
                clk    : in std_logic; 
                d_out  : out std_logic_vector (31 downto 0));
    end component;
    
    -- Internal Signals
--    Signal enab1, enab2, enab3, enab4, enab5, enab6, enab7, enab8, enab9 : std_logic;
--    Signal enab10, enab11, enab12, enab13, enab14, enab15, enab16, enab17, enab18, enab19 : std_logic;
--    Signal enab20, enab21, enab22, enab23, enab24, enab25, enab26, enab27, enab28, enab29 : std_logic;
--    Signal enab30, enab31 : std_logic;
    Signal enab : std_logic_vector(31 downto 0);
    
    Signal d_out1, d_out2, d_out3, d_out4, d_out5, d_out6, d_out7, d_out8, d_out9 : std_logic_vector (31 downto 0);
    Signal d_out10, d_out11, d_out12, d_out13, d_out14, d_out15, d_out16, d_out17, d_out18, d_out19 : std_logic_vector (31 downto 0);
    Signal d_out20, d_out21, d_out22, d_out23, d_out24, d_out25, d_out26, d_out27, d_out28, d_out29 : std_logic_vector (31 downto 0);
    Signal d_out30, d_out31 : std_logic_vector (31 downto 0);
    
    Signal d_in : std_logic_vector (31 downto 0);

begin

    d_in <= rd_in;

    -- Structural Configuration
    reg1: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(1), clk => clk, d_out => d_out1);
    reg2: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(2), clk => clk, d_out => d_out2);
    reg3: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(3), clk => clk, d_out => d_out3);
    reg4: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(4), clk => clk, d_out => d_out4);
    reg5: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(5), clk => clk, d_out => d_out5);
    reg6: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(6), clk => clk, d_out => d_out6);
    reg7: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(7), clk => clk, d_out => d_out7);
    reg8: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(8), clk => clk, d_out => d_out8);
    reg9: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(9), clk => clk, d_out => d_out9);
    reg10: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(10), clk => clk, d_out => d_out10);
    reg11: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(11), clk => clk, d_out => d_out11);
    reg12: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(12), clk => clk, d_out => d_out12);
    reg13: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(13), clk => clk, d_out => d_out13);
    reg14: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(14), clk => clk, d_out => d_out14);
    reg15: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(15), clk => clk, d_out => d_out15);
    reg16: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(16), clk => clk, d_out => d_out16);
    reg17: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(17), clk => clk, d_out => d_out17);
    reg18: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(18), clk => clk, d_out => d_out18);
    reg19: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(19), clk => clk, d_out => d_out19);
    reg20: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(20), clk => clk, d_out => d_out20);
    reg21: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(21), clk => clk, d_out => d_out21);
    reg22: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(22), clk => clk, d_out => d_out22);
    reg23: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(23), clk => clk, d_out => d_out23);
    reg24: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(24), clk => clk, d_out => d_out24);
    reg25: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(25), clk => clk, d_out => d_out25);
    reg26: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(26), clk => clk, d_out => d_out26);
    reg27: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(27), clk => clk, d_out => d_out27);
    reg28: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(28), clk => clk, d_out => d_out28);
    reg29: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(29), clk => clk, d_out => d_out29);
    reg30: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(30), clk => clk, d_out => d_out30);
    reg31: reg PORT MAP (d_in => d_in, rst => rst, enable => enab(31), clk => clk, d_out => d_out31);
    
    process(addr_rd, enable, rst) --write rd
    begin
    if addr_rd = "00001" then
        enab <= (1 => enable,
                 others => '0');
    elsif addr_rd = "00010" then 
        enab <= (2 => enable,
                 others => '0');
    elsif addr_rd = "00011" then 
        enab <= (3 => enable,
                 others => '0');
    elsif addr_rd = "00100" then 
        enab <= (4 => enable,
                 others => '0');
    elsif addr_rd = "00101" then 
        enab <= (5 => enable,
                 others => '0');
    elsif addr_rd = "00110" then 
       enab <= (6 => enable,
                 others => '0');
    elsif addr_rd = "00111" then 
        enab <= (7 => enable,
                 others => '0');
    elsif addr_rd = "01000" then 
        enab <= (8 => enable,
                 others => '0');
    elsif addr_rd = "01001" then 
        enab <= (9 => enable,
                 others => '0');
    elsif addr_rd = "01010" then 
        enab <= (10 => enable,
                 others => '0');
    elsif addr_rd = "01011" then 
        enab <= (11 => enable,
                 others => '0');
    elsif addr_rd = "01100" then 
        enab <= (12 => enable,
                 others => '0');
    elsif addr_rd = "01101" then 
        enab <= (13 => enable,
                 others => '0');
    elsif addr_rd = "01110" then 
        enab <= (14 => enable,
                 others => '0');
    elsif addr_rd = "01111" then 
        enab <= (15 => enable,
                 others => '0');
    elsif addr_rd = "10000" then 
        enab <= (16 => enable,
                 others => '0');
    elsif addr_rd = "10001" then 
        enab <= (17 => enable,
                 others => '0');
    elsif addr_rd = "10010" then 
        enab <= (18 => enable,
                 others => '0');
    elsif addr_rd = "10011" then 
        enab <= (19 => enable,
                 others => '0');
    elsif addr_rd = "10100" then 
        enab <= (20 => enable,
                 others => '0');
    elsif addr_rd = "10101" then 
        enab <= (21 => enable,
                 others => '0');
    elsif addr_rd = "10110" then 
        enab <= (22 => enable,
                 others => '0');
    elsif addr_rd = "10111" then 
        enab <= (23 => enable,
                 others => '0');
    elsif addr_rd = "11000" then 
        enab <= (24 => enable,
                 others => '0');
    elsif addr_rd = "11001" then 
        enab <= (25 => enable,
                 others => '0');
    elsif addr_rd = "11010" then 
        enab <= (26 => enable,
                 others => '0');
    elsif addr_rd = "11011" then 
        enab <= (27 => enable,
                 others => '0');
    elsif addr_rd = "11100" then 
        enab <= (28 => enable,
                 others => '0');
    elsif addr_rd = "11101" then 
        enab <= (29 => enable,
                 others => '0');
    elsif addr_rd = "11110" then 
        enab <= (30 => enable,
                 others => '0');
    elsif addr_rd = "11111" then 
        enab <= (31 => enable,
                 others => '0');
    end if;
    end process;
    
    process(addr_rs1, rst) --read rs1
    begin
    if addr_rs1 = "00000" then
        rs1_out <= X"00000000";
    elsif addr_rs1 = "00001" then
        rs1_out <= d_out1;
    elsif addr_rs1 = "00010" then 
        rs1_out <= d_out2;
    elsif addr_rs1 = "00011" then 
        rs1_out <= d_out3;
    elsif addr_rs1 = "00100" then 
        rs1_out <= d_out4;
    elsif addr_rs1 = "00101" then 
        rs1_out <= d_out5;
    elsif addr_rs1 = "00110" then 
        rs1_out <= d_out6;
    elsif addr_rs1 = "00111" then 
        rs1_out <= d_out7;
    elsif addr_rs1 = "01000" then 
        rs1_out <= d_out8;
    elsif addr_rs1 = "01001" then 
        rs1_out <= d_out9;
    elsif addr_rs1 = "01010" then 
        rs1_out <= d_out10;
    elsif addr_rs1 = "01011" then 
        rs1_out <= d_out11;
    elsif addr_rs1 = "01100" then 
        rs1_out <= d_out12;
    elsif addr_rs1 = "01101" then 
        rs1_out <= d_out13;
    elsif addr_rs1 = "01110" then 
        rs1_out <= d_out14;
    elsif addr_rs1 = "01111" then 
        rs1_out <= d_out15;
    elsif addr_rs1 = "10000" then 
        rs1_out <= d_out16;
    elsif addr_rs1 = "10001" then 
        rs1_out <= d_out17;
    elsif addr_rs1 = "10010" then 
        rs1_out <= d_out18;
    elsif addr_rs1 = "10011" then 
        rs1_out <= d_out19;
    elsif addr_rs1 = "10100" then 
        rs1_out <= d_out20;
    elsif addr_rs1 = "10101" then 
        rs1_out <= d_out21;
    elsif addr_rs1 = "10110" then 
        rs1_out <= d_out22;
    elsif addr_rs1 = "10111" then 
        rs1_out <= d_out23;
    elsif addr_rs1 = "11000" then 
        rs1_out <= d_out24;
    elsif addr_rs1 = "11001" then 
        rs1_out <= d_out25;
    elsif addr_rs1 = "11010" then 
        rs1_out <= d_out26;
    elsif addr_rs1 = "11011" then 
        rs1_out <= d_out27;
    elsif addr_rs1 = "11100" then 
        rs1_out <= d_out28;
    elsif addr_rs1 = "11101" then 
        rs1_out <= d_out29;
    elsif addr_rs1 = "11110" then 
        rs1_out <= d_out30;
    elsif addr_rs1 = "11111" then 
        rs1_out <= d_out31;
    end if;  
    end process;
    
    process(addr_rs2, rst) --read rs2
    begin
    if addr_rs2 = "00000" then
        rs2_out <= X"00000000";
    elsif addr_rs2 = "00001" then
        rs2_out <= d_out1;
    elsif addr_rs2 = "00010" then 
        rs2_out <= d_out2;
    elsif addr_rs2 = "00011" then 
        rs2_out <= d_out3;
    elsif addr_rs2 = "00100" then 
        rs2_out <= d_out4;
    elsif addr_rs2 = "00101" then 
        rs2_out <= d_out5;
    elsif addr_rs2 = "00110" then 
        rs2_out <= d_out6;
    elsif addr_rs2 = "00111" then 
        rs2_out <= d_out7;
    elsif addr_rs2 = "01000" then 
        rs2_out <= d_out8;
    elsif addr_rs2 = "01001" then 
        rs2_out <= d_out9;
    elsif addr_rs2 = "01010" then 
        rs2_out <= d_out10;
    elsif addr_rs2 = "01011" then 
        rs2_out <= d_out11;
    elsif addr_rs2 = "01100" then 
        rs2_out <= d_out12;
    elsif addr_rs2 = "01101" then 
        rs2_out <= d_out13;
    elsif addr_rs2 = "01110" then 
        rs2_out <= d_out14;
    elsif addr_rs2 = "01111" then 
        rs2_out <= d_out15;
    elsif addr_rs2 = "10000" then 
        rs2_out <= d_out16;
    elsif addr_rs2 = "10001" then 
        rs2_out <= d_out17;
    elsif addr_rs2 = "10010" then 
        rs2_out <= d_out18;
    elsif addr_rs2 = "10011" then 
        rs2_out <= d_out19;
    elsif addr_rs2 = "10100" then 
        rs2_out <= d_out20;
    elsif addr_rs2 = "10101" then 
        rs2_out <= d_out21;
    elsif addr_rs2 = "10110" then 
        rs2_out <= d_out22;
    elsif addr_rs2 = "10111" then 
        rs2_out <= d_out23;
    elsif addr_rs2 = "11000" then 
        rs2_out <= d_out24;
    elsif addr_rs2 = "11001" then 
        rs2_out <= d_out25;
    elsif addr_rs2 = "11010" then 
        rs2_out <= d_out26;
    elsif addr_rs2 = "11011" then 
        rs2_out <= d_out27;
    elsif addr_rs2 = "11100" then 
        rs2_out <= d_out28;
    elsif addr_rs2 = "11101" then 
        rs2_out <= d_out29;
    elsif addr_rs2 = "11110" then 
        rs2_out <= d_out30;
    elsif addr_rs2 = "11111" then 
        rs2_out <= d_out31;
    end if;  
    end process;
    
end RTL;