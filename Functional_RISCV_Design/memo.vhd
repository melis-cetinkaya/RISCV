--This Project is made by Kaan Yasar and Melis Cetinkaya

use WORK.size_and_subtyp.all;
use WORK.auxiliary.all;
use std.textio.all;

--Package memo is written by Kaan Yasar

package memo is --Memory Content
    
    procedure read_data(
        variable l: inout line;
        variable l_len: in natural;
        variable indx: in integer;
        variable lbl_list : in lbl_list_type;
        variable success: inout boolean;
        variable data: out data_type);
    
    procedure init_mem(
        variable f: in text;
        constant mem_addr: in string;
        variable mem: inout mem_type);
    
    procedure dump_mem(
        variable f : out text;
        variable mem: in mem_type);
    
    procedure write_mem_line(
        variable f : out text;
        variable mem: in mem_type;
        variable index: in integer range 0 to 2**addr_width-1);
    
        
end memo;

package body memo is

    use WORK.size_and_subtyp.all;
    use WORK.auxiliary.all;
    use std.textio.all;
        
    procedure init_mem(
    variable f: in text;
    constant mem_addr : in string;
    variable mem: inout mem_type) is
    
    variable l : line;
    variable l_len: natural;
    variable success : boolean;
    variable v : data_type := X"00000000";
    variable i : integer := 0;
    
    
    variable lbl_list : lbl_list_type;
    variable lbl_index : integer := 0;
    variable lbl_succ : boolean := true;
    variable lbl_line : line;
    variable lbl_line_len : natural := 1;
    variable lbl_counter : integer := 0;
    variable lbl : string(1 to 50);
    --for reading a word and updating a line
    variable wl: integer :=0; --word length
    variable ci: integer :=1; --char index
    variable wordbeg: boolean := true; --word beginnning
    
    begin
    
    lbl_read: loop --store label in const record
                exit when endfile(f);
                    readline(f,lbl_line);
                    if lbl_line'length > 1 then
                    lbl_line_len := lbl_line'length;
                    lbl_succ := true;
                    --read first word
                    read(lbl_line, lbl(1 to lbl_line_len), lbl_succ);
                    lbl(lbl_line_len +1) := ' ';
                        while wordbeg = TRUE OR lbl(ci + wl) /= ' 'loop
                            if lbl(ci + wl) = ' 'then
                            ci := ci + 1;
                            else
                            wordbeg := false;
                            wl := wl + 1;
                            end if;
                            if wl > 20 then
                                assert false
                                report "word too long";
                            end if;        
                        end loop;
                        if wl = 0 then
                            lbl_succ := false;
                        else
                            if lbl_succ then 
                                if lbl(wl)= ':'then
                                    lbl_list(lbl_counter).lbl(1 to wl-1) := lbl(1 to wl - 1); -- eliminate : at the end
                                    lbl_list(lbl_counter).addr := int2bit_vector(lbl_index, 16);
                                    lbl_counter := lbl_counter + 1;
                                end if;
                            exit lbl_read when lbl_index = 2**addr_width-1;
                            lbl_index := lbl_index + 1;
                            end if;                
                        end if;
                    end if;
                    wordbeg := true;
                    wl :=0;
                    ci :=1;
                    lbl := (others => ' ');
     end loop;
     
     -- close and reopen Mem file for mem reading
     file_close(f);
     file_open(f, mem_addr, read_mode);
    
    outest : loop
        exit when endfile(f);
        readline(f,l);
        l_len := l'length;
        success := true;
        if l'length > 1 then
        read_data(l, l_len, i, lbl_list, success, v);
        mem(i) := v;
        exit outest when i = 2**addr_width-1;
        i := i + 1;
        end if;
    end loop;
    
    end init_mem;
    
    procedure read_data(
    variable l: inout line;
    variable l_len: in natural;
    variable indx: in integer;
    variable lbl_list : in lbl_list_type;
    variable success: inout boolean;
    variable data: out data_type) is
    
    variable i: integer := 1; --Word count
    
    variable mnemonic: string(1 to 10);
    variable rs1: integer;
    variable rs2: integer;
    variable rd: integer;
    variable const: bit_vector(31 downto 0) := X"00000000";
    variable word: string(1 to l_len);
    
    variable is_label: boolean := false;
    
    --for reading a word and updating a line
    variable wl: integer :=0; --word length
    variable ci: integer :=1; --char index
    variable wordbeg: boolean := true; --word beginnning
    variable line_to_be_read: string (1 to l_len) := (others => ' ');--line to be read
    variable line_content : string(1 to l_len + 1) := (others => ' ');--line to be edited
     
    begin
    data := X"00000000";
    
    read(l, line_to_be_read, success); --Save the line in a string
    
    line_content(1 to l_len) := line_to_be_read;

    word_by_word: while success AND i<= 4 loop
    
    while wordbeg = TRUE OR line_content(ci + wl) /= ' 'loop
        if line_content(ci + wl) = ' 'then
        ci := ci + 1;
        else
        wordbeg := false;
        wl := wl + 1;
        end if;
        if wl > 20 then
            assert false
            report "word too long";
        end if;        
    end loop;
    if wl = 0 then
        success := false;
    else
        word(1 to wl) := line_content(ci to ci + wl - 1); --save word
        line_content(ci to ci + wl - 1) := (others => ' '); --delete word from line content

    end if;
    
    if success then
        if word(1)=';' then --for comments
            exit word_by_word;
        end if;
        
        if i = 1 then
            if word(wl) = ':' then --for labels
                i := i - 1; --decrease word count for coming opcode
                --reset the loop
                ci := ci + wl - 1;
                wl := 0;
                wordbeg := true;
                exit word_by_word;
            else
                mnemonic(1 to wl) := word(1 to wl); --save the operation type
                if mnemonic(1 to wl) = mnemonic_stop then
                    --reset the loop
                    ci := ci + wl - 1;
                    wl := 0;
                    wordbeg := true;
                    exit word_by_word;
                end if;   
            end if;
            
        elsif i = 2 then
        rd :=string2int_signed(word(2 to wl - 1)); --leave the comma out
            
        elsif i = 3 then
            if word(1)= 'x' AND wl <= 4  then --for register
                rs1 := string2int_signed(word(2 to wl - 1)); --leave the comma out
            elsif word(1)= '#' then --for constants with hex
                const := hex2bit_vector(word(2 to wl));
                --reset the word reading loop
                ci := ci + wl - 1;
                wl := 0;
                wordbeg := true;
                exit word_by_word;
            else
                for i in 0 to lbl_list'length-1 loop --Save the label addr to const
                    if word(1 to wl) = lbl_list(i).lbl(1 to wl) then
                        const := bv32_extend(lbl_list(i).addr, '1'); --PC relative addressing
                        is_label := true;
                        ci := ci + wl - 1;
                        wl := 0;
                        wordbeg := true;
                        exit word_by_word;
                    end if;
                end loop;
                
                if is_label = false then
                    const := int2bit_vector_signed(
                        string2int_signed(word(1 to wl)), 32);
                    --reset the word reading loop
                    ci := ci + wl - 1;
                    wl := 0;
                    wordbeg := true;
                    exit word_by_word;
                end if;
                
                exit word_by_word;
            end if;
        
        elsif i = 4 then
            if word(1)= 'x' AND wl <= 4  then --for register
                rs2 := string2int_signed(word(2 to wl));
            elsif word(1)= '#' then --for constants with hex
                const := hex2bit_vector(word(2 to wl));
            else
                for i in 0 to lbl_list'length-1 loop --Save the label addr to const
                    if word(1 to wl) = lbl_list(i).lbl(1 to wl) then
                        const := bv32_extend(lbl_list(i).addr, '1');
                        is_label := true;
                    end if;
                end loop;
                if is_label = false then
                    const := int2bit_vector_signed(
                        string2int_signed(word(1 to wl)), 32);
                end if; 
            end if;
        end if;
        i := i + 1; -- Word count ++
    end if;
    
    --reset the word reading loop
    ci := ci + wl - 1;
    wl := 0;
    wordbeg := true;
    end loop;
    
    case mnemonic(1 to wl) is --Encode INSTR
    when "no_mnm" => null;
    when mnemonic_nop => null;
    when mnemonic_stop => 
        data := X"00000001";
    when mnemonic_LBU => 
        data(6 downto 0) := code_load; --Opcode
        data(14 downto 12) := "100";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(31 downto 20) := const(11 downto 0); --Imm12
    when mnemonic_LB => 
        data(6 downto 0) := code_load; --Opcode
        data(14 downto 12) := "000";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(31 downto 20) := const(11 downto 0); --Imm12
    when mnemonic_LHU => 
        data(6 downto 0) := code_load; --Opcode
        data(14 downto 12) := "101";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(31 downto 20) := const(11 downto 0); --Imm12
    when mnemonic_LH => 
        data(6 downto 0) := code_load; --Opcode
        data(14 downto 12) := "001";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(31 downto 20) := const(11 downto 0); --Imm12
    when mnemonic_LW => 
        data(6 downto 0) := code_load; --Opcode
        data(14 downto 12) := "010";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(31 downto 20) := const(11 downto 0); --Imm12
    when mnemonic_SB =>
        data(6 downto 0) := code_store; --Opcode
        data(14 downto 12) := "000";  --Func3
        data(11 downto 7) := const(4 downto 0); --Imm12 firt part
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := int2bit_vector(rd, 5); --rs2 is in rsd stored
        data(31 downto 25) := const(11 downto 5); --Imm12 last part
    when mnemonic_SH =>
        data(6 downto 0) := code_store; --Opcode
        data(14 downto 12) := "001";  --Func3
        data(11 downto 7) := const(4 downto 0); --Imm12 firt part
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := int2bit_vector(rd, 5); --rs2 is in rd stored
        data(31 downto 25) := const(11 downto 5); --Imm12 last part
    when mnemonic_SW =>
        data(6 downto 0) := code_store; --Opcode
        data(14 downto 12) := "010";  --Func3
        data(11 downto 7) := const(4 downto 0); --Imm12 firt part
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := int2bit_vector(rd, 5); --rs2 is in rd stored
        data(31 downto 25) := const(11 downto 5); --Imm12 last part
    when mnemonic_ADDI =>
        data(6 downto 0) := code_imm; --Opcode
        data(14 downto 12) := "000";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(31 downto 20) := const(11 downto 0); --Imm12
    when mnemonic_SLTIU =>
        data(6 downto 0) := code_imm; --Opcode
        data(14 downto 12) := "011";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(31 downto 20) := const(11 downto 0); --Imm12
    when mnemonic_SLTI =>
        data(6 downto 0) := code_imm; --Opcode
        data(14 downto 12) := "010";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(31 downto 20) := const(11 downto 0); --Imm12
    when mnemonic_XORI =>
        data(6 downto 0) := code_imm; --Opcode
        data(14 downto 12) := "100";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(31 downto 20) := const(11 downto 0); --Imm12
    when mnemonic_ORI =>
        data(6 downto 0) := code_imm; --Opcode
        data(14 downto 12) := "110";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(31 downto 20) := const(11 downto 0); --Imm12
    when mnemonic_ANDI =>
        data(6 downto 0) := code_imm; --Opcode
        data(14 downto 12) := "111";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(31 downto 20) := const(11 downto 0); --Imm12
    when mnemonic_SLLI =>
        data(6 downto 0) := code_imm; --Opcode
        data(14 downto 12) := "001";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := const(4 downto 0); --Imm12 last 5
    when mnemonic_SRLI =>
        data(6 downto 0) := code_imm; --Opcode
        data(14 downto 12) := "101";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := const(4 downto 0); --Imm12 last 5
    when mnemonic_SRAI =>
        data(6 downto 0) := code_imm; --Opcode
        data(14 downto 12) := "101";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := const(4 downto 0); --Imm12 last 5
        data(31 downto 25) := "0100000"; --Func7
    when mnemonic_LUI =>
        data(6 downto 0) := code_lui; --Opcode
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(31 downto 12) := const(19 downto 0); --Uimm
    when mnemonic_ADD =>
        data(6 downto 0) := code_reg2reg; --Opcode
        data(14 downto 12) := "000";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := int2bit_vector(rs2, 5); --rs2
    when mnemonic_SUB =>
        data(6 downto 0) := code_reg2reg; --Opcode
        data(14 downto 12) := "000";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := int2bit_vector(rs2, 5); --rs2
        data(31 downto 25) := "0100000"; --Func7
    when mnemonic_XOR =>
        data(6 downto 0) := code_reg2reg; --Opcode
        data(14 downto 12) := "100";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := int2bit_vector(rs2, 5); --rs2
    when mnemonic_OR =>
        data(6 downto 0) := code_reg2reg; --Opcode
        data(14 downto 12) := "110";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := int2bit_vector(rs2, 5); --rs2
    when mnemonic_AND =>
        data(6 downto 0) := code_reg2reg; --Opcode
        data(14 downto 12) := "111";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := int2bit_vector(rs2, 5); --rs2
    when mnemonic_SLL =>
        data(6 downto 0) := code_reg2reg; --Opcode
        data(14 downto 12) := "001";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := int2bit_vector(rs2, 5); --rs2
    when mnemonic_SRL =>
        data(6 downto 0) := code_reg2reg; --Opcode
        data(14 downto 12) := "101";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := int2bit_vector(rs2, 5); --rs2
    when mnemonic_SRA =>
        data(6 downto 0) := code_reg2reg; --Opcode
        data(14 downto 12) := "101";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := int2bit_vector(rs2, 5); --rs2
        data(31 downto 25) := "0100000"; --Func7
    when mnemonic_SLTU =>
        data(6 downto 0) := code_reg2reg; --Opcode
        data(14 downto 12) := "011";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := int2bit_vector(rs2, 5); --rs2
    when mnemonic_SLT =>
        data(6 downto 0) := code_reg2reg; --Opcode
        data(14 downto 12) := "010";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(24 downto 20) := int2bit_vector(rs2, 5); --rs2 
    when mnemonic_AUIPC =>
        data(6 downto 0) := code_auipc; --Opcode
        data(11 downto 7) := int2bit_vector(rs1, 5); --rd
        data(31 downto 12) := const(19 downto 0); --Uimm
    when mnemonic_JALR =>
        const := int2bit_vector_signed((bit_vector2int(const(20 downto 0)) - indx)*4, 32); --PC relative addressing
        data(6 downto 0) := code_jalr; --Opcode
        data(14 downto 12) := "000";  --Func3
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(19 downto 15) := int2bit_vector(rs1, 5); --rs1
        data(31 downto 20) := const(11 downto 0); --Imm12
    when mnemonic_JAL =>
        const := int2bit_vector_signed((bit_vector2int(const(20 downto 0)) - indx)*2, 32); --PC relative addressing
        data(6 downto 0) := code_jal; --Opcode
        data(11 downto 7) := int2bit_vector(rd, 5); --rd
        data(31) := const(19);
        data(30 downto 21) := const(9 downto 0);
        data(20) := const(10);
        data(19 downto 12) := const(18 downto 11);
    when mnemonic_BEQ =>
        const := int2bit_vector_signed((bit_vector2int(const(20 downto 0)) - indx)*2, 32); --PC relative addressing
        data(6 downto 0) := code_branch; --Opcode
        data(14 downto 12) := "000";  --Func3
        data(19 downto 15) := int2bit_vector(rd, 5); --rs1 is in rd stored
        data(24 downto 20) := int2bit_vector(rs1, 5); --rs2 is in rs1 stored  
        data(7) := const(10);
        data(11 downto 8) := const(3 downto 0);
        data(31) := const(11);
        data(30 downto 25) := const(9 downto 4);
    when mnemonic_BNE =>
        const := int2bit_vector_signed((bit_vector2int(const(20 downto 0)) - indx)*2, 32); --PC relative addressing
        data(6 downto 0) := code_branch; --Opcode
        data(14 downto 12) := "001";  --Func3
        data(19 downto 15) := int2bit_vector(rd, 5); --rs1 is in rd stored
        data(24 downto 20) := int2bit_vector(rs1, 5); --rs2 is in rs1 stored  
        data(7) := const(10);
        data(11 downto 8) := const(3 downto 0);
        data(31) := const(11);
        data(30 downto 25) := const(9 downto 4);
     when mnemonic_BLTU =>
        const := int2bit_vector_signed((bit_vector2int(const(20 downto 0)) - indx)*2, 32); --PC relative addressing
        data(6 downto 0) := code_branch; --Opcode
        data(14 downto 12) := "110";  --Func3
        data(19 downto 15) := int2bit_vector(rd, 5); --rs1 is in rd stored
        data(24 downto 20) := int2bit_vector(rs1, 5); --rs2 is in rs1 stored  
        data(7) := const(10);
        data(11 downto 8) := const(3 downto 0);
        data(31) := const(11);
        data(30 downto 25) := const(9 downto 4);
    when mnemonic_BGEU =>
        const := int2bit_vector_signed((bit_vector2int(const(20 downto 0)) - indx)*2, 32); --PC relative addressing
        data(6 downto 0) := code_branch; --Opcode
        data(14 downto 12) := "111";  --Func3
        data(19 downto 15) := int2bit_vector(rd, 5); --rs1 is in rd stored
        data(24 downto 20) := int2bit_vector(rs1, 5); --rs2 is in rs1 stored  
        data(7) := const(10);
        data(11 downto 8) := const(3 downto 0);
        data(31) := const(11);
        data(30 downto 25) := const(9 downto 4);
    when mnemonic_BLT =>
        const := int2bit_vector_signed((bit_vector2int(const(20 downto 0)) - indx)*2, 32); --PC relative addressing
        data(6 downto 0) := code_branch; --Opcode
        data(14 downto 12) := "100";  --Func3
        data(19 downto 15) := int2bit_vector(rd, 5); --rs1 is in rd stored
        data(24 downto 20) := int2bit_vector(rs1, 5); --rs2 is in rs1 stored  
        data(7) := const(10);
        data(11 downto 8) := const(3 downto 0);
        data(31) := const(11);
        data(30 downto 25) := const(9 downto 4);
    when mnemonic_BGE =>
        const := int2bit_vector_signed((bit_vector2int(const(20 downto 0)) - indx)*2, 32); --PC relative addressing
        data(6 downto 0) := code_branch; --Opcode
        data(14 downto 12) := "101";  --Func3
        data(19 downto 15) := int2bit_vector(rd, 5); --rs1 is in rd stored
        data(24 downto 20) := int2bit_vector(rs1, 5); --rs2 is in rs1 stored  
        data(7) := const(10);
        data(11 downto 8) := const(3 downto 0);
        data(31) := const(11);
        data(30 downto 25) := const(9 downto 4);
    when others => data := X"00000000";
    end case;
    end read_data;
    
    procedure dump_mem(
        variable f : out text;
        variable mem: in mem_type) is
    variable i: integer := 0;
    begin
        while i < 2**addr_width - 1 loop
            write_mem_line(f, mem, i);
            i := i + 1;
        end loop;
    end dump_mem;
    
    procedure write_mem_line(
        variable f : out text;
        variable mem: in mem_type;
        variable index: in integer range 0 to 2**addr_width-1 ) is
    variable l: line;
    begin
        write(l, string'(bit_vector2hex(mem(index), 32)), left, 10);
        writeline(f, l);
    end write_mem_line;
    
end memo;