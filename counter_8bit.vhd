-- counter_8bit.vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity counter_8bit is
    Port (
        CLK      : in  STD_LOGIC;
        i_enable : in  STD_LOGIC;               -- global enable for counting
        i_hold   : in  STD_LOGIC;               -- '1' = freeze count
        i_reset  : in  STD_LOGIC;               -- async reset for all FFs
        COUNT    : out STD_LOGIC_VECTOR (7 downto 0)
    );
end counter_8bit;

architecture Structural of counter_8bit is

    component d_FF
        Port (
            i_d      : in  STD_LOGIC;
            i_en     : in  STD_LOGIC;
            i_reset  : in  STD_LOGIC;
            i_clock  : in  STD_LOGIC;
            o_q      : out STD_LOGIC;
            o_qBar   : out STD_LOGIC
        );
    end component;

    component mux2to1_8bit
        Port (
            sel   : in  STD_LOGIC;
            d_in1 : in  STD_LOGIC_VECTOR(7 downto 0);  -- input 0
            d_in2 : in  STD_LOGIC_VECTOR(7 downto 0);  -- input 1
            d_out : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    signal cnt_q, inc_q, next_q : STD_LOGIC_VECTOR(7 downto 0);

begin
    -- 8 flip-flops holding the current count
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

    FF6: d_FF 
        port map (
            i_d     => next_q(6),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(6),
            o_qBar  => open
        );

    FF7: d_FF 
        port map (
            i_d     => next_q(7),
            i_en    => i_enable,
            i_reset => i_reset,
            i_clock => CLK,
            o_q     => cnt_q(7),
            o_qBar  => open
        );

    -- Combinational incrementer: inc_q = cnt_q + 1 (ripple style)
    inc_q(0) <= not cnt_q(0);

    inc_q(1) <= (cnt_q(0) and not cnt_q(1)) or (not cnt_q(0) and cnt_q(1));  -- cnt_q(0) XOR cnt_q(1)
    inc_q(2) <= ((cnt_q(0) and cnt_q(1)) xor cnt_q(2));
    inc_q(3) <= ((cnt_q(0) and cnt_q(1) and cnt_q(2)) xor cnt_q(3));
    inc_q(4) <= ((cnt_q(0) and cnt_q(1) and cnt_q(2) and cnt_q(3)) xor cnt_q(4));
    inc_q(5) <= ((cnt_q(0) and cnt_q(1) and cnt_q(2) and cnt_q(3) and cnt_q(4)) xor cnt_q(5));
    inc_q(6) <= ((cnt_q(0) and cnt_q(1) and cnt_q(2) and cnt_q(3) and cnt_q(4) and cnt_q(5)) xor cnt_q(6));
    inc_q(7) <= ((cnt_q(0) and cnt_q(1) and cnt_q(2) and cnt_q(3) and cnt_q(4) and cnt_q(5) and cnt_q(6)) xor cnt_q(7));

    -- Hold mux: when i_hold = '1' we feed back the same value, otherwise inc_q
    mux_2to1_8bit_inst : mux2to1_8bit
        port map (
            sel   => i_hold,
            d_in1 => inc_q,
            d_in2 => cnt_q,
            d_out => next_q
        );

    COUNT <= cnt_q;

end Structural;
