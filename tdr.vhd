LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tdr IS
    PORT(
        i_reset, i_load : IN STD_LOGIC;
        i_clock            : IN STD_LOGIC;
        i_Value            : IN STD_LOGIC_VECTOR(7 downto 0);
        o_Value            : OUT STD_LOGIC_VECTOR(7 downto 0);
		  o_TDRE : OUT STD_LOGIC
    );
END tdr;

ARCHITECTURE default OF tdr IS
    SIGNAL int_Value, int_notValue : STD_LOGIC_VECTOR(7 downto 0);

    COMPONENT enARdFF
        PORT(
            i_reset : IN STD_LOGIC;
            i_d        : IN STD_LOGIC;
            i_enable   : IN STD_LOGIC;
            i_clock    : IN STD_LOGIC;
            o_q        : OUT STD_LOGIC;
            o_qBar     : OUT STD_LOGIC
        );
    END COMPONENT;
BEGIN

bit7: enARdFF PORT MAP (i_reset, i_Value(7), i_load, i_clock, int_Value(7), int_notValue(7));
bit6: enARdFF PORT MAP (i_reset, i_Value(6), i_load, i_clock, int_Value(6), int_notValue(6));
bit5: enARdFF PORT MAP (i_reset, i_Value(5), i_load, i_clock, int_Value(5), int_notValue(5));
bit4: enARdFF PORT MAP (i_reset, i_Value(4), i_load, i_clock, int_Value(4), int_notValue(4));
bit3: enARdFF PORT MAP (i_reset, i_Value(3), i_load, i_clock, int_Value(3), int_notValue(3));
bit2: enARdFF PORT MAP (i_reset, i_Value(2), i_load, i_clock, int_Value(2), int_notValue(2));
bit1: enARdFF PORT MAP (i_reset, i_Value(1), i_load, i_clock, int_Value(1), int_notValue(1));
bit0: enARdFF PORT MAP (i_reset, i_Value(0), i_load, i_clock, int_Value(0), int_notValue(0));

o_Value <= int_Value;
o_TDRE <= NOT (int_Value(0) OR int_Value(1) OR int_Value(2) OR int_Value(3) OR int_Value(4) OR int_Value(5) OR int_Value(6) OR int_Value(7));


END default;
