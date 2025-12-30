LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

entity tsr is
	port( in_clk : in STD_LOGIC;
		in_selShift : in STD_LOGIC;
		in_selLoad : in STD_LOGIC;
		in_reset : in STD_LOGIC;
		in_load : in STD_LOGIC_VECTOR(7 downto 0);
		in_serial : in STD_LOGIC;
		out_serial : out STD_LOGIC
	);
end entity tsr;

architecture default of tsr is

	signal int_d : STD_LOGIC_VECTOR(7 downto 0);
	signal int_q : STD_LOGIC_VECTOR(7 downto 0);
	
	component enARdFF
		port( i_reset	: in	STD_LOGIC;
		i_d		: in	STD_LOGIC;
		i_enable	: in	STD_LOGIC;
		i_clock		: in	STD_LOGIC;
		o_q, o_qBar	: out	STD_LOGIC
		);
	end component;
	
	component muxFourToTwo
		port(
			i_0   : in  STD_LOGIC;
        i_1   : in  STD_LOGIC;
        i_2   : in  STD_LOGIC;
        i_3   : in  STD_LOGIC;
        sel   : in  STD_LOGIC_VECTOR(1 downto 0); -- sel(1) is MSB
        o_out : out STD_LOGIC
		);
	end component;
	
	begin
		
		mux0 : muxFourToTwo 
			port map(i_0 => int_q(0),
				i_1 => in_load(0),
				i_2 => in_serial,
				i_3 => int_q(0),
				sel => (in_selShift, in_selLoad), -- maybe swap
				o_out => int_d(0)
			);
			
		MUX_GENERATE : for i in 1 to 7 generate
			mux_i : muxFourToTwo
				port map(
				i_0 => int_q(i),
				i_1 => in_load(i),
				i_2 => int_q(i-1), 
				i_3 => int_q(i),
				sel => (in_selShift, in_selLoad),
				o_out => int_d(i)
				);
		end generate MUX_GENERATE;
		
		DFF_GENERATE : for i in 0 to 7 generate
			dFF_i : enARdFF
				port map( i_reset	=> in_reset,
					i_d => int_d(i),
					i_enable	=> '1',
					i_clock => in_clk,
					o_q => int_q(i),
					o_qBar => open
				);
		end generate DFF_GENERATE;
	
	out_serial <= int_q(7);
	end architecture;
	
	
	
	
	
	
	
	
	
	