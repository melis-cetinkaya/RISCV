----------------------------------------------------------------
--Project of Group 2
--Members:
--Kaan Yasar         kaan.yasar@tum.de
--Melis Cetinkaya    melis.cetinkaya@tum.de

--This File is written by Kaan Yasar

----------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity Memory_whb32x65535 is
    Port (
    Dmem_en, Pmem_en, clk, res_mem : in std_logic;
    rd_wr : in std_logic;
    whb : in std_logic_vector(1 downto 0);
    addr_dmem, addr_pc : in std_logic_vector(17 downto 0);
    data_in : in std_logic_vector(31 downto 0);
    data_out : out std_logic_vector(31 downto 0) 
    );
end Memory_whb32x65535;

architecture Behavioral of Memory_whb32x65535 is

begin

process(rd_wr, addr_dmem, data_in, Dmem_en, Pmem_en, res_mem, clk)
        type mem_type is array
            (integer range 0 to 262140) of
                std_logic_vector(7 downto 0);
        variable Mem: mem_type;
    begin
    if res_mem = '0' then
    if Dmem_en = '1' and Pmem_en = '0' then
        if rd_wr = '1' then
            if whb = "00" then --Byte address
            Mem(to_integer(unsigned(addr_dmem))):= data_in(7 downto 0);
            elsif whb = "01" then -- Half Adress
            Mem((to_integer(unsigned(addr_dmem))/2)*2):= data_in(7 downto 0);
            Mem(((to_integer(unsigned(addr_dmem))/2)*2) + 1):= data_in(15 downto 8);
            else --Word adress
            Mem((to_integer(unsigned(addr_dmem))/4)*4):= data_in(7 downto 0);
            Mem(((to_integer(unsigned(addr_dmem))/4)*4) + 1):= data_in(15 downto 8);
            Mem(((to_integer(unsigned(addr_dmem))/4)*4) + 2):= data_in(23 downto 16);
            Mem(((to_integer(unsigned(addr_dmem))/4)*4) + 3):= data_in(31 downto 24);
            end if;
        end if;

        data_out(7 downto 0) <= Mem((to_integer(unsigned(addr_dmem))/4)*4);
        data_out(15 downto 8) <= Mem(((to_integer(unsigned(addr_dmem))/4)*4) + 1);
        data_out(23 downto 16) <= Mem(((to_integer(unsigned(addr_dmem))/4)*4) + 2);
        data_out(31 downto 24) <= Mem(((to_integer(unsigned(addr_dmem))/4)*4) + 3);
                
        elsif Dmem_en = '0' and Pmem_en = '1' then
        if rd_wr = '1' then
            if whb = "00" then --Byte address
            Mem(to_integer(unsigned(addr_pc))):= data_in(7 downto 0);
            elsif whb = "01" then -- Half Adress
            Mem((to_integer(unsigned(addr_pc))/2)*2):= data_in(7 downto 0);
            Mem(((to_integer(unsigned(addr_pc))/2)*2) + 1):= data_in(15 downto 8);
            else --Word adress
            Mem((to_integer(unsigned(addr_pc))/4)*4):= data_in(7 downto 0);
            Mem(((to_integer(unsigned(addr_pc))/4)*4) + 1):= data_in(15 downto 8);
            Mem(((to_integer(unsigned(addr_pc))/4)*4) + 2):= data_in(23 downto 16);
            Mem(((to_integer(unsigned(addr_pc))/4)*4) + 3):= data_in(31 downto 24);
            end if;
        end if;

        data_out(7 downto 0) <= Mem((to_integer(unsigned(addr_pc))/4)*4);
        data_out(15 downto 8) <= Mem(((to_integer(unsigned(addr_pc))/4)*4) + 1);
        data_out(23 downto 16) <= Mem(((to_integer(unsigned(addr_pc))/4)*4) + 2);
        data_out(31 downto 24) <= Mem(((to_integer(unsigned(addr_pc))/4)*4) + 3);
        
        end if;
    else
    Mem := (others => X"00");
    data_out <= X"00000000";
    end if;
     end process;
end Behavioral;