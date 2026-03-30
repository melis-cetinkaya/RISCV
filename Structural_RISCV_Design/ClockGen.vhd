library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ClockGen is
    generic( init_value : std_logic := '1';
    init_delay : time := 1 ns;
    T_high, T_low : time := 1 ns;
    T_active : time := 100 ns );
    port( clk : buffer std_logic:=init_value );
end ClockGen;

architecture dataflow of ClockGen is
    begin
    clk <= not init_value, init_value after init_delay
    when now = 0 ns else
    '1' after T_low
    when clk = '0' and now > 0 ns and now < T_active else
    '0' after T_high
    when clk = '1' and now > 0 ns and now < T_active else
    clk;
end dataflow;

-------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity PC_Gen is
    generic( init_value : std_logic := '1';
    init_delay : time := 1 ns;
    T_high, T_low : time := 2 ns;
    T_active : time := 100 ns );
    port( clk : buffer std_logic:=init_value );
end PC_Gen;

architecture dataflow of PC_Gen is
    begin
    clk <= not init_value, init_value after init_delay
    when now = 0 ns else
    '1' after T_low
    when clk = '0' and now > 0 ns and now < T_active else
    '0' after T_high
    when clk = '1' and now > 0 ns and now < T_active else
    clk;
end dataflow;