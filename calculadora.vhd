library ieee;
use ieee.std_logic_1164.all;

entity calculadora is
    port(
        --- bit de selecao da operacao ---
        x , y, z: in bit;
		  e : in bit;
        --- valores dos bits de a na operacao ---
        a0, a1, a2, a3, a4, a5 : in bit;
        
        --- valores dos bits de b na operacao ---
        b0, b1, b2, b3, b4, b5 : in bit;

        --- valores dos bits de s na operacao ---
        s0, s1, s2, s3, s4, s5: out bit
    );
end calculadora;

architecture main of calculadora is
	begin
	s0 <= b0;
end architecture main;
