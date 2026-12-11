library ieee;
use ieee.std_logic_1164.all;

entity calculadora is
    port(
      x , y, z: in std_logic;
		e : in std_logic;
		clk : in std_logic;
		cini : out std_logic; 
		A :in std_logic_vector(5 downto 0);
		B : in std_logic_vector(5 downto 0);
		--Bn : out std_logic_vector(5 downto 0);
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
			s : out std_logic_vector(5 downto 0));
	end component somador;
	
	component reg6 is 
		port(clk : in std_logic;
			  ld : in std_logic;
			  d :in std_logic_vector (5 downto 0);
		     q : out std_logic_vector (5 downto 0) );
	end component reg6;
	
	begin
	SelOperacao : seletorOperacao  port map(x => x, y=> y, z=> z, A => A, B=> B, Ai => AbarraSO_S, Bi => BbarraSO_S, cin => CINbarraSO_S);
	Soma : somador port map(a => AbarraSO_S, b=> BbarraSO_S, cin=> CINbarraSO_S, s=> SbarraS_reg6);
	registrador : reg6 port map(clk => clk, ld => e, d => SbarraS_reg6, q => S);
	
end architecture main;
