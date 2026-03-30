--This Project is made by Kaan Yasar and Melis Cetinkaya

use WORK.size_and_subtyp.all;
use WORK.getset.all;
use WORK.auxiliary.all;

--Package load_store is written by Melis Cetinkaya

package load_store is
    procedure load (
        constant Memory : in mem_type;
        variable Reg : inout reg_type;
        constant rd : in reg_addr_type;
        constant rs1 : in reg_addr_type;
        constant imm12 : in imm12_type;
        constant Func3 : in func3_type );
        
    procedure store (
        variable Memory : inout mem_type;
        constant Reg : in reg_type;
        constant rs2 : in reg_addr_type;
        constant rs1 : in reg_addr_type;
        constant imm12 : in imm12_type;
        constant Func3 : in func3_type  );
end load_store;

package body load_store is
    use WORK.auxiliary.all;
    
    procedure load (
        constant Memory : in mem_type;
        variable Reg : inout reg_type;
        constant rd : in reg_addr_type;
        constant rs1 : in reg_addr_type;
        constant imm12 : in imm12_type;
        constant Func3 : in func3_type )is
        
        variable addresse : integer := (bit_vector2int(Reg(bit_vector2int(rs1))) + bit_vector2int_signed(imm12)) mod (2**18-1); --given addresse (circular memory)
        variable half : hlf_word_type;
        variable byte : byte_type;
        variable word : data_type;
    begin
         case Func3 is
        -- Load Byte Signed
        when "000" => Reg(bit_vector2int(rd)):= bv32_extend( --Extension to 32 bits for register
                                                get_byte(Memory, 
                                                int2bit_vector(addresse, 18)), -- addresse of the byte
                                                '1');  --Signed Extension
        -- Load Half Word Signed
        when "001" => Reg(bit_vector2int(rd)):= bv32_extend( --Extension to 32 bits for register
                                                get_half(Memory,
                                                int2bit_vector(addresse, 18)), -- adresse of the half word
                                                '1');  --Signed Extension
        -- Load Whole Word
        when "010" => Reg(bit_vector2int(rd)):= get(Memory, 
                                                int2bit_vector(addresse / 4, 16));  --Load the whole 32 bits
        -- Load Byte Unsigned
        when "100" => Reg(bit_vector2int(rd)):= bv32_extend( --Extension to 32 bits for register
                                                get_byte(Memory, 
                                                int2bit_vector(addresse, 18)), -- addresse of the byte
                                                '0');  --Unsigned Extension
        --Load Half Word Unsigned
        when "101" => Reg(bit_vector2int(rd)):= bv32_extend( --Extension to 32 bits for register
                                                get_half(Memory,
                                                int2bit_vector(addresse, 18)), -- adresse of the half word
                                                '0');  --Unsigned Extension
        when others => null;
        end case;
    end load;
        
    procedure store (
        variable Memory : inout mem_type;
        constant Reg : in reg_type;
        constant rs2 : in reg_addr_type;
        constant rs1 : in reg_addr_type;
        constant imm12 : in imm12_type;
        constant Func3 : in func3_type  ) is
        
        variable addresse : integer := (bit_vector2int(Reg(bit_vector2int(rs1))) + bit_vector2int_signed(imm12)) mod (2**18-1); --given addresse
        variable half : hlf_word_type;
        variable byte : byte_type;
        variable word : data_type;
    begin
        case Func3 is 
        -- Store Byte
        when "000" => set_byte( Memory, int2bit_vector(addresse, 18), 
                                Reg(bit_vector2int(rs2))(7 downto 0));        
        -- Store half word
        when "001" => set_half ( Memory, int2bit_vector(addresse, 18),
                                Reg(bit_vector2int(rs2))(15 downto 0));
        
        -- Store whole word 
        when "010" => set( Memory, int2bit_vector(addresse / 4, 16), 
                           Reg(bit_vector2int(rs2)));        
        when others => null;           
        end case;
    end store;
end load_store;