--This Project is made by Kaan Yasar and Melis Cetinkaya

use WORK.size_and_subtyp.all;
use WORK.auxiliary.all;

package instructions is
    -- Register Immediate Instructions (written by Melis Cetinkaya)
    procedure imm(
        variable Reg : inout reg_type;
        constant rd : in reg_addr_type;
        constant rs1 : in reg_addr_type;
        constant imm12 : in imm12_type;
        constant Func3 : in func3_type);
        
    -- Load upper immediate (written by Melis Cetinkaya)
    procedure lui(
        variable Reg : inout reg_type;
        constant rd : in reg_addr_type;
        constant uimm : in bit_vector(19 downto 0));
        
    -- Add upper immediate to PC (written by Kaan Yasar)
    procedure auipc(
        variable Reg : inout reg_type;
        constant rd : in reg_addr_type;
        constant pc : in addr_type;
        constant uimm : in bit_vector(19 downto 0));
        
     -- Register to Register Instructions (written by Melis Cetinkaya)
     procedure reg2reg (
        variable Reg: inout reg_type;
        constant rd : in reg_addr_type;
        constant rs1 : in reg_addr_type;
        constant rs2 : in reg_addr_type;
        constant Func3 : in func3_type;
        constant Func7 : in opcode_type);
        
     -- Jump and Link (written by Kaan Yasar)
     procedure jal (
        variable Reg: inout reg_type;
        constant rd : in reg_addr_type;
        variable pc : inout addr_type;
        constant ofs : in bit_vector(19 downto 0));      
      
     -- Jump and Link Register (written by Kaan Yasar)  
     procedure jalr (
        variable Reg: inout reg_type;
        constant rd : in reg_addr_type;
        constant rs1 : in reg_addr_type;
        variable pc : inout addr_type;
        constant Func3 : in func3_type;
        constant ofs : in bit_vector(11 downto 0));
    
    -- Branch Instructions (written by Kaan Yasar)    
    procedure branch (
        variable Reg: inout reg_type;
        constant rs1 : in reg_addr_type;
        constant rs2 : in reg_addr_type;
        variable pc : inout addr_type;
        constant imm2: in reg_addr_type;
        constant Func3 : in func3_type;
        constant imm1: in opcode_type);
        
end instructions;

package body instructions is
    
    -- Register Immediate Instructions
    procedure imm(
        variable Reg : inout reg_type;
        constant rd : in reg_addr_type;
        constant rs1 : in reg_addr_type;
        constant imm12 : in imm12_type;
        constant Func3 : in func3_type) is
    begin
        case Func3 is
        -- Add Immediate (ADDI)
        when "000" => 
        if bit_vector2int_signed(imm12)/2 + 
                    bit_vector2int_signed(Reg(bit_vector2int(rs1)))/2 > 2**30 then
        Reg(bit_vector2int(rd)):= int2bit_vector_signed(                                          
                    (bit_vector2int_signed(imm12) - (2**30 - 1 + 2**30) + 
                    bit_vector2int_signed(Reg(bit_vector2int(rs1)))),
                    32);
        elsif bit_vector2int_signed(imm12)/2 + 
                    bit_vector2int_signed(Reg(bit_vector2int(rs1)))/2 < -(2**30) then
        Reg(bit_vector2int(rd)):= int2bit_vector_signed(                                          
                    (bit_vector2int_signed(imm12) + (2**30 - 1 + 2**30) + 
                    bit_vector2int_signed(Reg(bit_vector2int(rs1)))),
                    32);
        else
        Reg(bit_vector2int(rd)):= int2bit_vector_signed(                                          
                    (bit_vector2int_signed(imm12) + 
                    bit_vector2int_signed(Reg(bit_vector2int(rs1)))),
                    32);
        end if;
        
        -- Set less than immediate signed (SLTI)
        when "010" => if bit_vector2int_signed(Reg(bit_vector2int(rs1))) < bit_vector2int_signed(imm12) then   
                        Reg(bit_vector2int(rd)):= int2bit_vector(1, 32);
                      else Reg(bit_vector2int(rd)):= int2bit_vector(0, 32);
                      end if;
        
        -- Set less than immediate unsigned (SLTI[U])
        when "011" => if bit_vector2int(Reg(bit_vector2int(rs1))) < bit_vector2int(imm12) then                  
                        Reg(bit_vector2int(rd)):= int2bit_vector(1, 32);
                      else Reg(bit_vector2int(rd)):= int2bit_vector(0, 32);
                      end if;
        
        -- XOR with Immediate
        when "100" => Reg(bit_vector2int(rd)):= bv32_extend(imm12,'1') XOR 
                                                Reg(bit_vector2int(rs1));             
        
        -- OR with Immediate
        when "110" => Reg(bit_vector2int(rd)):= bv32_extend(imm12,'1') OR 
                                                Reg(bit_vector2int(rs1));             
        
        -- AND with Immmediate
        when "111" => Reg(bit_vector2int(rd)):= bv32_extend(imm12,'1') AND 
                                                Reg(bit_vector2int(rs1));            
        
        -- Shift Logical Left Immmediate
        when "001" => 
                Reg(bit_vector2int(rd))(31 downto bit_vector2int(imm12(4 downto 0))):= Reg(bit_vector2int(rd))(31 - bit_vector2int(imm12(4 downto 0)) downto 0);
                Reg(bit_vector2int(rd))(bit_vector2int(imm12(4 downto 0))-1 downto 0):= (others => '0');                                                                              
        
        -- Shift Logical Right Immmediate
        when "101" => if imm12(10)='0'then
                        Reg(bit_vector2int(rd))(31 - bit_vector2int(imm12(4 downto 0)) downto 0) := Reg(bit_vector2int(rd))(31 downto bit_vector2int(imm12(4 downto 0)));
                        Reg(bit_vector2int(rd))(31 downto 31 - bit_vector2int(imm12(4 downto 0))) := (others => '0');                                                                               
                      
                      -- Shift Arithmetic Right Immmediate
                      else                                          
                        Reg(bit_vector2int(rd))(31 - bit_vector2int(imm12(4 downto 0)) downto 0) := Reg(bit_vector2int(rd))(31 downto bit_vector2int(imm12(4 downto 0)));
                        Reg(bit_vector2int(rd))(31 downto 31 - bit_vector2int(imm12(4 downto 0))) := (others => Reg(bit_vector2int(rd))(31 - bit_vector2int(imm12(4 downto 0))));                                                                                  --
                      end if;
        when others => null;
        end case;
    end imm;
    
    
    -- Load upper immediate
    procedure lui(
        variable Reg : inout reg_type;
        constant rd : in reg_addr_type;
        constant uimm : in bit_vector(19 downto 0))is
    begin
        Reg(bit_vector2int(rd))(31 downto 12) := uimm;
        Reg(bit_vector2int(rd))(11 downto 0) := X"000";  
    end lui;
    
    
    -- Add upper Immediate to PC
    procedure auipc(
        variable Reg : inout reg_type;
        constant rd : in reg_addr_type;
        constant pc : in addr_type;
        constant uimm : in bit_vector(19 downto 0)) is
        variable ofs : bit_vector(31 downto 0);
    begin
        ofs(11 downto 0)    := X"000";
        ofs(31 downto 12)   := uimm;
        Reg(bit_vector2int(rd)) := int2bit_vector(
        bit_vector2int_signed(ofs) + bit_vector2int(pc)*4,
        32);
    end auipc;
    
    
     -- Register to Register Instructions
     procedure reg2reg (
        variable Reg: inout reg_type;
        constant rd : in reg_addr_type;
        constant rs1 : in reg_addr_type;
        constant rs2 : in reg_addr_type;
        constant Func3 : in func3_type;
        constant Func7 : in opcode_type) is 
     begin
        case Func3 is
            when "000" => 
            --Add Register to Register
            if Func7(5)='0'then
            if bit_vector2int_signed(Reg(bit_vector2int(rs2)))/2 + 
                        bit_vector2int_signed(Reg(bit_vector2int(rs1)))/2 > 2**30 then
            Reg(bit_vector2int(rd)):= int2bit_vector_signed(                                          
                        bit_vector2int_signed(Reg(bit_vector2int(rs2))) - (2**30 - 1 + 2**30) + 
                        bit_vector2int_signed(Reg(bit_vector2int(rs1))),
                        32);
            elsif bit_vector2int_signed(Reg(bit_vector2int(rs2)))/2 + 
                        bit_vector2int_signed(Reg(bit_vector2int(rs1)))/2 < -2**30 then
            Reg(bit_vector2int(rd)):= int2bit_vector_signed(                                          
                        (bit_vector2int_signed(Reg(bit_vector2int(rs2))) + (2**30 - 1 + 2**30) + 
                        bit_vector2int_signed(Reg(bit_vector2int(rs1)))),
                        32);
            else
            Reg(bit_vector2int(rd)):= int2bit_vector_signed(                                          
                        bit_vector2int_signed(Reg(bit_vector2int(rs2))) + 
                        bit_vector2int_signed(Reg(bit_vector2int(rs1))),
                        32);
            end if;
            
            -- Sub Register from Register
            else
            if -bit_vector2int_signed(Reg(bit_vector2int(rs2)))/2 + 
                        bit_vector2int_signed(Reg(bit_vector2int(rs1)))/2 > 2**30 then
            Reg(bit_vector2int(rd)):= int2bit_vector_signed(                                          
                        -bit_vector2int_signed(Reg(bit_vector2int(rs2))) - (2**30 - 1 + 2**30) + 
                        bit_vector2int_signed(Reg(bit_vector2int(rs1))),
                        32);
            elsif -bit_vector2int_signed(Reg(bit_vector2int(rs2)))/2 + 
                        bit_vector2int_signed(Reg(bit_vector2int(rs1)))/2 < -2**30 then
            Reg(bit_vector2int(rd)):= int2bit_vector_signed(                                          
                        -bit_vector2int_signed(Reg(bit_vector2int(rs2))) + (2**30 - 1 + 2**30) + 
                        bit_vector2int_signed(Reg(bit_vector2int(rs1))),
                        32);
            else
            Reg(bit_vector2int(rd)):= int2bit_vector_signed(                                          
                        -bit_vector2int_signed(Reg(bit_vector2int(rs2))) + 
                        bit_vector2int_signed(Reg(bit_vector2int(rs1))),
                        32);
            end if;
            end if;
            
            -- XOR Register with Register
            when "100" => Reg(bit_vector2int(rd)):= Reg(bit_vector2int(rs2)) XOR 
                                                Reg(bit_vector2int(rs1));
            
            -- OR Register with Register
            when "110" => Reg(bit_vector2int(rd)):= Reg(bit_vector2int(rs2)) OR 
                                                Reg(bit_vector2int(rs1));
            
            -- AND Register with Register
            when "111" => Reg(bit_vector2int(rd)):= Reg(bit_vector2int(rs2)) AND 
                                                Reg(bit_vector2int(rs1));
            
            -- Shift Logical Left
            when "001" =>  
                Reg(bit_vector2int(rd))(31 downto bit_vector2int(Reg(bit_vector2int(rs2))(4 downto 0))):= Reg(bit_vector2int(rs1))(31 - bit_vector2int(Reg(bit_vector2int(rs2))(4 downto 0)) downto 0);
                Reg(bit_vector2int(rd))(bit_vector2int(Reg(bit_vector2int(rs2))(4 downto 0))-1 downto 0):= (others => '0');                                                                              
                                                                                                     
            -- Shift Logical Right
            when "101" => if Func7(5)='0'then
                            Reg(bit_vector2int(rd))(31 - bit_vector2int(Reg(bit_vector2int(rs2))(4 downto 0)) downto 0) := Reg(bit_vector2int(rs1))(31 downto bit_vector2int(Reg(bit_vector2int(rs2))(4 downto 0)));
                            Reg(bit_vector2int(rd))(31 downto 31 - bit_vector2int(Reg(bit_vector2int(rs2))(4 downto 0))) := (others => '0');                                                                                   
                      
            -- Shift Arithmetic Right
                          else                                         
                            Reg(bit_vector2int(rd))(31 - bit_vector2int(Reg(bit_vector2int(rs2))(4 downto 0)) downto 0) := Reg(bit_vector2int(rs1))(31 downto bit_vector2int(Reg(bit_vector2int(rs2))(4 downto 0)));
                            Reg(bit_vector2int(rd))(31 downto 31 - bit_vector2int(Reg(bit_vector2int(rs2))(4 downto 0))) := (others => Reg(bit_vector2int(rs1))(31 - bit_vector2int(Reg(bit_vector2int(rs2))(4 downto 0))));                                                                                   --
                          end if;
            -- Set less than signed (SLT)
            when "010" => if bit_vector2int_signed(Reg(bit_vector2int(rs1))) < bit_vector2int_signed(Reg(bit_vector2int(rs2))) then   
                            Reg(bit_vector2int(rd)):= int2bit_vector(1, 32);
                          else Reg(bit_vector2int(rd)):= int2bit_vector(0, 32);
                          end if;
        
            -- Set less than unsigned (SLT[U])
            when "011" => if bit_vector2int(Reg(bit_vector2int(rs1))) < bit_vector2int(Reg(bit_vector2int(rs2))) then                  
                            Reg(bit_vector2int(rd)):= int2bit_vector(1, 32);
                          else Reg(bit_vector2int(rd)):= int2bit_vector(0, 32);
                          end if;
        when others => null;  
        end case;
     end reg2reg;
     
     procedure jal (
        variable Reg: inout reg_type;
        constant rd : in reg_addr_type;
        variable pc : inout addr_type;
        constant ofs : in bit_vector(19 downto 0)) is
        
        variable offset : bit_vector(20 downto 0);
     begin
     offset(0) := '0';
     offset(20) := ofs(19);
     offset(10 downto 1) := ofs(18 downto 9);
     offset(11) := ofs(8);
     offset(19 downto 12) := ofs(7 downto 0);
     Reg(bit_vector2int(rd)):= int2bit_vector(
     (bit_vector2int(pc)*4) mod 2**byt_addr_width,
     32);
     pc := int2bit_vector(
     ((bit_vector2int(pc)*4 + bit_vector2int_signed(offset)) mod 2**byt_addr_width) / 4,
     16);
     end jal;
     
     procedure jalr (
        variable Reg: inout reg_type;
        constant rd : in reg_addr_type;
        constant rs1 : in reg_addr_type;
        variable pc : inout addr_type;
        constant Func3 : in func3_type;
        constant ofs : in bit_vector(11 downto 0))is
     begin
     assert Func3 = "000";
     Reg(bit_vector2int(rd)):= int2bit_vector(
     (bit_vector2int(pc)*4) mod 2**byt_addr_width,
     32);
     pc := int2bit_vector(
     ((bit_vector2int_signed(Reg(bit_vector2int_signed(rs1))) + bit_vector2int_signed(ofs) + (bit_vector2int(pc)*4) - 4) mod 2**byt_addr_width) / 4,
     16);
     end jalr;
     
     procedure branch (
        variable Reg: inout reg_type;
        constant rs1 : in reg_addr_type;
        constant rs2 : in reg_addr_type;
        variable pc : inout addr_type;
        constant imm2: in reg_addr_type;
        constant Func3 : in func3_type;
        constant imm1: in opcode_type)is
        variable ofs : bit_vector(12 downto 0);
        begin
        ofs(0) := '0';
        ofs(12) := imm1(6);
        ofs(10 downto 5) := imm1(5 downto 0);
        ofs(11) := imm2(0);
        ofs(4 downto 1) := imm2(4 downto 1);
        
            case Func3 is
                -- Branch Equal
                when "000" => if Reg(bit_vector2int(rs1)) = Reg(bit_vector2int(rs2))then
                                pc := int2bit_vector(
                                        ((bit_vector2int(pc)*4 + bit_vector2int_signed(ofs)) mod 2**byt_addr_width) / 4,
                                        16);
                              end if;
                 
                 -- Branch Unequal
                when "001" => if Reg(bit_vector2int(rs1)) /= Reg(bit_vector2int(rs2))then
                                pc := int2bit_vector(
                                        ((bit_vector2int(pc)*4 + bit_vector2int_signed(ofs)) mod 2**byt_addr_width) / 4,
                                        16);
                              end if; 
                 
                 -- Branch Less Than
                when "100" => if bit_vector2int_signed(Reg(bit_vector2int(rs1))) < bit_vector2int_signed(Reg(bit_vector2int(rs2)))then
                                pc := int2bit_vector(
                                        ((bit_vector2int(pc)*4 + bit_vector2int_signed(ofs)) mod 2**byt_addr_width) / 4,
                                        16);
                              end if; 
                   
                -- Branch Greater Equal
                when "101" => if bit_vector2int_signed(Reg(bit_vector2int(rs1))) >= bit_vector2int_signed(Reg(bit_vector2int(rs2)))then
                                pc := int2bit_vector(
                                        ((bit_vector2int(pc)*4 + bit_vector2int_signed(ofs)) mod 2**byt_addr_width) / 4,
                                        16);
                              end if; 
                
                -- Branch Less Than Unsigned
                when "110" => if bit_vector2int(Reg(bit_vector2int(rs1))) < bit_vector2int(Reg(bit_vector2int(rs2)))then
                                pc := int2bit_vector(
                                        ((bit_vector2int(pc)*4 + bit_vector2int_signed(ofs)) mod 2**byt_addr_width) / 4,
                                        16);
                              end if; 
                   
                -- Branch Greater Equal Unsigned
                when "111" => if bit_vector2int(Reg(bit_vector2int(rs1))) >= bit_vector2int(Reg(bit_vector2int(rs2)))then
                                pc := int2bit_vector(
                                        ((bit_vector2int(pc)*4 + bit_vector2int_signed(ofs)) mod 2**byt_addr_width) / 4,
                                        16);
                              end if;
                when others => null;      
            end case; 
        end branch;
      
end instructions;