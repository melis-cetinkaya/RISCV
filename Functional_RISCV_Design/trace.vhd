--This Project is made by Kaan Yasar and Melis Cetinkaya

use std.textio.all;
use WORK.size_and_subtyp.all;
use WORK.auxiliary.all;

--Package trace is written by Melis Cetinkaya

package trace is

    procedure print_header(
        variable f : out text);
        
    procedure print_tail(
        variable f : out text);
    
    procedure write_CMD_line(
        variable f : out text;
        constant PC : in addr_type;
        constant OP : in opcode_type;
        constant Func3 : in func3_type;
        constant rs1 : in reg_addr_type;
        constant rs2 : in reg_addr_type;
        constant rd : in reg_addr_type;
        constant Func7 : in opcode_type
        );
    
end trace;

package body trace is

    procedure print_header(
        variable f : out text) is
    variable l : line;
    variable l2 : line;
    begin
        write(l, string'("  PC  "));
        write( l , string'(" | "));
        write(l, string'(" CMD "));
        write( l , string'(" | "));
        write(l, string'("RS1"));
        write( l , string'(" | "));
        write(l, string'("RS2"));
        write( l , string'(" | "));
        write(l, string'("RD "));
        write( l , string'(" | "));
        write( l , string'("     P     "));
        writeline(f, l);
        write( l2 , string'("----------------------------------------------"));  
        writeline(f, l2);    
    end print_header;
    
     procedure print_tail( variable f : out text )is
      variable l:line;
     begin
        write(l, string'(
            "----------------------------------------------"));
        writeline(f, l);
    end print_tail;
    
    procedure write_CMD_line(
        variable f : out text;
        constant PC : in addr_type;
        constant OP : in opcode_type;
        constant Func3 : in func3_type;
        constant rs1 : in reg_addr_type;
        constant rs2 : in reg_addr_type;
        constant rd : in reg_addr_type;
        constant Func7 : in opcode_type
        ) is
    variable l : line;
    variable imm : bit_vector(19 downto 0);
    begin
    
    write(l, int2string(bit_vector2int(PC), 6)); --PC
    write( l , string'(" | ")); --Buffer
    
    case OP is --Command
    
    -- No Operation
    when code_nop   =>
        write(l, mnemonic_nop, left, 5);
        write( l , string'(" | "));
        write(l, string'("---"));
        write( l , string'(" | "));
        write(l, string'("---"));
        write( l , string'(" | "));
        write(l, string'("---"));
        write( l , string'(" | "));
        write( l , string'("-----------"));
             
    -- Stop
    when code_stop  =>
        write(l, mnemonic_stop, left, 5);
        write( l , string'(" | "));
        write(l, string'("---"));
        write( l , string'(" | "));
        write(l, string'("---"));
        write( l , string'(" | "));
        write(l, string'("---"));
        write( l , string'(" | "));
        write( l , string'("-----------"));
        
    -- Load Commands
    when code_load  =>
        imm(11 downto 5) := Func7;
        imm(4 downto 0) := rs2;
        case Func3 is
        when "000" => 
        write(l, mnemonic_LB, left, 5);
        when "001" => 
        write(l, mnemonic_LH, left, 5);
        when "010" => 
        write(l, mnemonic_LW, left, 5);
        when "100" => 
        write(l, mnemonic_LBU, left, 5);
        when "101" => 
        write(l, mnemonic_LHU, left, 5);
        when others => 
        write(l, string'("unknl"), left, 5);
        end case;
        
        write( l , string'(" | "));
        write(l, int2string(bit_vector2int(rs1), 3));
        write( l , string'(" | "));
        write(l, string'("---"));
        write( l , string'(" | "));
        write(l, int2string(bit_vector2int(rd), 3));
        write( l , string'(" | "));
        write( l , int2string(bit_vector2int_signed(imm(11 downto 0)), 10), left, 11);
        
    -- Store Commands
    when code_store =>
        imm(11 downto 5) := Func7;
        imm(4 downto 0) := rd;
        case Func3 is
        when "000" => 
        write(l, mnemonic_SB, left, 5);
        when "001" => 
        write(l, mnemonic_SH, left, 5);
        when "010" => 
        write(l, mnemonic_SW, left, 5);
        when others => 
        write(l, string'("unkns"), left, 5);
        end case;
        
        write( l , string'(" | "));
        write(l, int2string(bit_vector2int(rs1), 3));
        write( l , string'(" | "));
        write(l, int2string(bit_vector2int(rs2), 3));
        write( l , string'(" | "));
        write(l, string'("---"));
        write( l , string'(" | "));
        write( l , int2string(bit_vector2int_signed(imm(11 downto 0)), 10), left, 11);
    
    -- Register & Immidiate Commands    
    when code_imm => 
        imm(11 downto 5) := Func7;
        imm(4 downto 0) := rs2;
        
        -- Shift operations
        if Func3(1 downto 0) = "01" then
            case Func3 is
            when "001" => 
            write(l, mnemonic_SLLI, left, 5);
            when "101" => 
            if Func7(5) = '0' then
                write(l, mnemonic_SRLI, left, 5);
             else
                write(l, mnemonic_SRAI, left, 5);
            end if;
            when others => 
            write(l, string'("uknsh"), left, 5);
            end case;
            
            write( l , string'(" | "));
            write(l, int2string(bit_vector2int(rs1), 3));
            write( l , string'(" | "));
            write( l , string'("---"));
            write( l , string'(" | "));
            write(l, int2string(bit_vector2int(rd), 3));
            write( l , string'(" | "));
            write( l , int2string(bit_vector2int_signed(rs2), 10), left, 11);
         
        --Other immidiate Operations
        else
            case Func3 is
            when "000" =>
            write(l, mnemonic_ADDI, left, 5);
            when "010" =>
            write(l, mnemonic_SLTI, left, 5);
            when "011" =>
            write(l, mnemonic_SLTIU, left, 5);
            when "100" => 
            write(l, mnemonic_XORI, left, 5);
            when "110" => 
             write(l, mnemonic_ORI, left, 5);
            when "111" => 
            write(l, mnemonic_ANDI, left, 5);
            when others => 
            write(l, string'("unkni"), left, 5);
            end case;
            
            write( l , string'(" | "));
            write(l, int2string(bit_vector2int(rs1), 3));
            write( l , string'(" | "));
            write(l, string'("---"));
            write( l , string'(" | "));
            write(l, int2string(bit_vector2int(rd), 3));
            write( l , string'(" | "));
            write( l , int2string(bit_vector2int_signed(imm(11 downto 0)), 10), left, 11);
        end if;
       
    --Load Upper Immediate
    when code_lui => 
        imm(19 downto 13) := Func7;
        imm (12 downto 8) := rs2;
        imm (7 downto 3) := rs1;
        imm (2 downto 0) := Func3;
        
        write(l, mnemonic_LUI, left, 5);
        write( l , string'(" | "));
        write(l, string'("---"));
        write( l , string'(" | "));
        write(l, string'("---"));
        write( l , string'(" | "));
        write(l, int2string(bit_vector2int(rd), 3));
        write( l , string'(" | "));
        write( l , int2string(bit_vector2int_signed(imm(19 downto 0)), 10), left, 11);
        
    -- Add Upper Immediate to PC
    when code_auipc => 
        imm(19 downto 13) := Func7;
        imm (12 downto 8) := rs2;
        imm (7 downto 3) := rs1;
        imm (2 downto 0) := Func3;
        
        write(l, mnemonic_AUIPC, left, 5);
        write( l , string'(" | "));
        write(l, string'("---"));
        write( l , string'(" | "));
        write(l, string'("---"));
        write( l , string'(" | "));
        write(l, int2string(bit_vector2int(rd), 3));
        write( l , string'(" | "));
        write( l , int2string(bit_vector2int_signed(imm) * (2**11), 10), left, 11);
        
    
    -- Register to Register Commands
    when code_reg2reg => 
         case Func3 is 
         when "000" => 
         if Func7(5) = '0' then
         write(l, mnemonic_ADD, left, 5);
         else
         write(l, mnemonic_SUB, left, 5);
         end if;
         when "100" => 
         write(l, mnemonic_XOR, left, 5);
         when "110" => 
         write(l, mnemonic_OR, left, 5);
         when "111" => 
         write(l, mnemonic_AND, left, 5);
         when "001" => 
         write(l, mnemonic_SLL, left, 5);
         when "101" => 
         if Func7(5) = '0' then
         write(l, mnemonic_SRL, left, 5);
         else
         write(l, mnemonic_SRA, left, 5);
         end if;
         when "010" =>
         write(l, mnemonic_SLT, left, 5);
         when "011" =>
         write(l, mnemonic_SLTU, left, 5);
         when others => 
         write(l, string'("uknrr"), left, 5);    
         end case;
         
         write( l , string'(" | "));
         write(l, int2string(bit_vector2int(rs1), 3));
         write( l , string'(" | "));
         write(l, int2string(bit_vector2int(rs2), 3));
         write( l , string'(" | "));
         write(l, int2string(bit_vector2int(rd), 3));
         write( l , string'(" | "));
         write( l , string'("-----------"));
    
    -- Jump and Link     
    when code_jal =>
         imm(13 downto 11) := Func3;
         imm(18 downto 14) := rs1; 
         imm(10) := rs2(0);
         imm(3 downto 0) := rs2(4 downto 1);
         imm(9 downto 4) := Func7(5 downto 0);
         imm(19) := Func7(6);
         write(l, mnemonic_JAL, left, 5);
         write( l , string'(" | "));
         write(l, string'("---"));
         write( l , string'(" | "));
         write(l, string'("---"));
         write( l , string'(" | "));
         write(l, int2string(bit_vector2int(rd), 3));
         write( l , string'(" | "));
         write( l , int2string(bit_vector2int_signed(imm) * 2, 10), left, 11);
         
    -- Jump and Link Register
    when code_jalr => 
         imm(11 downto 5) := Func7;
         imm(4 downto 0) := rs2;
         write(l, mnemonic_JALR, left, 5);
         write( l , string'(" | "));
         write(l, int2string(bit_vector2int(rs1), 3));
         write( l , string'(" | "));
         write(l, string'("---"));
         write( l , string'(" | "));
         write(l, int2string(bit_vector2int(rd), 3));
         write( l , string'(" | "));
         write( l , int2string(bit_vector2int_signed(imm(11 downto 0)), 10), left, 11);
         
    -- Branch Commands
    when code_branch => 
         case Func3 is
         when "000" => write(l, mnemonic_BEQ, left, 5);
         when "001" => write(l, mnemonic_BNE, left, 5);
         when "100" => write(l, mnemonic_BLT, left, 5);
         when "101" => write(l, mnemonic_BGE, left, 5);
         when "110" => write(l, mnemonic_BLTU, left, 5);
         when "111" => write(l, mnemonic_BGEU, left, 5);
         when others => 
         write(l, string'("unknb"), left, 5);
         end case; 
         
         imm(0) := '0';
         imm(11) := rd(0);
         imm(4 downto 1) := rd(4 downto 1);
         imm(12) := Func7(6);
         imm(10 downto 5) := Func7(5 downto 0);
         
         write( l , string'(" | "));
         write(l, int2string(bit_vector2int(rs1), 3));
         write( l , string'(" | "));
         write(l, int2string(bit_vector2int(rs2), 3));
         write( l , string'(" | "));
         write(l, string'("---"));
         write( l , string'(" | "));
         write( l , int2string(bit_vector2int_signed(imm(12 downto 0)), 10), left, 11);
    when others => write(l, string'(""));
    end case;
    writeline(f, l);
    end write_CMD_line;
end trace;