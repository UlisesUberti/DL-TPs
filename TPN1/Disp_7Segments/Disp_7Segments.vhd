-- Display 7 segmentos
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Disp_7Segments is 
	port(
		inputs : in std_logic_vector(3 downto 0); -- SW0 SW1 SW2 SW3
		segments : out std_logic_vector(7 downto 0); -- A B C D E F G P
		-- Genera un vector (6 5 4 3 2 1 0)
		cat_1 : out std_logic
		 );
end entity;

architecture rtl of Disp_7Segments is
 
signal output : std_logic_vector(7 downto 0); 
begin
	cat_1 <= '1';  -- Catodo comun (Cyclone II)
	with inputs select 
	output <=  "11111100" when "0000", -- 0 
              "01100000" when "0001", -- 1
              "11011010" when "0010", -- 2
              "11110010" when "0011", -- 3
              "01100110" when "0100", -- 4
              "10110110" when "0101", -- 5
              "10111110" when "0110", -- 6
              "11100000" when "0111", -- 7
              "11111110" when "1000", -- 8
              "11110110" when "1001", -- 9
              "11101110" when "1010", -- a
              "00111110" when "1011", -- b
              "10011100" when "1100", -- c
              "01111010" when "1101", -- d
              "10011110" when "1110", -- e
              "10001110" when "1111", -- f				 
				  "00000000" when others; -- indefinido 
	-- Asigno al puerto de salida 
	segments <= output;
	
end rtl; 