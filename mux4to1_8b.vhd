library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- 4-to-1, 8-bit multiplexer built from three 2:1 MUX's
entity mux4to1_8b is
    port(
        IN0   : in  std_logic_vector(7 downto 0);
        IN1   : in  std_logic_vector(7 downto 0);
        IN2   : in  std_logic_vector(7 downto 0);
        IN3   : in  std_logic_vector(7 downto 0);
        Sel1  : in  std_logic;                     -- first-stage select
        Sel2  : in  std_logic;                     -- final-stage select
        OUTPUT: out std_logic_vector(7 downto 0)   -- selected 8-bit output
    );
end mux4to1_8b;

architecture struct of mux4to1_8b is

    -- intermediate signals from the first two 2:1 muxes
    signal mux_out0 : std_logic_vector(7 downto 0);
    signal mux_out1 : std_logic_vector(7 downto 0);

begin
    -- first 2:1 mux: choose between IN0 and IN1 using Sel1
    MUX1: entity work.mux2to1_8b(struct)
        port map(
            IN0,
            IN1,
            Sel1,
            mux_out0
        );

    -- second 2:1 mux: choose between IN2 and IN3 using Sel1
    MUX2: entity work.mux2to1_8b(struct)
        port map(
            IN2,
            IN3,
            Sel1,
            mux_out1
        );

    -- third 2:1 mux: choose between the two intermediate results using Sel2
    MUX3: entity work.mux2to1_8b(struct)
        port map(
            mux_out0,
            mux_out1,
            Sel2,
            OUTPUT
        );

end struct;
