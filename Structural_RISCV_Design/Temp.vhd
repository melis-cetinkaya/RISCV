----------------------------------------------------------------
--Project of Group 2
--Members:
--Kaan Yasar         kaan.yasar@tum.de
--Melis Cetinkaya    melis.cetinkaya@tum.de

--This File is written by Melis Cetinkaya

----------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Tmp is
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
end Tmp;

architecture Behavioral of Tmp is

begin

process(clk, TMP_en)
begin
    if TMP_en = '1' then
    addr <= res_alu(17 downto 0);
    if Opcode5 = '0' then --Load
        rd_wr <= '0';
    else --Store
        mem_data <= st_data;
        whb <= func3(1 downto 0);
        rd_wr <= '1';
    end if;
    elsif TMP_en = '0' and clk'event and clk = '0' then
        rd_wr <= '0';
    end if;
end process;

end Behavioral;