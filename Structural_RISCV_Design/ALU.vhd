
----------------------------------------------------------------
--Project of Group 2
--Members:
--Kaan Yasar         kaan.yasar@tum.de
--Melis Cetinkaya    melis.cetinkaya@tum.de

--This File is written by Melis Cetinkaya and Kaan Yasar

----------------------------------------------------------------

-- Adder Entity Written by Melis Cetinkaya
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Adder is
    Port ( a, b : in std_logic_vector (31 downto 0);
            y   : out std_logic_vector (31 downto 0);
            sub : in std_logic);
end Adder;

architecture Behavioral of Adder is
begin
    process( a, b, sub)
        variable a_and_b, a_xor_b, abc, c:
                  std_logic_vector(31 downto 0 );
        begin -- iterative description
        for i in 0 to 31 loop
            a_and_b(i) := a(i) AND (sub XOR b(i));
            a_xor_b(i) := a(i) XOR (sub XOR b(i));
            if i = 0 then --first stage with c_in
                abc(i) := sub AND a_xor_b(i);
                y(i)<= sub XOR a_xor_b(i);
            else --next stage with c(i)
                abc(i):= c(i-1) AND a_xor_b(i);
                y(i)<= c(i-1) XOR a_xor_b(i);
            end if;
            c(i) := a_and_b(i) OR abc(i);
        end loop;
    end process;
end Behavioral;
---------------------------------------------------------------------------
-- Logic Unit Entity Written by Melis Cetinkaya
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Logic_unit is 
    Port (a, b : in std_logic_vector (31 downto 0);
            y   : out std_logic_vector (31 downto 0);
            operation : in std_logic_vector(2 downto 0) );
end entity;

architecture Behavioral of Logic_unit is
begin
        process (a, b, operation)
        begin
            if operation(2 downto 0) = "010" then
                y <= a AND b ;
            elsif operation(2 downto 0) = "011" then
                 y <= a OR b ;
            elsif operation(2 downto 0) = "100" then
                y <= a XOR b;               
            end if;
        end process;
end Behavioral;

---------------------------------------------------------------------------
--Shifter Entity Written by Kaan Yasar
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Shifter is
    Port ( a, b : in std_logic_vector(31 downto 0);
               operation : in std_logic_vector(2 downto 0);
               y : out std_logic_vector(31 downto 0));
end entity;

architecture Behavioral of Shifter is
    signal res_sig: std_logic_vector(31 downto 0);
begin
    process(a, b, operation)
    begin
        if operation = "101" then
        case b(4 downto 0) is
            when "00000" =>
                res_sig <= a;
            when "00001" =>
                res_sig(31 downto 1) <= a(30 downto 0);
                res_sig(0) <= '0';
            when "00010" =>
                res_sig(31 downto 2) <= a(29 downto 0);
                res_sig(1 downto 0) <= "00";
            when "00011" =>
                res_sig(31 downto 3) <= a(28 downto 0);
                res_sig(2 downto 0) <= "000";
            when "00100" =>
                res_sig(31 downto 4) <= a(27 downto 0);
                res_sig(3 downto 0) <= "0000";
            when "00101" =>
                res_sig(31 downto 5) <= a(26 downto 0);
                res_sig(4 downto 0) <= "00000";
            when "00110" =>
                res_sig(31 downto 6) <= a(25 downto 0);
                res_sig(5 downto 0) <= "000000";
            when "00111" =>
                res_sig(31 downto 7) <= a(24 downto 0);
                res_sig(6 downto 0) <= "0000000";
            when "01000" =>
                res_sig(31 downto 8) <= a(23 downto 0);
                res_sig(7 downto 0) <= "00000000";
            when "01001" =>
                res_sig(31 downto 9) <= a(22 downto 0);
                res_sig(8 downto 0) <= "000000000";
            when "01010" =>
                res_sig(31 downto 10) <= a(21 downto 0);
                res_sig(9 downto 0) <= "0000000000";
            when "01011" =>
                res_sig(31 downto 11) <= a(20 downto 0);
                res_sig(10 downto 0) <= "00000000000";
            when "01100" =>
                res_sig(31 downto 12) <= a(19 downto 0);
                res_sig(11 downto 0) <= "000000000000";
            when "01101" =>
                res_sig(31 downto 13) <= a(18 downto 0);
                res_sig(12 downto 0) <= "0000000000000";
            when "01110" =>
                res_sig(31 downto 14) <= a(17 downto 0);
                res_sig(13 downto 0) <= "00000000000000";
            when "01111" =>
                res_sig(31 downto 15) <= a(16 downto 0);
                res_sig(14 downto 0) <= "000000000000000";
            when "10000" =>
                res_sig(31 downto 16) <= a(15 downto 0);
                res_sig(15 downto 0) <= "0000000000000000";
            when "10001" =>
                res_sig(31 downto 17) <= a(14 downto 0);
                res_sig(16 downto 0) <= "00000000000000000";
            when "10010" =>
                res_sig(31 downto 18) <= a(13 downto 0);
                res_sig(17 downto 0) <= "000000000000000000";
            when "10011" =>
                res_sig(31 downto 19) <= a(12 downto 0);
                res_sig(18 downto 0) <= "0000000000000000000";
            when "10100" =>
                res_sig(31 downto 20) <= a(11 downto 0);
                res_sig(19 downto 0) <= "00000000000000000000";
            when "10101" =>
                res_sig(31 downto 21) <= a(10 downto 0);
                res_sig(20 downto 0) <= "000000000000000000000";
            when "10110" =>
                res_sig(31 downto 22) <= a(9 downto 0);
                res_sig(21 downto 0) <= "0000000000000000000000";
            when "10111" =>
                res_sig(31 downto 23) <= a(8 downto 0);
                res_sig(22 downto 0) <= "00000000000000000000000";
            when "11000" =>
                res_sig(31 downto 24) <= a(7 downto 0);
                res_sig(23 downto 0) <= "000000000000000000000000";
            when "11001" =>
                res_sig(31 downto 25) <= a(6 downto 0);
                res_sig(24 downto 0) <= "0000000000000000000000000";
            when "11010" =>
                res_sig(31 downto 26) <= a(5 downto 0);
                res_sig(25 downto 0) <= "00000000000000000000000000";
            when "11011" =>
                res_sig(31 downto 27) <= a(4 downto 0);
                res_sig(26 downto 0) <= "000000000000000000000000000";
            when "11100" =>
                res_sig(31 downto 28) <= a(3 downto 0);
                res_sig(27 downto 0) <= "0000000000000000000000000000";
            when "11101" =>
                res_sig(31 downto 29) <= a(2 downto 0);
                res_sig(28 downto 0) <= "00000000000000000000000000000";
            when "11110" =>
                res_sig(31 downto 30) <= a(1 downto 0);
                res_sig(29 downto 0) <= "000000000000000000000000000000";
            when "11111" =>
                res_sig(31) <= a(0);
                res_sig(30 downto 0) <= "0000000000000000000000000000000";
            when others =>
                res_sig <= (others => '0');
        end case;
        elsif operation = "110" then
            case b(4 downto 0) is
                when "00000" =>
                    res_sig <= a;
                when "00001" =>
                    res_sig(30 downto 0) <= a(31 downto 1);
                    res_sig(31) <= '0';
                when "00010" =>
                    res_sig(29 downto 0) <= a(31 downto 2);
                    res_sig(31 downto 30) <= "00";
                when "00011" =>
                    res_sig(28 downto 0) <= a(31 downto 3);
                    res_sig(31 downto 29) <= "000";
                when "00100" =>
                    res_sig(27 downto 0) <= a(31 downto 4);
                    res_sig(31 downto 28) <= "0000";
                when "00101" =>
                    res_sig(26 downto 0) <= a(31 downto 5);
                    res_sig(31 downto 27) <= "00000";
                when "00110" =>
                    res_sig(25 downto 0) <= a(31 downto 6);
                    res_sig(31 downto 26) <= "000000";
                when "00111" =>
                    res_sig(24 downto 0) <= a(31 downto 7);
                    res_sig(31 downto 25) <= "0000000";
                when "01000" =>
                    res_sig(23 downto 0) <= a(31 downto 8);
                    res_sig(31 downto 24) <= "00000000";
                when "01001" =>
                    res_sig(22 downto 0) <= a(31 downto 9);
                    res_sig(31 downto 23) <= "000000000";
                when "01010" =>
                    res_sig(21 downto 0) <= a(31 downto 10);
                    res_sig(31 downto 22) <= "0000000000";
                when "01011" =>
                    res_sig(20 downto 0) <= a(31 downto 11);
                    res_sig(31 downto 21) <= "00000000000";
                when "01100" =>
                    res_sig(19 downto 0) <= a(31 downto 12);
                    res_sig(31 downto 20) <= "000000000000";
                when "01101" =>
                    res_sig(18 downto 0) <= a(31 downto 13);
                    res_sig(31 downto 19) <= "0000000000000";
                when "01110" =>
                    res_sig(17 downto 0) <= a(31 downto 14);
                    res_sig(31 downto 18) <= "00000000000000";
                when "01111" =>
                    res_sig(16 downto 0) <= a(31 downto 15);
                    res_sig(31 downto 17) <= "000000000000000";
                when "10000" =>
                    res_sig(15 downto 0) <= a(31 downto 16);
                    res_sig(31 downto 16) <= "0000000000000000";
                when "10001" =>
                    res_sig(14 downto 0) <= a(31 downto 17);
                    res_sig(31 downto 15) <= "00000000000000000";
                when "10010" =>
                    res_sig(13 downto 0) <= a(31 downto 18);
                    res_sig(31 downto 14) <= "000000000000000000";
                when "10011" =>
                    res_sig(12 downto 0) <= a(31 downto 19);
                    res_sig(31 downto 13) <= "0000000000000000000";
                when "10100" =>
                    res_sig(11 downto 0) <= a(31 downto 20);
                    res_sig(31 downto 12) <= "00000000000000000000";
                when "10101" =>
                    res_sig(10 downto 0) <= a(31 downto 21);
                    res_sig(31 downto 11) <= "000000000000000000000";
                when "10110" =>
                    res_sig(9 downto 0) <= a(31 downto 22);
                    res_sig(31 downto 10) <= "0000000000000000000000";
                when "10111" =>
                    res_sig(8 downto 0) <= a(31 downto 23);
                    res_sig(31 downto 9) <= "00000000000000000000000";
                when "11000" =>
                    res_sig(7 downto 0) <= a(31 downto 24);
                    res_sig(31 downto 8) <= "000000000000000000000000";
                when "11001" =>
                    res_sig(6 downto 0) <= a(31 downto 25);
                    res_sig(31 downto 7) <= "0000000000000000000000000";
                when "11010" =>
                    res_sig(5 downto 0) <= a(31 downto 26);
                    res_sig(31 downto 6) <= "00000000000000000000000000";
                when "11011" =>
                    res_sig(4 downto 0) <= a(31 downto 27);
                    res_sig(31 downto 5) <= "000000000000000000000000000";
                when "11100" =>
                    res_sig(3 downto 0) <= a(31 downto 28);
                    res_sig(31 downto 4) <= "0000000000000000000000000000";
                when "11101" =>
                    res_sig(2 downto 0) <= a(31 downto 29);
                    res_sig(31 downto 3) <= "00000000000000000000000000000";
                when "11110" =>
                    res_sig(1 downto 0) <= a(31 downto 30);
                    res_sig(31 downto 2) <= "000000000000000000000000000000";
                when "11111" =>
                    res_sig(0) <= a(31);
                    res_sig(31 downto 1) <= "0000000000000000000000000000000";
                when others =>
                    res_sig <= (others => '0');
            end case;
        elsif operation = "111" then
            case b(4 downto 0) is
                when "00000" =>
                    res_sig <= a;
                when "00001" =>
                    res_sig(30 downto 0) <= a(31 downto 1);
                    res_sig(31) <= a(31);
                when "00010" =>
                    res_sig(29 downto 0) <= a(31 downto 2);
                    res_sig(31 downto 30) <= (others => a(31));
                when "00011" =>
                    res_sig(28 downto 0) <= a(31 downto 3);
                    res_sig(31 downto 29) <= (others => a(31));
                when "00100" =>
                    res_sig(27 downto 0) <= a(31 downto 4);
                    res_sig(31 downto 28) <= (others => a(31));
                when "00101" =>
                    res_sig(26 downto 0) <= a(31 downto 5);
                    res_sig(31 downto 27) <= (others => a(31));
                when "00110" =>
                    res_sig(25 downto 0) <= a(31 downto 6);
                    res_sig(31 downto 26) <= (others => a(31));
                when "00111" =>
                    res_sig(24 downto 0) <= a(31 downto 7);
                    res_sig(31 downto 25) <= (others => a(31));
                when "01000" =>
                    res_sig(23 downto 0) <= a(31 downto 8);
                    res_sig(31 downto 24) <= (others => a(31));
                when "01001" =>
                    res_sig(22 downto 0) <= a(31 downto 9);
                    res_sig(31 downto 23) <= (others => a(31));
                when "01010" =>
                    res_sig(21 downto 0) <= a(31 downto 10);
                    res_sig(31 downto 22) <= (others => a(31));
                when "01011" =>
                    res_sig(20 downto 0) <= a(31 downto 11);
                    res_sig(31 downto 21) <= (others => a(31));
                when "01100" =>
                    res_sig(19 downto 0) <= a(31 downto 12);
                    res_sig(31 downto 20) <= (others => a(31));
                when "01101" =>
                    res_sig(18 downto 0) <= a(31 downto 13);
                    res_sig(31 downto 19) <= (others => a(31));
                when "01110" =>
                    res_sig(17 downto 0) <= a(31 downto 14);
                    res_sig(31 downto 18) <= (others => a(31));
                when "01111" =>
                    res_sig(16 downto 0) <= a(31 downto 15);
                    res_sig(31 downto 17) <= (others => a(31));
                when "10000" =>
                    res_sig(15 downto 0) <= a(31 downto 16);
                    res_sig(31 downto 16) <= (others => a(31));
                when "10001" =>
                    res_sig(14 downto 0) <= a(31 downto 17);
                    res_sig(31 downto 15) <= (others => a(31));
                when "10010" =>
                    res_sig(13 downto 0) <= a(31 downto 18);
                    res_sig(31 downto 14) <= (others => a(31));
                when "10011" =>
                    res_sig(12 downto 0) <= a(31 downto 19);
                    res_sig(31 downto 13) <= (others => a(31));
                when "10100" =>
                    res_sig(11 downto 0) <= a(31 downto 20);
                    res_sig(31 downto 12) <= (others => a(31));
                when "10101" =>
                    res_sig(10 downto 0) <= a(31 downto 21);
                    res_sig(31 downto 11) <= (others => a(31));
                when "10110" =>
                    res_sig(9 downto 0) <= a(31 downto 22);
                    res_sig(31 downto 10) <= (others => a(31));
                when "10111" =>
                    res_sig(8 downto 0) <= a(31 downto 23);
                    res_sig(31 downto 9) <= (others => a(31));
                when "11000" =>
                    res_sig(7 downto 0) <= a(31 downto 24);
                    res_sig(31 downto 8) <= (others => a(31));
                when "11001" =>
                    res_sig(6 downto 0) <= a(31 downto 25);
                    res_sig(31 downto 7) <= (others => a(31));
                when "11010" =>
                    res_sig(5 downto 0) <= a(31 downto 26);
                    res_sig(31 downto 6) <= (others => a(31));
                when "11011" =>
                    res_sig(4 downto 0) <= a(31 downto 27);
                    res_sig(31 downto 5) <= (others => a(31));
                when "11100" =>
                    res_sig(3 downto 0) <= a(31 downto 28);
                    res_sig(31 downto 4) <= (others => a(31));
                when "11101" =>
                    res_sig(2 downto 0) <= a(31 downto 29);
                    res_sig(31 downto 3) <= (others => a(31));
                when "11110" =>
                    res_sig(1 downto 0) <= a(31 downto 30);
                    res_sig(31 downto 2) <= (others => a(31));
                when "11111" =>
                    res_sig(0) <= a(31);
                    res_sig(31 downto 1) <= (others => a(31));
                when others =>
                    res_sig <= (others => '0');
            end case;
        end if;
    end process;
    y <= res_sig;
end Behavioral;
---------------------------------------------------------------------------

-- Compare entity Written by Kaan Yasar
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Compare is
    Port ( a, b : in std_logic_vector(31 downto 0 );
          operation : in std_logic_vector (3 downto 0);
          condition : out std_logic;
          y : out std_logic_vector (31 downto 0));
          
end Compare;

architecture Behavioral of Compare is

begin

    process (a, b, operation)
    begin
        -- Set Less Than 
        if operation = "1111" then
            if a(31) = '0' AND b(31) = '0' then
                if a < b then
                    y <= X"00000001";
                else
                    y <= X"00000000";
                end if;
            elsif a(31) = '1' AND b(31) = '1' then
                if b < a then
                    y <= X"00000001";
                else
                    y <= X"00000000";
                end if;
            elsif a(31) = '1' AND b(31) = '0' then
                y <= X"00000001";
            else
                y <= X"00000000";
            end if;
        -- Set Less Than Unsigned
        elsif operation = "1000" then
            if a < b then
                y <= X"00000001";
            else
                y <= X"00000000";
            end if;
            
        -- Branch equal
        elsif operation = "1001" then
            if a = b then
                condition <= '1';
            else 
                condition <= '0';
            end if;
        
         -- Branch unequal
        elsif operation = "1010" then
            if a /= b then
                condition <= '1';
            else 
                condition <= '0';
            end if;
        
        -- Branch greater than unsigned
        elsif operation = "1110" then
            if a >= b then
                condition <= '1';
            else 
                condition <= '0';
            end if; 
            
        -- Branch greater than
        elsif operation = "1011" then
            if a(31) = '0' AND b(31) = '0' then
                if a < b then
                    condition <= '0';
                else
                    condition <= '1';
                end if;
            elsif a(31) = '1' AND b(31) = '1' then
                if b < a then
                    condition <= '0';
                else
                    condition <= '1';
                end if;
            elsif a(31) = '1' AND b(31) = '0' then
                condition <= '0';
            else
                condition <= '1';
            end if;
            
        -- Branch less than
        elsif operation = "1100" then
            if a(31) = '0' AND b(31) = '0' then
                if a < b then
                    condition <= '1';
                else
                    condition <= '0';
                end if;
            elsif a(31) = '1' AND b(31) = '1' then
                if b < a then
                    condition <= '1';
                else
                    condition <= '0';
                end if;
            elsif a(31) = '1' AND b(31) = '0' then
                condition <= '1';
            else
                condition <= '0';
            end if;
        
        -- Branch less than unsigned
        elsif operation = "1101" then
            if a < b then
                condition <= '1';
            else 
                condition <= '0';
             end if; 
        else
            condition <= '0';
        if a = b then
                y <= x"00000000" ; 
        elsif a /= b then
                y <= x"00000002" ;
        elsif a >= b then
                y <= x"00000001" ;
        elsif a < b then
                y <= x"00000003"; 
        end if;          
        end if;

    end process;
end Behavioral;

---------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Alu is --Written by Kaan Yasar and Melis Cetinkaya
    Port ( op1, op2 : in std_logic_vector(31 downto 0);
           operation : in std_logic_vector(3 downto 0);
           res : out std_logic_vector(31 downto 0);
           condition : out std_logic
    );
end Alu;

architecture Behavioral of Alu is
    -- Component Declarations
    component Adder
     Port ( a, b : in std_logic_vector (31 downto 0);
            y   : out std_logic_vector (31 downto 0);
            sub : in std_logic);
    end component;
    
    component Logic_unit 
     Port (a, b : in std_logic_vector (31 downto 0);
            y   : out std_logic_vector (31 downto 0);
            operation : in std_logic_vector(2 downto 0) );
    end component;
    
    component Shifter 
    Port ( a, b : in std_logic_vector(31 downto 0);
               operation : in std_logic_vector(2 downto 0);
               y : out std_logic_vector(31 downto 0));
    end component;
    
    component Compare
    Port ( a, b : in std_logic_vector(31 downto 0 );
          operation : in std_logic_vector (3 downto 0);
          condition : out std_logic;
          y : out std_logic_vector (31 downto 0));
          
    end component;

    
    -- Internal Signals
    Signal res_adder : std_logic_vector(31 downto 0);
    Signal res_logic : std_logic_vector(31 downto 0);
    Signal res_shift : std_logic_vector(31 downto 0);
    Signal res_comp : std_logic_vector(31 downto 0);
begin

    
    --Structural Configuration
    unit1: Adder PORT MAP(a => op1, b => op2, y => res_adder, sub => operation(0)); -- first bit for adder
    unit2: Logic_unit PORT MAP (a => op1, b => op2, y => res_logic, operation => operation(2 downto 0));
    unit3: Shifter PORT MAP (a => op1, b => op2, y => res_shift, operation => operation(2 downto 0));
    unit4: Compare PORT MAP (a => op1, b => op2, y => res_comp, operation => operation(3 downto 0), condition => condition);
    
    process(res_comp, res_adder, res_shift, res_logic)
    begin
    if operation(3) = '1' then
        res <= res_comp;
    elsif operation(2 downto 1) = "00" then
        res <= res_adder;
    elsif operation(2 downto 0) = "010" OR operation(2 downto 0) = "011" 
          OR operation(2 downto 0) = "100" then
        res <= res_logic ;
    else 
        res <= res_shift;
    end if;
    end process;
    
end Behavioral;