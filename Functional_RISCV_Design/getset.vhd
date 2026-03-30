--This Project is made by Kaan Yasar and Melis Cetinkaya

use WORK.size_and_subtyp.all;
use WORK.auxiliary.all;

--Package getset is written by Kaan Yasar

package getset is
    -- Return whole data word from Memory
    function get (
        constant Memory : in mem_type;
        constant addr : in addr_type )
        return data_type;
    
    -- Return half word from memory
    function get_half (
        constant Memory : in mem_type;
        constant addr : in byt_addr_type )
        return hlf_word_type;
    
    -- Return Byte from Memory
    function get_byte (
        constant Memory : in mem_type;
        constant addr : in byt_addr_type )
        return byte_type;
        
   -- Write whole data word to Memory
    procedure set (
        variable Memory : inout mem_type;
        constant addr : in addr_type;
        constant data : in data_type );
        
   -- Write half data word to Memory
    procedure set_half (
        variable Memory : inout mem_type;
        constant addr : in byt_addr_type;
        constant half : in hlf_word_type );
    
    -- Write a byte to Memory    
    procedure set_byte (
        variable Memory : inout mem_type;
        constant addr : in byt_addr_type;
        constant byte : in byte_type );
        
end getset;

package body getset is
    use WORK.auxiliary.all;
    
    function get (
        constant Memory : in mem_type;
        constant addr : in addr_type ) return data_type is
    begin
        return Memory(bit_vector2int(addr));
    end get;
    
    function get_half (
        constant Memory : in mem_type;
        constant addr : in byt_addr_type ) return hlf_word_type is
        variable hlf : hlf_word_type;
    begin
        -- Asserting the adress to be even
        assert bit_vector2int(addr) mod 2 = 0;
        -- Retrieve upper half word
        if bit_vector2int(addr)mod 4 = 2 then
            hlf := Memory(bit_vector2int(addr(17 downto 2)))(31 downto 16);
        -- Retrieve lower half word
        else hlf := Memory(bit_vector2int(addr(17 downto 2)))(15 downto 0);
        end if;
        
        return hlf;
    end get_half;
        
    function get_byte (
        constant Memory : in mem_type;
        constant addr : in byt_addr_type ) return byte_type is
        variable byt : byte_type;
    begin
        -- Retrieve the byte in the highest position 
        if bit_vector2int(addr)mod 4 = 3 then
            byt := Memory(bit_vector2int(addr(17 downto 2)))(31 downto 24);
        -- Retrieve the byte in the second highest position
        elsif bit_vector2int(addr)mod 4 = 2 then
            byt := Memory(bit_vector2int(addr(17 downto 2)))(23 downto 16);
        -- Retrieve the byte in the third position
        elsif bit_vector2int(addr)mod 4 = 1 then
            byt := Memory(bit_vector2int(addr(17 downto 2)))(15 downto 8);
        -- Retrieve the byte in the lowest position
        else 
            return Memory(bit_vector2int(addr(17 downto 2)))(7 downto 0);
        end if;
        return byt;
    end get_byte;    
        
    procedure set (
        variable Memory : inout mem_type;
        constant addr : in addr_type;
        constant data : in data_type ) is
    begin
        Memory(bit_vector2int(addr)) := data;
    end set;
    
    procedure set_half (
        variable Memory : inout mem_type;
        constant addr : in byt_addr_type;
        constant half : in hlf_word_type ) is
    begin
        -- Asserting the adress to be even
        assert bit_vector2int(addr) mod 2 = 0;
        -- Write Upper Half Word to Memmory
        if bit_vector2int(addr)mod 4 = 2 then
            Memory(bit_vector2int(addr(17 downto 2)))(31 downto 16) := half;
        -- Write lower half word to Memory
        else Memory(bit_vector2int(addr(17 downto 2)))(15 downto 0) := half;
        end if;
    end set_half;
    
    procedure set_byte (
        variable Memory : inout mem_type;
        constant addr : in byt_addr_type;
        constant byte : in byte_type ) is
    begin
         -- Write the byte in the highest position to Memory
        if bit_vector2int(addr)mod 4 = 3 then
            Memory(bit_vector2int(addr(17 downto 2)))(31 downto 24) := byte;
        -- Write the byte in the second highest position to Memory
        elsif bit_vector2int(addr)mod 4 = 2 then
            Memory(bit_vector2int(addr(17 downto 2)))(23 downto 16) := byte;
        -- Write the byte in the third position to Memory
        elsif bit_vector2int(addr)mod 4 = 1 then
            Memory(bit_vector2int(addr(17 downto 2)))(15 downto 8) := byte;
        -- Write the byte in the lowest position to Memory
        else 
            Memory(bit_vector2int(addr(17 downto 2)))(7 downto 0) := byte;
        end if;
    end set_byte;
    
end getset;