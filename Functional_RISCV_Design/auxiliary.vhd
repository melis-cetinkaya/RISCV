--This Project is made by Kaan Yasar and Melis Cetinkaya

use std.textio.all;
use WORK.size_and_subtyp.all;

package auxiliary is --Declaration of int and bv conversion package: last assignment

    -- Convert an integer to a bit vector with a specific size (written by Melis Cetinkaya)
    function int2bit_vector
        (int : integer;
        size : integer range 2 to 32) return bit_vector;
        
    -- Convert a bit vector to a positive integer (written by Melis Cetinkaya)
    function bit_vector2int
        (bv : bit_vector) return natural;
        
    -- Extend a bit vector either sign extended or zero extended (written by Kaan Yasar)
    function bv32_extend
        (bv : bit_vector;
        sign: bit) return bit_vector;
    
    -- Convert a signed bit vector to an integer (written by Melis Cetinkaya)
    function bit_vector2int_signed(
        bv : bit_vector) return integer;
        
    -- Convert an integer to a signed bit vector (written by Kaan Yasar)
    function int2bit_vector_signed(
        int : integer;
        size : integer range 3 to 32) return bit_vector;
        
    -- Convert an integer to a string (written by Kaan Yasar)
    function int2string(
         int : integer;
         size : integer range 2 to 10) return string;
    
    -- Convert a hexadecimal to an unsigned bit vector (written by Melis Cetinkaya)
    function hex2bit_vector(
        hex: string)return bit_vector;
    
    -- Convert a string to a signed integer (written by Kaan Yasar)
    function string2int_signed(
        str : string) return integer;
    
    -- Convert a bit vector to a hex (written by Melis Cetinkaya)
    function bit_vector2hex(
        bv : bit_vector;
        size: integer range 4 to data_width) return string;
        
end auxiliary;

package body auxiliary is 
       
  function int2bit_vector
        ( int : integer;
        size: integer range 2 to 32) return bit_vector is
    variable tmp : integer := int;
    variable result : bit_vector(
    size - 1 downto 0 ) := (others => '0');
    begin
    if size <= 30 then
    tmp := int mod (2**size - 1);
    end if;
    result := (
        others => '0');
    for i in 0 to size-1 loop
        assert i >= 0 and i < size
            report "Index out of bounds i2bv: " & integer'image(i)
            severity error;
        if tmp mod 2 = 1 then result(i) := '1';
        else result(i) := '0';
        end if;
        tmp := tmp / 2;
    end loop;
    assert tmp = 0;
    return result;
    end int2bit_vector;
    
    function bit_vector2int
        (bv : bit_vector) return natural is
        variable result : natural := 0;
    begin
        assert bv'left > bv'right
        report "bit vector has only 1 element";
        assert bv'left - bv'right <= 31
        report "bit vector has too many elements";
        for i in bv'left downto bv'right loop
            result := result*2 + bit'pos(bv(i));
        end loop;
        return result;
    end bit_vector2int;
    
    function bv32_extend
        (bv : bit_vector;
        sign: bit) return bit_vector is
        variable result : bit_vector(31 downto 0) := X"00000000";
    begin
        assert bv'length >= 1 AND bv'length <= 32;
        assert bv'right = 0;
        if sign = '1' AND bv(bv'left)='1' then result := (others => '1');
        end if;
        for i in bv'length - 1 downto 0 loop
            assert i >= 0 and i < 32
                report "Index out of bounds bv32e: " & integer'image(i)
                severity error;
            result(i) := bv(i);
        end loop;
        return result;
    end bv32_extend;
    
    function bit_vector2int_signed
        (bv : bit_vector) return integer is
        variable result : integer := 0;
    begin
        assert bv'left > bv'right
        report "bit vector has only 1 element";
        assert bv'left - bv'right <= 31
        report "bit vector has too many elements";
        if bv(bv'left)='0' then
            for i in bv'left-1 downto bv'right loop
                result := result*2 + bit'pos(bv(i));
            end loop;
        else
            for i in bv'left-1 downto bv'right loop
                result := result*2 + (bit'pos(bv(i))-1);
            end loop;
            result := result - 1;
        end if;
        return result;
    end bit_vector2int_signed;
    
        -- Convert an integer to a signed bit vector
    function int2bit_vector_signed
         (int : integer;
        size : integer range 3 to 32) return bit_vector is
    variable result : bit_vector(size - 1 downto 0 ):= (others => '0');
    variable tmp : integer:= int;
    begin  
        if size < 32 then
            tmp := int mod (2**(size-1));
        end if;
        --Converting positive integers
        if int >= 0 then
            for i in 0 to size-1 loop
                assert i >= 0 and i < size
                    report "Index out of bounds i2bvs: " & integer'image(i)
                    severity error;
                if tmp mod 2 = 1 then result(i) := '1';
                else result(i) := '0';
                end if;
                tmp := tmp / 2;
            end loop;
            assert tmp = 0;
            
        -- Converting negative integers    
        else
        tmp := -tmp -1;
        result(size - 1) := '1';
        for i in 0 to size-2 loop
            assert i >= 0 and i < size
                report "Index out of bounds i2bvs: " & integer'image(i)
                severity error;
            if tmp mod 2 = 1 then result(i) := '0';
            else result(i) := '1';
            end if;
            tmp := tmp / 2;
        end loop;
        assert tmp = 0;
        end if;
        return result;
    end int2bit_vector_signed;
    
    function int2string 
         (int : integer;
         size : integer range 2 to 10) return string is
    constant numbersx : string (1 to 12) := "0123456789-";
    variable result : string (1 to size) := (others => '0');
    variable tmp : integer := int;
    variable neg : bit;
    variable empt : integer := 0;
    begin
        if int < 0 then
            neg := '1';
            tmp := -tmp;
        end if;
        for i in size downto 1 loop
            assert i >= 1 and i <= size
                report "Index out of bounds i2s: " & integer'image(i)
                severity error;
            result(i) := numbersx(((tmp/(10**(size-i))) mod 10 )+1);
        end loop;
        if neg = '1' then
            result(1) := numbersx(11);
        end if;
    return result;
    end int2string;
    
    function hex2bit_vector(
        hex: string)return bit_vector is
    variable result : bit_vector(31 downto 0) := (others => '0');
    variable hex_char: character;
    variable hex_el: bit_vector(3 downto 0);
    begin
        if hex'right - hex'left + 1> 8 then
            result := X"FFFFFFFF";
        else
            for i in 1 to hex'right - hex'left + 1 loop
                hex_char := hex(hex'right - i + 1);
                case hex_char is
                when '0' => hex_el := int2bit_vector(0, 4);
                when '1' => hex_el := int2bit_vector(1, 4);
                when '2' => hex_el := int2bit_vector(2, 4);
                when '3' => hex_el := int2bit_vector(3, 4);
                when '4' => hex_el := int2bit_vector(4, 4);
                when '5' => hex_el := int2bit_vector(5, 4);
                when '6' => hex_el := int2bit_vector(6, 4);
                when '7' => hex_el := int2bit_vector(7, 4);
                when '8' => hex_el := int2bit_vector(8, 4);
                when '9' => hex_el := int2bit_vector(9, 4);
                when 'A'|'a' => hex_el := int2bit_vector(10, 4);
                when 'B'|'b' => hex_el := int2bit_vector(11, 4);
                when 'C'|'c' => hex_el := int2bit_vector(12, 4);
                when 'D'|'d' => hex_el := int2bit_vector(13, 4);
                when 'E'|'e' => hex_el := int2bit_vector(14, 4);
                when 'F'|'f' => hex_el := int2bit_vector(15, 4);
                when others => assert false
                               report "Unknown hexadecimal";
                end case;
                result(4*i-1 downto (4*i)-4) := hex_el(3 downto 0);
            end loop;
        end if;
        return result;
    end hex2bit_vector;
    
    function string2int_signed(
    str : string) return integer is
    
    variable res : integer := 0;
    variable isneg : bit := '0';
    variable tmp : string(1 to str'length) := str(str'left to str'right);
    
    begin 
    
    if tmp(1) = '-' then
    tmp(1) := '0'; 
    isneg := '1';
    end if;
    
    for i in 1 to tmp'length loop
     case tmp(i) is
     when '0' => null;
     when '1' => res := res + 1 * (10**(tmp'length-i));
     when '2' => res := res + 2 * (10**(tmp'length-i));
     when '3' => res := res + 3 * (10**(tmp'length-i));
     when '4' => res := res + 4 * (10**(tmp'length-i));
     when '5' => res := res + 5 * (10**(tmp'length-i));
     when '6' => res := res + 6 * (10**(tmp'length-i));
     when '7' => res := res + 7 * (10**(tmp'length-i));
     when '8' => res := res + 8 * (10**(tmp'length-i));
     when '9' => res := res + 9 * (10**(tmp'length-i)); 
     when others => assert false;
                    report "Unknown integer decimal in s2is" & tmp(i);
     end case;
    end loop;
    if isneg = '1' then
        res := -res;
    end if;
    return res;
    end string2int_signed;
    
    function bit_vector2hex(
        bv : bit_vector;
        size: integer range 4 to data_width) return string is
    variable res : string(1 to size/4) := (others => '0');
    constant hex_table : string(1 to 16) := "0123456789ABCDEF";
    begin
        for i in 1 to size/4 loop
            res(size/4 - i + 1) := hex_table((bit_vector2int(bv((4*i)-1 downto (4*i)-4)) mod 16)+1);
        end loop;
    return res;
    end bit_vector2hex;
    
end auxiliary;