library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Kaan Yasar(kaan.yasar@tum.de) & Melis Cetinkaya(melis.cetinkaya@tum.de)

package bit_vector_int_pack is --Declaration of int and bv conversion package
    function int2bit_vector
        (int : integer range 4095 downto 0;
        size : integer range 1 to 31) return bit_vector;
        
    function bit_vector2int
        (bv : bit_vector) return integer;
        
end bit_vector_int_pack;

package body bit_vector_int_pack is  --Package body: definition of the functions of the package
    function int2bit_vector
        ( int : integer range 4095 downto 0;
        size: integer range 1 to 31 ) return bit_vector is
    variable tmp : integer range 4095 downto 0 := int;
    variable result : bit_vector(
    size - 1 downto 0 );
    begin
    for i in 0 to size-1 loop
        if tmp mod 2 = 1 then result(i) := '1';
        else result(i) := '0';
        end if;
        tmp := tmp / 2;
    end loop;
    assert tmp = 0;
    return result;
    end int2bit_vector;
    
    function bit_vector2int
        (bv : bit_vector) return integer is
        variable result : integer := 0;
    begin
        assert bv'left >= 0 AND bv'left < 31;
        assert bv'right = 0;
        for i in bv'left downto 0 loop
            result := result * 2 + bit'pos(bv(i));
        end loop;
        return result;
    end bit_vector2int;
end bit_vector_int_pack;
 
     
entity RAM4096x12A is  --Integer indexed Memory cell. addr is will later be turned into an int
    Port ( 
        w_en    : in bit;
        addr    : in bit_vector( 11 downto 0);
        data_in : in bit_vector( 11 downto 0);
        data_from_mem1: out bit_vector( 11 downto 0));
end RAM4096x12A;

architecture Behavioral of RAM4096x12A is
begin
    process(w_en, addr, data_in)
    use WORK.bit_vector_int_pack.all;  --Using the self written package
        type mem_type is array
            (integer range 0 to 4095) of
                bit_vector (11 downto 0);
        variable addr_int : integer range 4095 downto 0 := 0;
        variable Mem: mem_type;
    begin
        addr_int := bit_vector2int(addr);  --The adresse is handled as an integer
        if w_en = '1' then
            Mem(addr_int):= data_in;
        end if;
        data_from_mem1 <= Mem(addr_int);
     end process;
end Behavioral;

entity RAM4096x12B is  --Bv indexed Memory cell
    Port ( 
        w_en    : in bit;
        addr    : in bit_vector( 11 downto 0);
        data_in : in bit_vector( 11 downto 0);
        data_from_mem2 : out bit_vector( 11 downto 0));
end RAM4096x12B;

architecture Behavioral of RAM4096x12B is
begin
    process(w_en, addr, data_in)
        type mem_type is array
            (bit,bit,bit,bit,bit,bit,
             bit,bit,bit,bit,bit,bit) of
                bit_vector(11 downto 0);
        variable Mem: mem_type;
    begin
        if w_en = '1' then
            Mem(addr(11),addr(10),addr(9),addr(8),
                addr(7),addr(6),addr(5),addr(4),
                addr(3),addr(2),addr(1),addr(0)):= data_in;
        end if;
        data_from_mem2 <= Mem(addr(11),addr(10),addr(9),addr(8),
                addr(7),addr(6),addr(5),addr(4),
                addr(3),addr(2),addr(1),addr(0));
     end process;
end Behavioral;

entity RAM4096x12_Test is  
end RAM4096x12_Test;

architecture TB of RAM4096x12_Test is  --Test Bench architecture

    component RAM4096x12A is 
    port( 
        w_en    : in bit;
        addr    : in bit_vector( 11 downto 0);
        data_in : in bit_vector( 11 downto 0);
        data_from_mem1: out bit_vector( 11 downto 0));
    end component;
    
    component RAM4096x12B is 
    port( 
        w_en    : in bit;
        addr    : in bit_vector( 11 downto 0);
        data_in : in bit_vector( 11 downto 0);
        data_from_mem2: out bit_vector( 11 downto 0));
    end component;
    
    signal w_en, is_same : bit;  --is_same makes sure the output of the two memories are the same
    signal addr, data_in, data_from_mem1, data_from_mem2 : bit_vector( 11 downto 0);
begin
UUT1: RAM4096x12A  
    port map(w_en, addr, data_in, data_from_mem1);
UUT2: RAM4096x12B  
     port map(w_en, addr, data_in, data_from_mem2);
    process
    use WORK.bit_vector_int_pack.all;
        procedure memory_write(  --Defining a procedure to write any num to any memory cell
        constant addr_i : integer range 4095 downto 0;
        constant data_num : integer range 4095 downto 0;
        signal data_to_mem : out bit_vector (11 downto 0);
        signal addr : out bit_vector (11 downto 0);
        signal w_en : out bit
        ) is
        begin
            addr <= int2bit_vector(addr_i, 12);
            data_to_mem <= int2bit_vector(data_num, 12);
            w_en <= '1'; wait for 1ns ; w_en <= '0'; wait for 1ns;
        end memory_write;
    begin
        for add_in in 0 to 4095 loop  
            memory_write(add_in, add_in, data_in, addr, w_en);
            wait for 1ns; -- Extra wait time for stabilization
            if data_from_mem1 = data_from_mem2 then is_same <= '1';
            else is_same <= '0';
            end if;
        end loop;
        wait;
    end process;
end TB;

configuration RAM4096x12TESTCONF of RAM4096x12_Test --top level entity 
is
for TB
    for
        UUT1 : RAM4096x12A
            use 
                entity WORK.RAM4096x12A
                    (Behavioral);
     end for;
     for 
        UUT2: RAM4096x12B
            use 
                entity WORK.RAM4096x12B
                    (Behavioral);
     end for;
end for;
end RAM4096x12TESTCONF;