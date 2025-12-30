library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity AddressDecoder is
    Port (
        CLK         : in  std_logic;                     -- not used here
        ADDR        : in  std_logic_vector(1 downto 0);  -- address[1:0]
        R           : in  std_logic;                     -- 1 = read, 0 = write
        UARTselect  : in  std_logic;                     -- UART enable

        -- data from internal UART registers (for reads)
        RDRout      : in  std_logic_vector(7 downto 0);
        SCSRout     : in  std_logic_vector(7 downto 0);
        SCCRout     : in  std_logic_vector(7 downto 0);

        -- CPU data bus
        DATA_BUS_IN  : in  std_logic_vector(7 downto 0); -- from CPU on write
        DATA_BUS_OUT : out std_logic_vector(7 downto 0); -- to CPU on read

        -- control and data for TDR and SCCR registers
        AD_TDRload   : out std_logic;
        AD_SCCRload  : out std_logic;
        AD_TDRin     : out std_logic_vector(7 downto 0);
        AD_SCCRin    : out std_logic_vector(7 downto 0);

        -- control for TDRE and RDRF status bits
        AD_TDREload  : out std_logic;
        AD_TDREin    : out std_logic;
        AD_RDRFload  : out std_logic;
        AD_RDRFin    : out std_logic
    );
end AddressDecoder;

architecture struct of AddressDecoder is

    -- internal bus between the two 2:1 muxes
    signal mux_low_out : std_logic_vector(7 downto 0);

begin

    -- first mux: ADDR(0) selects RDRout or SCSRout
    MUX1 : entity work.mux2to1_8b(struct)
        port map(
            RDRout,        -- ADDR(0) = '0'
            SCSRout,       -- ADDR(0) = '1'
            ADDR(0),       -- select
            mux_low_out    -- output
        );

    -- second mux: ADDR(1) selects between mux_low_out and SCCRout
    MUX2 : entity work.mux2to1_8b(struct)
        port map(
            mux_low_out,   -- ADDR(1) = '0'
            SCCRout,       -- ADDR(1) = '1'
            ADDR(1),       -- select
            DATA_BUS_OUT   -- final bus to CPU
        );

    -- write to TDR when ADDR = "00", write cycle, UART selected
    AD_TDRload <= (not ADDR(1) and not ADDR(0) and not R and UARTselect);

    -- write to SCCR when ADDR(1) = '1', write cycle, UART selected
    AD_SCCRload <= (ADDR(1) and not R and UARTselect);

    -- data for TDR and SCCR comes from CPU bus
    AD_TDRin  <= DATA_BUS_IN;
    AD_SCCRin <= DATA_BUS_IN;

    -- clear TDRE flag when writing TDR at ADDR = "00"
    AD_TDREload <= (not ADDR(1) and not ADDR(0) and not R);
    AD_TDREin   <= '0';

    -- clear RDRF flag when reading RDR at ADDR = "00"
    AD_RDRFload <= (not ADDR(1) and not ADDR(0) and R);
    AD_RDRFin   <= '0';

end struct;
