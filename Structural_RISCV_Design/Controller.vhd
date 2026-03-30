----------------------------------------------------------------
--Project of Group 2
--Members:
--Kaan Yasar         kaan.yasar@tum.de
--Melis Cetinkaya    melis.cetinkaya@tum.de

--This File is written by Melis Cetinkaya

----------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Controller is 
    Port (clk, rst : in std_logic;
          Opcode : in std_logic_vector (6 downto 0);        
          PMEM_en, PC_en, RF_en, TMP_en, DMEM_en, active : out std_logic);
end entity;

architecture RTL of Controller is
    Type state is ( Instr_Fetch, Decode_Execute, Mem, RD, STOP, no_state1, no_state2, no_state3) ;
    Signal current_state, next_state : state ;

begin
    p1: process (Opcode, current_state)
        begin
            PMEM_en <= '0'; PC_en <= '0'; RF_en <= '0'; TMP_en <= '0'; DMEM_en <= '0'; Active <= '1' ;
            case current_state is
                when Instr_Fetch =>
                    -- Next state
                    next_state <= Decode_execute;
                    
                    -- Output
                    PMEM_en <= '1';
                    PC_en <= '0';
                    RF_en <= '0';
                    TMP_en <= '0';
                    DMEM_en <= '0';
                    Active <= '1';
                
                when Decode_Execute =>
                    -- Next state & Output according to the operation type
                      if Opcode = "0000000" then            -- No operation
                            -- Next state
                            next_state <= Instr_Fetch;
                            
                            -- Output
                            PMEM_en <= '0';    
                            PC_en <= '1';
                            RF_en <= '1';
                            TMP_en <= '0';
                            DMEM_en <= '0';
                            Active <= '1';
                            
                       elsif opcode = "0000001" then          -- Stop
                             -- Next state
                            next_state <= STOP;
                            
                            -- Output
                            PMEM_en <= '0';
                            PC_en <= '1';
                            RF_en <= '0';
                            TMP_en <= '0';
                            DMEM_en <= '0';
                            Active <= '0';
                        
                        elsif opcode = "0000011" then               -- Load
                            -- Next state
                            next_state <= Mem;
             
                                -- Output
                                PMEM_en <= '0';     
                                PC_en <= '1';
                                RF_en <= '0';                       
                                TMP_en <= '1';
                                DMEM_en <= '0';
                                Active <= '1';
                            
                        elsif opcode = "0100011" then               -- Store
                            -- Next state
                            next_state <= Mem;
                                -- Output
                                PMEM_en <= '0';     
                                PC_en <= '1';
                                RF_en <= '0';                     
                                TMP_en <= '1';
                                DMEM_en <= '0';
                                Active <= '1';
                           
                            
                         elsif opcode = "0010011" then          -- Reg & Imm Operations
                            -- Next state
                            next_state <= Instr_Fetch;
                            
                            -- Output
                            PMEM_en <= '0';     
                            PC_en <= '1';
                            RF_en <= '1';
                            TMP_en <= '0';
                            DMEM_en <= '0';
                            Active <= '1';
                         
                        elsif opcode = "0110111" then           -- Load Upper to Immediate PC
                            -- Next state
                            next_state <= Instr_Fetch;                         
                         
                            -- Output
                            PMEM_en <= '0';     
                            PC_en <= '1';
                            RF_en <= '1';
                            TMP_en <= '0';
                            DMEM_en <= '0';
                            Active <= '1';
                            
                        elsif opcode = "0010111" then              -- Add Upper Immediate to PC
                            -- Next state
                            next_state <= Instr_Fetch;                         
                         
                            -- Output
                            PMEM_en <= '0';     
                            PC_en <= '1';
                            RF_en <= '1';
                            TMP_en <= '0';
                            DMEM_en <= '0';
                            Active <= '1';
                         
                       elsif opcode = "0110011" then                 -- Reg & reg Operations                          
                            -- Next state
                            next_state <= Instr_Fetch;                         
                         
                            -- Output
                            PMEM_en <= '0';     
                            PC_en <= '1';
                            RF_en <= '1';
                            TMP_en <= '0';
                            DMEM_en <= '0';
                            Active <= '1';
                            
                       elsif opcode = "1101111" then                        -- Jump and Link
                            -- Next state
                            next_state <= Instr_Fetch;                         
                         
                            -- Output
                            PMEM_en <= '0';     
                            PC_en <= '1';
                            RF_en <= '1';
                            TMP_en <= '0';
                            DMEM_en <= '0';
                            Active <= '1';                    
                       
                       elsif opcode = "1100111" then                    -- Jump and Link Register
                            -- Next state
                            next_state <= Instr_Fetch;                         
                         
                            -- Output
                            PMEM_en <= '0';     
                            PC_en <= '1';
                            RF_en <= '1';
                            TMP_en <= '0';
                            DMEM_en <= '0';
                            Active <= '1'; 
                       
                       elsif opcode = "1100011" then                    -- Branch
                            -- Next state
                            next_state <= Instr_Fetch;                         
                         
                            -- Output
                            PMEM_en <= '0';     
                            PC_en <= '1';
                            RF_en <= '0';
                            TMP_en <= '0';
                            DMEM_en <= '0';
                            Active <= '1'; 
          
                   end if;
                    
                when Mem =>
                     -- Next state according to the Load or Store
                     if Opcode = "0000011" then                 -- Load
                            -- Next state
                            next_state <= RD;
                     else                                       -- Store
                            -- Next state
                            next_state <= Instr_Fetch;
                     end if;      
                            -- Output
                            PMEM_en <= '0';     
                            PC_en <= '0';
                            RF_en <= '0';
                            TMP_en <= '0';
                            DMEM_en <= '1';
                            Active <= '1';                                
                when RD =>
                            -- Next state
                            next_state <= Instr_Fetch;
                    
                            -- Output
                            PMEM_en <= '0';     
                            PC_en <= '0';
                            RF_en <= '1';
                            TMP_en <= '0';
                            DMEM_en <= '0';
                            Active <= '1'; 
                
                when STOP =>
                    -- Next state 
                    next_state <= STOP;
                    
                    --Output
                    PMEM_en <= '0';
                    PC_en <= '0';
                    RF_en <= '0';
                    TMP_en <= '0';
                    DMEM_en <= '0';
                    Active <= '0' ;
               when others =>   
                next_state <= Instr_Fetch;      
            end case;
        end process p1;
    
    p2: process(clk)
        begin
            if clk = '1' and clk'event then
                if rst = '1' then
                    current_state <= Instr_Fetch;
                else
                    current_state <= next_state ;
                end if;
            end if;
        end process p2;
        
end RTL;