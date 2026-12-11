library ieee;
use ieee.std_logic_1164.all;

entity calculadora is
    port(
      x , y, z: in std_logic;
		e : in std_logic;
		A :in std_logic_vector(5 downto 0);
		B : in std_logic_vector(5 downto 0);
		S : out std_logic_vector(5 downto 0) );
end calculadora;

architecture main of calculadora is
	signal AbarraSO_S : std_logic_vector(5 downto 0);
	signal BbarraSO_S : std_logic_vector(5 downto 0);
	signal CINbarraSO_S : std_logic;
	
	signal SbarraS_reg6 : std_logic_vector(5 downto 0);
	
	component seletorOperacao is 
		port(x, y, z : in std_logic;
			  A :in std_logic_vector(5 downto 0);
			  B : in std_logic_vector(5 downto 0);
			  Ai : out std_logic_vector(5 downto 0);
			  Bi : out std_logic_vector(5 downto 0);
			  cin : out  std_logic);
	end component seletorOperacao;
	
	component somador is 
		port(
			a :in std_logic_vector(5 downto 0);
			b : in std_logic_vector(5 downto 0);
			cin : in std_logic;
			s : out std_logic_vector(5 downto 0)
		);
	end component somador;
	
	begin
	SelOperacao : seletorOperacao  port map(x => x, y=> y, z=> z, A => A, B=> B, Ai => AbarraSO_S, Bi => BbarraSO_S, cin => CINbarraSO_S);
	Soma : somador port map(a => A, b=> B, cin=> CINbarraSO_S, s=> SbarraS_reg6);
	
end architecture main;
