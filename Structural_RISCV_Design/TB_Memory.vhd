----------------------------------------------------------------
--Project of Group 2
--Members:
--Kaan Yasar         kaan.yasar@tum.de
--Melis Cetinkaya    melis.cetinkaya@tum.de

--This File is written by Kaan Yasar

----------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_Mem is
end TB_Mem;

architecture Behavioral of TB_Mem is

Component Memory_whb32x65535
    Port (
    Dmem_en, Pmem_en, clk, res_mem : in std_logic;
    rd_wr : in std_logic;
    whb : in std_logic_vector(1 downto 0);
    addr_dmem, addr_pc : in std_logic_vector(17 downto 0);
    data_in : in std_logic_vector(31 downto 0);
    data_out : out std_logic_vector(31 downto 0) 
    );
end Component;

component ClockGen is
            generic( init_value : std_logic := '1';
                    init_delay : time := 1 ns;
                    T_high, T_low : time := 1 ns;
                    T_active : time := 100 ns );
            Port( clk : buffer std_logic:=init_value );
end component;

    Signal clk, res, Dmem, Pmem, mem_r_w : std_logic;
    Signal mem_ad_typ : std_logic_vector(1 downto 0);
    Signal mem_out_data, mem_in_data : std_logic_vector(31 downto 0);
    Signal mem_addr, PC_out: std_logic_vector(17 downto 0);

begin

 clock: ClockGen PORT MAP(clk => clk);
 
 Memo: Memory_whb32x65535 PORT MAP (
    Dmem_en => Dmem, Pmem_en => Pmem, clk => clk, res_mem => res,
    rd_wr => mem_r_w,
    whb => mem_ad_typ,
    addr_dmem => mem_addr, addr_pc => PC_out,
    data_in => mem_in_data,
    data_out => mem_out_data
 );
 
 process
 begin
 res <= '1';
 wait for 4 ns;
 res <= '0';
 PC_out <= "000000000000000000";
 wait for 5 ns;
 Pmem <= '1'; --stw x5, x10, #14
 wait for 2 ns;
 Pmem <= '0';
 mem_r_w <= '1';  --rising edge clock
 mem_addr <= "000000000000010100";
 mem_ad_typ <= "10";
 mem_in_data <= X"aaaaaaaa";
 wait for 2 ns;
 Dmem <= '1';
 wait for 1 ns;
 mem_r_w <= '0';
 wait for 1 ns;
 Dmem <= '0';
 Pmem <= '1'; --sth x5, x10, #18
 wait for 2 ns;
 Pmem <= '0';
 mem_r_w <= '1';  --rising edge clock
 mem_addr <= "000000000000011000";
 mem_ad_typ <= "01";
 mem_in_data <= X"aaaaaaaa";
 wait for 2 ns;
 Dmem <= '1';
 wait for 1 ns;
 mem_r_w <= '0';
 wait for 1 ns;
 Dmem <= '0';
 Pmem <= '1'; --stb x5, x10, #1c
 wait for 2 ns;
 Pmem <= '0';
 mem_r_w <= '1';  --rising edge clock
 mem_addr <= "000000000000011100";
 mem_ad_typ <= "00";
 mem_in_data <= X"aaaaaaaa";
 wait for 2 ns;
 Dmem <= '1';
 wait for 1 ns;
 mem_r_w <= '0';
 wait for 1 ns;
 Dmem <= '0';
 Pmem <= '1';
 
 wait for 2 ns;
 Pmem <= '0';
 mem_addr <= "000000000000011000";
 wait for 2 ns;
 Dmem <= '1';
 wait for 2 ns;
 Dmem <= '0';
 wait for 2 ns;
 
 end process;


end Behavioral;