LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

entity uart_fsm is
	port( in_clk : in STD_LOGIC;
		in_reset : in STD_LOGIC;
		in_state : in STD_LOGIC_VECTOR(1 downto 0);
		in_changeDetected : STD_LOGIC;
		out_sel : out STD_LOGIC_VECTOR(2 downto 0)
	);
end entity uart_fsm;

architecture default of uart_fsm is
	
	signal int_d : STD_LOGIC_VECTOR(9 downto 0);
	signal int_y : STD_LOGIC_VECTOR(9 downto 0);
	
	component enARdFF
		port( i_reset	: IN	STD_LOGIC;
		i_d		: IN	STD_LOGIC;
		i_enable	: IN	STD_LOGIC;
		i_clock		: IN	STD_LOGIC;
		o_q, o_qBar	: OUT	STD_LOGIC
		);
	end component;
	
	begin
	
		dFF_0 : enARdFF
		port map( i_reset => in_reset,
			i_d => int_d(0),
			i_enable => '1',
			i_clock => in_clk,
			o_q => int_y(0),
			o_q => open
		);
		
		dFF_1 : enARdFF
		port map( i_reset => in_reset,
			i_d => int_d(1),
			i_enable => '1',
			i_clock => in_clk,
			o_q => int_y(1),
			o_q => open
		);
		
		dFF_2 : enARdFF
		port map( i_reset => in_reset,
			i_d => int_d(2),
			i_enable => '1',
			i_clock => in_clk,
			o_q => int_y(2),
			o_q => open
		);
		
		dFF_3 : enARdFF
		port map( i_reset => in_reset,
			i_d => int_d(3),
			i_enable => '1',
			i_clock => in_clk,
			o_q => int_y(3),
			o_q => open
		);
		
		dFF_4 : enARdFF
		port map( i_reset => in_reset,
			i_d => int_d(4),
			i_enable => '1',
			i_clock => in_clk,
			o_q => int_y(4),
			o_q => open
		);
		
		dFF_5 : enARdFF
		port map( i_reset => in_reset,
			i_d => int_d(5),
			i_enable => '1',
			i_clock => in_clk,
			o_q => int_y(5),
			o_q => open
		);
		
		dFF_6 : enARdFF
		port map( i_reset => in_reset,
			i_d => int_d(6),
			i_enable => '1',
			i_clock => in_clk,
			o_q => int_y(6),
			o_q => open
		);
		
		dFF_7 : enARdFF
		port map( i_reset => in_reset,
			i_d => int_d(7),
			i_enable => '1',
			i_clock => in_clk,
			o_q => int_y(7),
			o_q => open
		);
		
		dFF_8 : enARdFF
		port map( i_reset => in_reset,
			i_d => int_d(8),
			i_enable => '1',
			i_clock => in_clk,
			o_q => int_y(8),
			o_q => open
		);
		
		dFF_9 : enARdFF
		port map( i_reset => in_reset,
			i_d => int_d(9),
			i_enable => '1',
			i_clock => in_clk,
			o_q => int_y(9),
			o_q => open
		);
		
		int_d(0) <= (int_y(0) and not(in_changeDetected)) or int_y(6) or int_y(7) or int_y(8) or not(int_y(0) or int_y(1) or int_y(2) or int_y(3) or int_y(4) or int_y(5) or int_y(6) or int_y(7) or int_y(8) or int_y(9));
		int_d(1) <= int_y(0) and in_changeDetected;
		int_d(2) <= int_y(1) and not(in_state(1)) and not(in_state(0));
		int_d(3) <= int_y(1) and not(in_state(1)) and in_state(0);
		int_d(4) <= int_y(1) and in_state(1);
		int_d(5) <= int_y(9);
		int_d(6) <= int_y(5) and in_state(1) and not(in_state(0));
		int_d(7) <= int_y(5) and in_state(1) and in_state(0);
		int_d(8) <= int_y(5) and not(in_state(1));
		int_d(9) <= int_y(2) or int_y(3) or int_y(4);
		
		out_sel(2) <= int_y(4) or int_y(5) or int_y(8) or int_y(9);
		out_sel(1) <= int_y(2) or int_y(3) or int_y(5) or int_y(6) or int_y(7);
		out_sel(0) <= int_y(1) or int_y(3) or int_y(7) or int_y(9);
		
	end architecture default;
		
		