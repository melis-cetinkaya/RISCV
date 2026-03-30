--This Project is made by Kaan Yasar and Melis Cetinkaya

package size_and_subtyp is
    constant bus_width : natural := 32;
    constant instr_width : natural := bus_width;
    constant data_width : natural := bus_width;
    constant addr_width : natural := 16;
    constant byt_addr_width : natural := 18;
    constant byt_width : natural := 8;
    constant hlf_word_width : natural := 16;
    constant reg_addr_width : natural := 5;
    constant reg_data_width : natural :=32;
    constant opcode_width : natural := 7;
    constant func3_width : natural := 3;

    subtype instr_type is
        bit_vector(instr_width-1 downto 0);
    subtype data_type is
        bit_vector(data_width-1 downto 0);
    subtype byte_type is
        bit_vector(byt_width-1 downto 0);
    subtype hlf_word_type is
        bit_vector(hlf_word_width-1 downto 0);
    subtype addr_type is
        bit_vector(addr_width-1 downto 0);
    subtype byt_addr_type is
        bit_vector(byt_addr_width-1 downto 0);
    subtype reg_addr_type is
        bit_vector(reg_addr_width-1 downto 0);
    subtype opcode_type is
        bit_vector(opcode_width-1 downto 0);
    subtype func3_type is
        bit_vector(2 downto 0);
     subtype imm12_type is
        bit_vector(11 downto 0);

    type reg_type is array(integer range
        0 to 2**reg_addr_width-1) of data_type;
    type mem_type is array(integer range
        0 to 2**addr_width-1) of data_type;
    type labels is record
        lbl : string(1 to 50);
        addr: addr_type;
    end record labels;
    type lbl_list_type is array(integer range 0 to 100) of labels;
        
    --Opcodes
    constant code_nop : opcode_type     := "0000000";
    constant code_stop : opcode_type    := "0000001";
    constant code_load : opcode_type    := "0000011";
    constant code_store : opcode_type   := "0100011";
    constant code_imm : opcode_type     := "0010011";
    constant code_lui : opcode_type     := "0110111";
    constant code_auipc : opcode_type   := "0010111";
    constant code_reg2reg : opcode_type := "0110011";
    constant code_jal : opcode_type     := "1101111";
    constant code_jalr : opcode_type    := "1100111";
    constant code_branch : opcode_type  := "1100011";
    
    --Mnemonics
    constant mnemonic_nop : string := "NOP" ;
    constant mnemonic_stop : string := "STOP" ;
    constant mnemonic_LB : string := "LB" ;
    constant mnemonic_LBU : string := "LBU" ;
    constant mnemonic_LH : string := "LH" ;
    constant mnemonic_LHU : string := "LHU" ;
    constant mnemonic_LW : string := "LW" ;    
    constant mnemonic_SB : string := "SB" ;
    constant mnemonic_SH : string := "SH" ;
    constant mnemonic_SW : string := "SW" ; 
    constant mnemonic_ADD : string := "ADD" ;
    constant mnemonic_SUB : string := "SUB" ;
    constant mnemonic_XOR : string := "XOR";
    constant mnemonic_OR : string := "OR";
    constant mnemonic_AND : string := "AND" ;
    constant mnemonic_SLL : string := "SLL";
    constant mnemonic_SRL : string := "SRL";
    constant mnemonic_SRA : string := "SRA";
    constant mnemonic_SLT : string := "SLT";
    constant mnemonic_SLTU : string := "SLTU";  
    constant mnemonic_ADDI : string := "ADDI";
    constant mnemonic_XORI : string := "XORI";
    constant mnemonic_ORI : string := "ORI";
    constant mnemonic_ANDI : string := "ANDI";
    constant mnemonic_SLLI : string := "SLLI";
    constant mnemonic_SRLI : string := "SRLI";
    constant mnemonic_SRAI : string := "SRAI";
    constant mnemonic_SLTI : string := "SLTI";
    constant mnemonic_SLTIU : string := "SLTIU";
    constant mnemonic_LUI : string := "LUI";
    constant mnemonic_AUIPC : string := "AUIPC";
    constant mnemonic_JAL : string := "JAL";
    constant mnemonic_JALR : string := "JALR";
    constant mnemonic_BEQ : string := "BEQ" ;
    constant mnemonic_BNE : string := "BNE" ;
    constant mnemonic_BLT: string := "BLT" ;
    constant mnemonic_BLTU: string := "BLTU" ;
    constant mnemonic_BGE : string := "BGE" ;
    constant mnemonic_BGEU : string := "BGEU" ;

end size_and_subtyp;