library ieee;
use ieee.std_logic_1164.all;

entity seletorOperacao is
    port(
			-- entradas --
        x, y, z : in bit;
		  A0 ,A1 ,A2 ,A3 ,A4 ,A5  : in bit;
		  B0 ,B1 ,B2 ,B3 ,B4 ,B5  : in bit;
        
		  -- Saidas --
		  Ai0 ,Ai1 ,Ai2 ,Ai3 ,Ai4 ,Ai5  : out bit;
		  Bi0 ,Bi1 ,Bi2 ,Bi3 ,Bi4 ,Bi5  : out bit;
		  cin : out  bit
    );
end seletorOperacao;

architecture behav of seletorOperacao is
begin
    cin <= A0;
end architecture behav;