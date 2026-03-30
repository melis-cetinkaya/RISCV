----------------------------------------------------------------
--Project of Group 2
--Members:
--Kaan Yasar         kaan.yasar@tum.de
--Melis Cetinkaya    melis.cetinkaya@tum.de

--This File is written by Kaan Yasar

----------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_CPU is
end TB_CPU;

architecture Behavioral of TB_CPU is

Component Data_Path 
  Port (
  Mem_data_out : in std_logic_vector(31 downto 0);
  mem_data_in : out std_logic_vector(31 downto 0);
  clk, res : in std_logic;
  DMEM_en, PMEM_en :out std_logic;
  mem_addr, PC_out : out std_logic_vector(17 downto 0);
  mem_rd_wr : out std_logic;
  mem_whb : out std_logic_vector(1 downto 0)
  );
end component;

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
    
    uut: Data_Path PORT MAP(Mem_data_out => mem_out_data,
                          mem_data_in => mem_in_data,
                          clk => clk, res => res, 
                          DMEM_en => Dmem, PMEM_en => Pmem, 
                          mem_addr => mem_addr, PC_out => PC_out, 
                          mem_rd_wr => mem_r_w,
                          mem_whb => mem_ad_typ);
                          
   Process(mem_addr, Dmem, Pmem, PC_out)
   begin
   if Pmem = '1' then
   case PC_out(17 downto 2) is
--   when X"0000" => --nop
--        mem_out_data <= X"00000000";
---------------------------------------------------------------------------------
   -- LOAD AND STORE WORKS
--   when X"0001" => -- lw x10, x5, 0 
--        mem_out_data <= X"0002a503";
--   when X"0002" => -- lh x11, x5, 0
--        mem_out_data <= X"00029583";
--   when X"0003" => -- lb x12, x5, 0  
--        mem_out_data <= X"00028603";
--   when X"0004" => -- lhu x13, x5, 0 
--        mem_out_data <= X"0002d683";
--   when X"0005" => -- lbu x14, x5, 0
--        mem_out_data <= X"0002c703";
--   when X"0006" => --stw x5, x10, #14
--        mem_out_data <= X"00a2aa23";
--   when X"0007" => --sth x5, x10, #18
--        mem_out_data <= X"00a29c23";
--   when X"0008" => --stb x5, x10, #1c
--        mem_out_data <= X"00a28e23";
---------------------------------------------------------------------------------
    --ALU WORKS
--   when X"0001" => -- lbu x14, x5, 0
--        mem_out_data <= X"0002c703";
--   when X"0002" => -- lhu x13, x5, 0 
--        mem_out_data <= X"0002d683";
--   when X"0003" => -- addi x10, x5, 15
--        mem_out_data <= X"00F28513";
--   when X"0004" => -- addi x13, x5, -15
--        mem_out_data <= X"FF128693";
--   when X"0005" => -- xori x7, x14, 1
--        mem_out_data <= X"00174393";
--   when X"0006" => -- xor x8, x7, x10
--        mem_out_data <= X"00A3C433";
--   when X"0007" => -- slli x6, x8, 3
--        mem_out_data <= X"00341313";
--   when X"0008" => -- srai x4, x8, 3
--        mem_out_data <= X"40345213";
--------------------------------------------------------------------------------- 
    -- COMPARE FOR SET WORKS
--   when X"0001" => -- lbu x14, x5, 0
--        mem_out_data <= X"0002c703"; 
--   when X"0002" => -- lhu x13, x5, 0 
--        mem_out_data <= X"0002d683";
--   when X"0003" => -- slt x10, x13, x14
--        mem_out_data <= X"00e6a533";
--------------------------------------------------------------------------------- 
 -- SAMPLE ASSEMBLY PROGRAM FROM LAB 2 (FUNCTINONAL RISCV) AND DUMP FILE OF THE 
 -- PROGRAM IS TESTED
 
    --ADDI x5, x0, 15
    --ADDI x6, x0, 20
    --ADDI x7, x0, -3
    
    --BEQ x5, x5, UNEQ
    
    --SMOLU:
    --BLTU x7, x6, HATA
    --BLTU x6, x7, BITIS
    
    --GREU:
    --BGEU x6, x7, HATA
    --BGEU x7, x5, SMOLU
    
    --SMOL:
    --BLT x6, x5, HATA
    --BLT x7, x5, GREU
    
    --GRE:
    --BGE x5, x6, HATA
    --BGE x6, x5, SMOL
    
    --UNEQ:
    --BNE x6, x6, HATA
    --BNE x6, x7, GRE
    
    --BITIS:
    --STOP    
    --HATA:
    
--   when X"0000" => 
--        mem_out_data <= X"00F00293";
--   when X"0001" => 
--        mem_out_data <= X"01400313";
--   when X"0002" =>  
--        mem_out_data <= X"FFD00393";
--   when X"0003" => 
--        mem_out_data <= X"02528A63";
--   when X"0004" =>
--        mem_out_data <= X"00000000"; 
--   when X"0005" =>
--        mem_out_data <= X"0463E063";
--   when X"0006" =>
--        mem_out_data <= X"02736A63";
--   when X"0007" =>
--        mem_out_data <= X"00000000";
--   when X"0008" =>
--        mem_out_data <= X"02737A63";
--   when X"0009" =>
--        mem_out_data <= X"FE53F6E3";
--   when X"000A" =>
--        mem_out_data <= X"00000000";
--   when X"000B" =>
--        mem_out_data <= X"02534463";     
--   when X"000C" =>
--        mem_out_data <= X"FE53C6E3";
--   when X"000D" =>
--        mem_out_data <= X"00000000";
--   when X"000E" =>
--        mem_out_data <= X"0062DE63";
--   when X"000F" =>
--        mem_out_data <= X"FE5356E3";
--   when X"0010" =>
--        mem_out_data <= X"00000000";                    
--   when X"0011" =>  
--        mem_out_data <= X"00631863";
--   when X"0012" =>  
--        mem_out_data <= X"FE7316E3";
--   when X"0013" =>
--        mem_out_data <= X"00000000";
--   when X"0014" =>
--        mem_out_data <= X"00000001"; 
--------------------------------------------------------------------------------- 
    -- UPPER COMMANDS WORK
--   when X"0000" => --nop
--        mem_out_data <= X"00000000"; 
--   when X"0001" => --lui x10, 10
--        mem_out_data <= X"0000a537";  
--   when X"0002" => --auipc x31, 10
--        mem_out_data <= X"0000af17"; 
--------------------------------------------------------------------------------- 
    -- JUMP COMMANDS WORK
    
 -- SAMPLE ASSEMBLY PROGRAM FROM LAB 2 (FUNCTINONAL RISCV) AND DUMP FILE OF THE 
 -- PROGRAM IS TESTED
 
--    START:
--    ADDI x5, x0, 15
--    ADDI x6, x0, 20
--    ADDI x7, x0, -3
--    JALR x8, x0, HOPLA
    
--    BITIS:
--    STOP
    
--    HOPLA:
--    JAL x9, BITIS

--   when X"0000" => --nop
--        mem_out_data <= X"00000000";
--   when X"0001" => --addi x5, x0, 15
--        mem_out_data <= X"00F00293";
--   when X"0002" => --addi x6, x0, 20
--        mem_out_data <= X"01400313";
--   when X"0003" => --addi x7, x0, -13
--        mem_out_data <= X"FFD00393";
--   when X"0004" => --jalr x8, x0, 12
--        mem_out_data <= X"01C00467"; 
--   when X"0005" =>--nop
--        mem_out_data <= X"00000000";
--   when X"0006" =>--stop
--        mem_out_data <= X"00000001";
--   when X"0007" =>--nop
--        mem_out_data <= X"00000000";
--   when X"0008" =>--jal x9, -12
--        mem_out_data <= X"FF5FF4EF";
--   when X"0009" =>
--        mem_out_data <= X"FE53F6E3";
--   when X"000A" =>
--        mem_out_data <= X"00000000";  
   when others => 
        mem_out_data <= X"00000000";
   end case;
   elsif Dmem = '1' then
        if mem_r_w = '0' then
            mem_out_data <= X"aaaaaaaa";
        end if;
   end if;
   end Process;
   
   process
   begin
   res <= '1';
   wait for 5 ns;
   res <= '0';
   wait for 200 ns;
   end process;


end Behavioral;