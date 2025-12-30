library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- 8-bit 2:1 multiplexer
-- Sel = '0' -> OUT1 = IN1
-- Sel = '1' -> OUT1 = IN2
entity mux2to1_8b is
    port(
        IN1  : in  std_logic_vector(7 downto 0);  -- input 0
        IN2  : in  std_logic_vector(7 downto 0);  -- input 1
        Sel  : in  std_logic;                     -- select line
        OUT1 : out std_logic_vector(7 downto 0)   -- selected output
    );
end mux2to1_8b;

architecture struct of mux2to1_8b is
begin
    -- basic AND/OR mux per bit
    OUT1(7) <= (IN1(7) and not Sel) or (IN2(7) and Sel);
    OUT1(6) <= (IN1(6) and not Sel) or (IN2(6) and Sel);
    OUT1(5) <= (IN1(5) and not Sel) or (IN2(5) and Sel);
    OUT1(4) <= (IN1(4) and not Sel) or (IN2(4) and Sel);
    OUT1(3) <= (IN1(3) and not Sel) or (IN2(3) and Sel);
    OUT1(2) <= (IN1(2) and not Sel) or (IN2(2) and Sel);
    OUT1(1) <= (IN1(1) and not Sel) or (IN2(1) and Sel);
    OUT1(0) <= (IN1(0) and not Sel) or (IN2(0) and Sel);
end struct;
