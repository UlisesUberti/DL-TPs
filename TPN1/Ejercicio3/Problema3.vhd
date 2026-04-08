-- Problema 3
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Problema3 is 
	port(
		inputs : in std_logic_vector(3 downto 0); -- SW0 SW1 SW2 SW3
		segments : out std_logic_vector(6 downto 0); -- A B C D E F G 
		-- Genera un vector (6 5 4 3 2 1 0)
		cat_1 : out std_logic
		 );
end entity;

architecture rtl of Problema3 is
-- Declaro una bandera para prender luego los segmentos en funcion de si es true o false 
signal output : boolean; 
begin
	cat_1 <= '1';  -- Catodo comun 
	with inputs select 
	output <= true when "1001" | "1010" | "1100" | "0111" | "1011" |
							  "1110" | "1101" | "1111" ,    
				 false when others;
	segments <= "0111101" when output=true else "1110111" when output=false;
	
end rtl; 