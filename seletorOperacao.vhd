library ieee;
use ieee.std_logic_1164.all;

entity seletorOperacao is
    port(
        -- entradas --
        x, y, z : in std_logic;
        A : in std_logic_vector(5 downto 0);
        B : in std_logic_vector(5 downto 0);
        
        -- Saidas --
        Ai : out std_logic_vector(5 downto 0);
        Bi : out std_logic_vector(5 downto 0);
        cin : out std_logic
    );
end seletorOperacao;

architecture behav of seletorOperacao is
begin
    Ai(0) <= (A(0) and not(x)) or 
             ((x and not(y)) and ((A(0) and B(0)) or (z and (A(0) or B(0))))) or 
             ((x and y) and ((not(z) and (A(0) xor B(0))) or (z and not(A(0)))));
	
    Ai(1) <= (A(1) and not(x)) or 
             ((x and not(y)) and ((A(1) and B(1)) or (z and (A(1) or B(1))))) or 
             ((x and y) and ((not(z) and (A(1) xor B(1))) or (z and not(A(1)))));

    Ai(2) <= (A(2) and not(x)) or 
             ((x and not(y)) and ((A(2) and B(2)) or (z and (A(2) or B(2))))) or 
             ((x and y) and ((not(z) and (A(2) xor B(2))) or (z and not(A(2)))));
	
    Ai(3) <= (A(3) and not(x)) or 
             ((x and not(y)) and ((A(3) and B(3)) or (z and (A(3) or B(3))))) or 
             ((x and y) and ((not(z) and (A(3) xor B(3))) or (z and not(A(3)))));

    Ai(4) <= (A(4) and not(x)) or 
             ((x and not(y)) and ((A(4) and B(4)) or (z and (A(4) or B(4))))) or 
             ((x and y) and ((not(z) and (A(4) xor B(4))) or (z and not(A(4)))));
	
    Ai(5) <= (A(5) and not(x)) or 
             ((x and not(y)) and ((A(5) and B(5)) or (z and (A(5) or B(5))))) or 
             ((x and y) and ((not(z) and (A(5) xor B(5))) or (z and not(A(5)))));
	
	
	 Bi(0) <= (B(0) and not(x or y or z)) or (z and not(B(0) or x or y));
    
	 Bi(1) <= (B(1) and not(x or y or z)) or (z and not(B(1) or x or y));
    
	 Bi(2) <= (B(2) and not(x or y or z)) or (z and not(B(2) or x or y));
    
	 Bi(3) <= (B(3) and not(x or y or z)) or (z and not(B(3) or x or y));
    
	 Bi(4) <= (B(4) and not(x or y or z)) or (z and not(B(4) or x or y));
    
	 Bi(5) <= (B(5) and not(x or y or z)) or (z and not(B(5) or x or y));
	 
	 
	 cin <= (not(x or y) and z) or (not(x or z) and z);
end architecture behav;