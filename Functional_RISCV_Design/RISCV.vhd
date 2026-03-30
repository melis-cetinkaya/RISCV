--This Project is made by Kaan Yasar and Melis Cetinkaya

entity RISCV is
    end RISCV;
    
    architecture Functional of RISCV is 
    begin
    process
        --Used Packages
        use WORK.size_and_subtyp.all;
        use WORK.memo.all;
        use WORK.getset.all;
        use WORK.load_store.all;
        use WORK.instructions.all;
        use WORK.trace.all;
        use std.textio.all;
        use WORK.auxiliary.all;
        
        --CPU Objects
        variable Memory : mem_type :=
        (0      => X"00000000",
        1       => X"00000001",
        others  => X"00000000");
        variable Reg : reg_type;
        variable INSTR : data_type;
        variable OP, Func7 : opcode_type;
        variable Func3 : func3_type;
        variable rd, rs1, rs2 : reg_addr_type;
        variable PC : addr_type := X"0000";
        variable imm12 : imm12_type;
        
        -- File Declarations
        file TraceFile    : Text;
        file DumpFile     : Text;
        file MemoryFile   : Text;
    
        
        --addresses of files in computer
        constant TfA : string := "C:\Users\razer\Documents\VHDL Aufgaben\Lab txt Files\CPU_Modelle_1_Txt_Files\Trace1.txt";
        constant DfA : string := "C:\Users\razer\Documents\VHDL Aufgaben\Lab txt Files\CPU_Modelle_1_Txt_Files\Dump1.txt";
        constant MfA : string := "C:\Users\razer\Documents\VHDL Aufgaben\Lab txt Files\CPU_Modelle_1_Txt_Files\Memory1.txt";
        
    begin
    file_open(TraceFile, TfA, write_mode); --The address of the Trace file in Computer
    file_open(DumpFile, DfA, write_mode); --The address of the Dump file in Computer
    file_open(MemoryFile, MfA, read_mode); --The address of the Memory file in Computer 
    init_mem(MemoryFile, MfA, Memory); --Save the memory file to memory
    report "memory initiated";
    print_header(Tracefile);
    loop    
         --fetch the INSTR
        INSTR := get(Memory, PC);
        OP := INSTR(opcode_width-1 downto 0);
        Func3 := INSTR(
            opcode_width + reg_addr_width + func3_width - 1 
            downto opcode_width + reg_addr_width);
        rd := INSTR(
            opcode_width + reg_addr_width - 1 
            downto opcode_width);
        rs1 := INSTR(
            opcode_width + (2*reg_addr_width) + func3_width -1
            downto opcode_width + reg_addr_width + func3_width);
        rs2 := INSTR(
            opcode_width + (3*reg_addr_width) + func3_width -1
            downto opcode_width + (2*reg_addr_width) + func3_width);
        Func7 := INSTR(
            data_width -1
            downto opcode_width + (3*reg_addr_width) + func3_width);
        
        write_CMD_line(Tracefile, PC, OP, Func3, rs1, rs2, rd, Func7);
        
        PC:= int2bit_vector(
        (bit_vector2int(PC) + 1) mod 2**addr_width,
        addr_width); -- PC +=1
         
         --decode the INSTR
        case OP is
        when code_nop   => null;
        when code_stop  => print_tail(Tracefile);
                           dump_mem(DumpFile, Memory); --Dump Memory
                           file_close(TraceFile);
                           file_close(DumpFile);
                           file_close(MemoryFile);
                           wait;                     
        when code_load =>
            imm12(11 downto 5) := Func7;
            imm12(4 downto 0) := rs2;
            load(Memory, Reg, rd, rs1, imm12, Func3);
        when code_store =>
            imm12(11 downto 5) := Func7;
            imm12(4 downto 0) := rd;
            store (Memory, Reg, rs2, rs1,imm12, Func3);
        when code_imm =>
            imm12 := INSTR(31 downto 20);
            imm(Reg, rd, rs1, imm12, Func3);
        when code_lui => lui(Reg, rd, INSTR(31 downto 12));
        when code_auipc => auipc(Reg, rd, PC, INSTR(31 downto 12));
        when code_reg2reg => reg2reg(Reg, rd, rs1, rs2, Func3, Func7);
        when code_jal => jal(Reg, rd, PC, INSTR(31 downto 12));
        when code_jalr => jalr(Reg, rd, rs1, PC, Func3, INSTR(31 downto 20));
        when code_branch => branch(Reg, rs1, rs2, PC, rd, Func3, INSTR(31 downto 25)); 
        when others =>
            assert false
            report "illegal operation"
            severity error;
        end case;
    end loop; 
    dump_mem(DumpFile, Memory); --Dump Memory
    file_close(TraceFile);
    file_close(DumpFile);
    file_close(MemoryFile);
    wait;
    end process;
    end Functional;