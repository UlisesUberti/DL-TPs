-- Instanciacion de Disp 7 Seg
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Instant_Disp7Seg is 
	port(
		inputs : in std_logic_vector(3 downto 0); -- SW0 SW1 SW2 SW3
		segments : out std_logic_vector(7 downto 0); -- A B C D E F G P
		-- Genera un vector (6 5 4 3 2 1 0)
		cat_1 : out std_logic
		 );
end entity;

architecture rtl of Instant_Disp7Seg is
 
begin
	
	
end rtl; 