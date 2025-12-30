LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

entity transmitterController is
	port( in_TDRE : in STD_LOGIC;
			in_counterDone : in STD_LOGIC;
			in_reset : in STD_LOGIC;
			in_clk : in STD_LOGIC;
			out_tsrShift : out STD_LOGIC;
			out_tsrLoad : out STD_LOGIC;
			out_counterEnable : out STD_LOGIC;
			out_sel : out STD_LOGIC_VECTOR(1 downto 0)
	);
end entity transmitterController;

architecture default of transmitterController is
	
	signal int_nY0, int_nY1, int_nY2, int_nY3, int_nY4 : std_logic;
	signal int_py0, int_py1, int_py2, int_py3, int_py4 : std_logic;
	signal int_notpy0, int_notpy1, int_notpy2, int_notpy3, int_notpy4 : std_logic;

	component enARdFF
		port(
		i_reset	: in	STD_LOGIC;
		i_d		: in	STD_LOGIC;
		i_enable	: in	STD_LOGIC;
		i_clock		: in	STD_LOGIC;
		o_q, o_qBar	: out	STD_LOGIC
		);
	end component;

begin

	y0 : enARdFF
	port map( i_reset => in_reset,
		i_d => int_nY0,
		i_enable => '1',
		i_clock => in_clk,
		o_q => int_py0,
		o_qBar => int_notpy0
	);
	 
	y1 : enARdFF
	port map( i_reset => in_reset,
		i_d => int_nY1,
		i_enable => '1',
		i_clock => in_clk,
		o_q => int_py1,
		o_qBar => int_notpy1
	);
	
	y2 : enARdFF
	port map( i_reset => in_reset,
		i_d => int_nY2,
		i_enable => '1',
		i_clock => in_clk,
		o_q => int_py2,
		o_qBar => int_notpy2
	);
	
	y3 : enARdFF
	port map( i_reset => in_reset,
		i_d => int_nY3,
		i_enable => '1',
		i_clock => in_clk,
		o_q => int_py3,
		o_qBar => int_notpy3
	);
	
	y4 : enARdFF
	port map( i_reset => in_reset,
		i_d => int_nY4,
		i_enable => '1',
		i_clock => in_clk,
		o_q => int_py4,
		o_qBar => int_notpy4
	);
	
	int_nY0 <= (not (int_py1 or int_py2 or int_py3 or int_py4)) or (int_py3 or (int_py0 and in_TDRE));
	int_nY1 <= int_py4;
	int_nY2 <= int_py1 or (int_py2 and not(in_counterDone));
	int_nY3 <= int_py2 and in_counterDone;
	int_nY4 <= int_py0;
	
	out_tsrShift <= int_py2;
	out_tsrLoad <= int_py4;
	out_counterEnable <= int_py2;
	out_sel(0) <= int_py1;
	out_sel(1) <= int_py3;

end architecture;
