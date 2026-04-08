library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Problema1_tb is 
end Problema1_tb;

architecture sim of Problema1_tb is 

    --Declaración del componente 
    component Problema1 
        port (
            input : in std_logic_vector(2 downto 0);
            Z     : out std_logic
        ); 
    end component;

    --Declaración de señales locales
    signal t_input : std_logic_vector(2 downto 0) := "000";
    signal t_Z     : std_logic;

    alias t_A : std_logic is t_input(0);
    alias t_B : std_logic is t_input(1);
    alias t_C : std_logic is t_input(2);

begin
    -- Mapeo de puertos
    UUT: Problema1 port map (
        input => t_input,
        Z     => t_Z
    );

    stim_proc: process
    begin 
        -- Caso 1: Todo en 0
        t_input <= "000";
        wait for 20 ns;

        -- Caso 2: Solo A=B=1
        t_A <= '1';
        t_B <= '1';
        t_C <= '0';
        wait for 20 ns;

        -- Caso 3: A=C=1
        t_A <= '1';
        t_B <= '0';
        t_C <= '1';
        wait for 20 ns;

        -- Caso 4: B=C=1
        t_input <= "110"; 
        wait for 20 ns;

        wait; 
    end process;
end sim;