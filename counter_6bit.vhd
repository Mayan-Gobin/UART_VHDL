-- counter_6bit.vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity counter_6bit is
    Port (
        CLK      : in  STD_LOGIC;
        i_enable : in  STD_LOGIC;                 -- global enable for counting
        i_hold   : in  STD_LOGIC;                 -- '1' = hold current value
        i_reset  : in  STD_LOGIC;                 -- async reset for all FFs
        COUNT    : out STD_LOGIC_VECTOR (5 downto 0)
    );
end counter_6bit;

architecture Structural of counter_6bit is

    component d_FF
        Port (
            i_d     : in  STD_LOGIC;
            i_en    : in  STD_LOGIC;
            i_reset : in  STD_LOGIC;
            i_clock : in  STD_LOGIC;
            o_q     : out STD_LOGIC;
            o_qBar  : out STD_LOGIC
        );
    end component;

    component mux2to1_6bit
        Port (
            sel   : in  STD_LOGIC;                     -- select between inputs
            d_in1 : in  STD_LOGIC_VECTOR(5 downto 0);  -- input 0
            d_in2 : in  STD_LOGIC_VECTOR(5 downto 0);  -- input 1
            d_out : out STD_LOGIC_VECTOR(5 downto 0)
        );
    end component;

    -- cnt_q  : current count value
    -- inc_q  : cnt_q + 1 (combinational)
    -- next_q : value fed back to the flip-flops (after hold mux)
    signal cnt_q, inc_q, next_q : STD_LOGIC_VECTOR(5 downto 0);

begin
    -- 6 flip-flops holding the counter state
    FF0: d_FF 
        port map (
            i_d     => next_q(0),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(0),
            o_qBar  => open
        );

    FF1: d_FF 
        port map (
            i_d     => next_q(1),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(1),
            o_qBar  => open
        );

    FF2: d_FF 
        port map (
            i_d     => next_q(2),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(2),
            o_qBar  => open
        );

    FF3: d_FF 
        port map (
            i_d     => next_q(3),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(3),
            o_qBar  => open
        );

    FF4: d_FF 
        port map (
            i_d     => next_q(4),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(4),
            o_qBar  => open
        );

    FF5: d_FF 
        port map (
            i_d     => next_q(5),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(5),
            o_qBar  => open
        );

    -- Combinational incrementer: inc_q = cnt_q + 1 (same logic as original)
    inc_q(0) <= not cnt_q(0);-- counter_6bit.vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity counter_6bit is
    Port (
        CLK      : in  STD_LOGIC;
        i_enable : in  STD_LOGIC;                 -- global enable for counting
        i_hold   : in  STD_LOGIC;                 -- '1' = hold current value
        i_reset  : in  STD_LOGIC;                 -- async reset for all FFs
        COUNT    : out STD_LOGIC_VECTOR (5 downto 0)
    );
end counter_6bit;

architecture Structural of counter_6bit is

    component d_FF
        Port (
            i_d     : in  STD_LOGIC;
            i_en    : in  STD_LOGIC;
            i_reset : in  STD_LOGIC;
            i_clock : in  STD_LOGIC;
            o_q     : out STD_LOGIC;
            o_qBar  : out STD_LOGIC
        );
    end component;

    component mux2to1_6bit
        Port (
            sel   : in  STD_LOGIC;                     -- select between inputs
            d_in1 : in  STD_LOGIC_VECTOR(5 downto 0);  -- input 0
            d_in2 : in  STD_LOGIC_VECTOR(5 downto 0);  -- input 1
            d_out : out STD_LOGIC_VECTOR(5 downto 0)
        );
    end component;

    signal cnt_q, inc_q, next_q : STD_LOGIC_VECTOR(5 downto 0);

begin
    -- 6 flip-flops holding the counter state
    FF0: d_FF 
        port map (
            i_d     => next_q(0),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(0),
            o_qBar  => open
        );

    FF1: d_FF 
        port map (
            i_d     => next_q(1),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(1),
            o_qBar  => open
        );

    FF2: d_FF 
        port map (
            i_d     => next_q(2),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(2),
            o_qBar  => open
        );

    FF3: d_FF 
        port map (
            i_d     => next_q(3),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(3),
            o_qBar  => open
        );

    FF4: d_FF 
        port map (
            i_d     => next_q(4),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(4),
            o_qBar  => open
        );

    FF5: d_FF 
        port map (
            i_d     => next_q(5),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(5),
            o_qBar  => open
        );

    -- Combinational incrementer: inc_q = cnt_q + 1 (same logic as original)
    inc_q(0) <= not cnt_q(0);

    inc_q(1) <= (cnt_q(0) xor cnt_q(1));

    inc_q(2) <= ((cnt_q(0) and cnt_q(1)) xor cnt_q(2));

    inc_q(3) <= ((cnt_q(0) and cnt_q(1) and cnt_q(2)) xor cnt_q(3));

    inc_q(4) <= ((cnt_q(0) and cnt_q(1) and cnt_q(2) and cnt_q(3)) xor cnt_q(4));

    inc_q(5) <= ((cnt_q(0) and cnt_q(1) and cnt_q(2) and cnt_q(3) and cnt_q(4)) xor cnt_q(5));

    -- Hold mux: when i_hold = '1', feed back the same value; otherwise use inc_q
    mux_2to1_6bit_inst : mux2to1_6bit
        port map (
            sel   => i_hold,
            d_in1 => inc_q,
            d_in2 => cnt_q,
            d_out => next_q
        );

    COUNT <= cnt_q;

end Structural;


    inc_q(1) <= (cnt_q(0) xor cnt_q(1));

    inc_q(2) <= ((cnt_q(0) and cnt_q(1)) xor cnt_q(2));

    inc_q(3) <= ((cnt_q(0) and cnt_q(1) and cnt_q(2)) xor cnt_q(3));

    inc_q(4) <= ((cnt_q(0) and cnt_q(1) and cnt_q(2) and cnt_q(3)) xor cnt_q(4));

    inc_q(5) <= ((cnt_q(0) and cnt_q(1) and cnt_q(2) and cnt_q(3) and cnt_q(4)) xor cnt_q(5));

    -- Hold mux: when i_hold = '1', feed back the same value; otherwise use inc_q
    mux_2to1_6bit_inst : mux2to1_6bit
        port map (
            sel   => i_hold,
            d_in1 => inc_q,
            d_in2 => cnt_q,
            d_out => next_q
        );

    COUNT <= cnt_q;

end Structural;
