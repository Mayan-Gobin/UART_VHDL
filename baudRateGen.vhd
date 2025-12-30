library ieee;
use ieee.std_logic_1164.all;

ENTITY baudRateGen IS
    PORT (
        GClock, GReset : IN  STD_LOGIC;
        SEL            : IN  STD_LOGIC_VECTOR(2 downto 0);
        BClk, BClkx8   : OUT STD_LOGIC
    );
END baudRateGen;

ARCHITECTURE basic OF baudRateGen IS

    COMPONENT counter_6bit
        PORT (
            CLK      : IN  STD_LOGIC;
            i_enable : IN  STD_LOGIC;
            i_hold   : IN  STD_LOGIC;
            i_reset  : IN  STD_LOGIC;
            COUNT    : OUT STD_LOGIC_VECTOR(5 downto 0)
        );
    END COMPONENT;

    COMPONENT counter_8bit
        PORT (
            CLK      : IN  STD_LOGIC;
            i_enable : IN  STD_LOGIC;
            i_hold   : IN  STD_LOGIC;
            i_reset  : IN  STD_LOGIC;
            COUNT    : OUT STD_LOGIC_VECTOR(7 downto 0)
        );
    END COMPONENT;

    COMPONENT equality_Comparator_6bit
        PORT (
            A, B    : IN  STD_LOGIC_VECTOR(5 downto 0);
            isEqual : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT equality_Comparator_8bit
        PORT (
            A, B    : IN  STD_LOGIC_VECTOR(7 downto 0);
            isEqual : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT mux8to1_1bit
        PORT (
            d_in  : IN  STD_LOGIC_VECTOR(7 downto 0);  -- 8 counter bits
            sel   : IN  STD_LOGIC_VECTOR(2 downto 0);  -- select line
            d_out : OUT STD_LOGIC                      -- selected bit
        );
    END COMPONENT;

    COMPONENT d_FF
        PORT (
            i_d, i_en, i_reset : IN  STD_LOGIC;
            i_clock            : IN  STD_LOGIC;
            o_q, o_qBar        : OUT STD_LOGIC
        );
    END COMPONENT;

    -- internal signals
    SIGNAL target_41, cnt6_val      : STD_LOGIC_VECTOR(5 downto 0);
    SIGNAL max_8bit,  cnt8_val      : STD_LOGIC_VECTOR(7 downto 0);

    SIGNAL clk_div41, match_41,
           match_41_reg, match_256  : STD_LOGIC;
    SIGNAL rst_cnt6                 : STD_LOGIC;

    SIGNAL clk_div41_next : STD_LOGIC := '1';

BEGIN

    -- constant compare values
    target_41 <= "101000";      -- 40
    max_8bit  <= "11111111";    -- 255

    -- 6-bit counter for divide-by-41
    rst_cnt6 <= GReset OR match_41_reg;

    u_cnt6 : counter_6bit
        PORT MAP (
            CLK      => GClock,
            i_enable => '1',
            i_hold   => '0',
            i_reset  => rst_cnt6,
            COUNT    => cnt6_val
        );

    u_cmp6 : equality_Comparator_6bit
        PORT MAP (
            A       => cnt6_val,
            B       => target_41,
            isEqual => match_41
        );

    -- register the compare result (one clock wide)
    u_match6_ff : d_FF
        PORT MAP (
            i_d     => match_41,
            i_en    => '1',
            i_reset => GReset,
            i_clock => GClock,
            o_q     => match_41_reg,
            o_qBar  => OPEN
        );

    -- generate divided clock using XOR trick
    clk_div41_next <= ((clk_div41 XOR match_41_reg) AND NOT GReset) OR GReset;

    u_div41_ff : d_FF
        PORT MAP (
            i_d     => clk_div41_next,
            i_en    => '1',
            i_reset => '0',
            i_clock => GClock,
            o_q     => clk_div41,
            o_qBar  => OPEN
        );

    -- 8-bit counter driven by the divided clock
    u_cnt8 : counter_8bit
        PORT MAP (
            CLK      => clk_div41,
            i_enable => '1',
            i_hold   => '0',
            i_reset  => GReset,
            COUNT    => cnt8_val
        );

    -- 8-bit comparator (kept for completeness)
    u_cmp8 : equality_Comparator_8bit
        PORT MAP (
            A       => cnt8_val,
            B       => max_8bit,
            isEqual => match_256
        );

    -- mux picks which bit of the 8-bit counter is BClk
    u_mux_baud : mux8to1_1bit
        PORT MAP (
            d_in  => cnt8_val,
            sel   => SEL,
            d_out => BClk
        );

    -- BClkx8 is always the LSB of the counter
    BClkx8 <= cnt8_val(0);

END basic;
