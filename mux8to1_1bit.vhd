LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY mux8to1_1bit IS
    PORT(
        d_in  : IN  STD_LOGIC_VECTOR(7 downto 0);  -- 8 data inputs
        sel   : IN  STD_LOGIC_VECTOR(2 downto 0);  -- 3-bit selector
        d_out : OUT STD_LOGIC                      -- selected output bit
    );
END mux8to1_1bit;

ARCHITECTURE structural OF mux8to1_1bit IS

    -- inverted select lines
    SIGNAL sel0_n : STD_LOGIC;
    SIGNAL sel1_n : STD_LOGIC;
    SIGNAL sel2_n : STD_LOGIC;

    -- one term for each input / select combination
    SIGNAL term0  : STD_LOGIC;
    SIGNAL term1  : STD_LOGIC;
    SIGNAL term2  : STD_LOGIC;
    SIGNAL term3  : STD_LOGIC;
    SIGNAL term4  : STD_LOGIC;
    SIGNAL term5  : STD_LOGIC;
    SIGNAL term6  : STD_LOGIC;
    SIGNAL term7  : STD_LOGIC;

BEGIN

    -- precompute complements of select bits
    sel0_n <= NOT sel(0);
    sel1_n <= NOT sel(1);
    sel2_n <= NOT sel(2);

    -- each term is active for exactly one sel pattern
    term0 <= d_in(0) AND sel2_n AND sel1_n AND sel0_n;  -- sel = "000"
    term1 <= d_in(1) AND sel2_n AND sel1_n AND sel(0);  -- sel = "001"
    term2 <= d_in(2) AND sel2_n AND sel(1)  AND sel0_n; -- sel = "010"
    term3 <= d_in(3) AND sel2_n AND sel(1)  AND sel(0); -- sel = "011"
    term4 <= d_in(4) AND sel(2)  AND sel1_n AND sel0_n; -- sel = "100"
    term5 <= d_in(5) AND sel(2)  AND sel1_n AND sel(0); -- sel = "101"
    term6 <= d_in(6) AND sel(2)  AND sel(1)  AND sel0_n;-- sel = "110"
    term7 <= d_in(7) AND sel(2)  AND sel(1)  AND sel(0);-- sel = "111"

    -- OR all terms together to get final mux output
    d_out <= term0 OR term1 OR term2 OR term3 OR
             term4 OR term5 OR term6 OR term7;

END structural;
