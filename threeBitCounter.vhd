LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

entity threeBitCounter is
	port(in_clk : in STD_LOGIC;
		in_counterEnable : in STD_LOGIC;
		in_counterReset : in STD_LOGIC;
		out_counterDone : out STD_LOGIC
		
	);
end entity threeBitCounter;

architecture default of threeBitCounter is
	signal int_q : STD_LOGIC_VECTOR(2 downto 0);
	
	signal int_d : STD_LOGIC_VECTOR(2 downto 0);
	
	component enARdFF
		port(
		i_reset	: IN	STD_LOGIC;
		i_d		: IN	STD_LOGIC;
		i_enable	: IN	STD_LOGIC;
		i_clock		: IN	STD_LOGIC;
		o_q, o_qBar	: OUT	STD_LOGIC
		);
	end component;
	
	begin
	
	dff0 : enARdFF
	port map( i_reset	=> in_counterReset,
		i_d => int_d(0),
		i_enable	=> in_counterEnable,
		i_clock	=> in_clk,
		o_q => int_q(0),
		o_qBar => open
	);
	
	dff1 : enARdFF
	port map( i_reset	=> in_counterReset,
		i_d => int_d(1),
		i_enable	=> in_counterEnable,
		i_clock	=> in_clk,
		o_q => int_q(1),
		o_qBar => open
	);

	dff2 : enARdFF
	port map( i_reset	=> in_counterReset,
		i_d => int_d(2),
		i_enable	=> in_counterEnable,
		i_clock	=> in_clk,
		o_q => int_q(2),
		o_qBar => open
	);
	
	int_d(0) <= not int_q(0);
	int_d(1) <= int_q(1) XOR int_q(0);
	int_d(2) <= int_q(2) XOR (int_q(0) and int_q(1));
	
	out_counterDone <= int_q(2) and int_q(1) and int_q(0);
end architecture default;