library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- 8-to-1, 8-bit multiplexer built from two 4:1 and one 2:1 mux
entity MUX8to1_8b is
    Port (
        IN0, IN1, IN2, IN3 : in std_logic_vector(7 downto 0);
        IN4, IN5, IN6, IN7 : in std_logic_vector(7 downto 0);
        SEL                : in std_logic_vector(2 downto 0);  -- 3-bit select
        output             : out std_logic_vector(7 downto 0)  -- selected 8-bit value
    );
end MUX8to1_8b;

architecture struct of MUX8to1_8b is

    -- intermediate buses from the two 4:1 mux stages
    signal mux_lo_out : std_logic_vector(7 downto 0);
    signal mux_hi_out : std_logic_vector(7 downto 0);

begin

    -- lower group of 4 inputs (IN0..IN3), using SEL(1:0)
    MUX_LO : entity work.mux4to1_8b(struct)
        port map(
            IN0,    -- feeds 4:1 input 0
            IN2,    -- feeds 4:1 input 1
            IN1,    -- feeds 4:1 input 2
            IN3,    -- feeds 4:1 input 3
            SEL(1), -- Sel1
            SEL(0), -- Sel2
            mux_lo_out
        );

    -- upper group of 4 inputs (IN4..IN7), using SEL(1:0)
    MUX_HI : entity work.mux4to1_8b(struct)
        port map(
            IN4,    -- feeds 4:1 input 0
            IN6,    -- feeds 4:1 input 1
            IN5,    -- feeds 4:1 input 2
            IN7,    -- feeds 4:1 input 3
            SEL(1), -- Sel1
            SEL(0), -- Sel2
            mux_hi_out
        );

    -- final 2:1 mux selects between lower and upper groups using SEL(2)
    MUX_TOP : entity work.mux2to1_8b(struct)
        port map(
            mux_lo_out,
            mux_hi_out,
            SEL(2),
            output
        );

end struct;
