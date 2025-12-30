LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY mux2to1_8bit IS
    PORT(
        sel   : IN  STD_LOGIC;                     -- select: 0 = d_in1, 1 = d_in2
        d_in1 : IN  STD_LOGIC_VECTOR(7 downto 0);  -- 8-bit input 0
        d_in2 : IN  STD_LOGIC_VECTOR(7 downto 0);  -- 8-bit input 1
        d_out : OUT STD_LOGIC_VECTOR(7 downto 0)   -- selected 8-bit output
    );
END mux2to1_8bit;

ARCHITECTURE structural OF mux2to1_8bit IS

    -- basic “AND/OR” style implementation
    SIGNAL not_sel  : STD_LOGIC;
    SIGNAL and1_vec : STD_LOGIC_VECTOR(7 downto 0);
    SIGNAL and2_vec : STD_LOGIC_VECTOR(7 downto 0);
    SIGNAL temp_out : STD_LOGIC_VECTOR(7 downto 0);

BEGIN
    -- invert select for first input path
    not_sel <= NOT sel;

    -- gate d_in1 with not_sel
    and1_vec(0) <= d_in1(0) AND not_sel;
    and1_vec(1) <= d_in1(1) AND not_sel;
    and1_vec(2) <= d_in1(2) AND not_sel;
    and1_vec(3) <= d_in1(3) AND not_sel;
    and1_vec(4) <= d_in1(4) AND not_sel;
    and1_vec(5) <= d_in1(5) AND not_sel;
    and1_vec(6) <= d_in1(6) AND not_sel;
    and1_vec(7) <= d_in1(7) AND not_sel;

    -- gate d_in2 with sel
    and2_vec(0) <= d_in2(0) AND sel;
    and2_vec(1) <= d_in2(1) AND sel;
    and2_vec(2) <= d_in2(2) AND sel;
    and2_vec(3) <= d_in2(3) AND sel;
    and2_vec(4) <= d_in2(4) AND sel;
    and2_vec(5) <= d_in2(5) AND sel;
    and2_vec(6) <= d_in2(6) AND sel;
    and2_vec(7) <= d_in2(7) AND sel;

    -- OR the two paths together bit by bit
    temp_out(0) <= and1_vec(0) OR and2_vec(0);
    temp_out(1) <= and1_vec(1) OR and2_vec(1);
    temp_out(2) <= and1_vec(2) OR and2_vec(2);
    temp_out(3) <= and1_vec(3) OR and2_vec(3);
    temp_out(4) <= and1_vec(4) OR and2_vec(4);
    temp_out(5) <= and1_vec(5) OR and2_vec(5);
    temp_out(6) <= and1_vec(6) OR and2_vec(6);
    temp_out(7) <= and1_vec(7) OR and2_vec(7);

    d_out <= temp_out;

END structural;
