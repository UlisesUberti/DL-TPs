-- Quartus II VHDL Template
-- Counter

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Problema2 is
	-- Input CLK 50MHZ, Reset , Count_Max 
	-- Out CLK 
	generic( MAX_COUNT : integer := 50000000 );
	port
	(
		clk_50Mhz		 : in std_logic;
		reset		: in std_logic;
		clk_out		  : out std_logic
	);

end entity;

architecture rtl of Problema2 is
begin

	process (clk_50Mhz,reset) is 
	variable   cnt		   : integer range 0 to MAX_COUNT;
	begin
		if (rising_edge(clk_50Mhz)) then cnt := cnt + 1;
		   if (cnt < (MAX_COUNT/2)) then clk_out <= '0';
			elsif (cnt < MAX_COUNT) then clk_out <= '1';
			elsif cnt = MAX_COUNT then cnt := 0; clk_out<='0';	
			end if;
		elsif reset = '0' then cnt :=0;
		end if;
		
	end process;

end rtl;

