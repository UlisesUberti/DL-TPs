library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Problema1 is 
	port
	(
	input : in std_logic_vector(2 downto 0);
	Z: out std_logic
	);
end Problema1;

architecture operation of Problema1 is 
-- Declaracion de "Alias" para reconocer las entradas del vector
alias A : std_logic is input(0);
alias B : std_logic is input(1);
alias C : std_logic is input(2);
-- Declaracion de señales intermedias 
signal D : std_logic;
signal E : std_logic;

begin
D <= A and B;
E <= A and C;
Z <= D or E;
end operation; 

