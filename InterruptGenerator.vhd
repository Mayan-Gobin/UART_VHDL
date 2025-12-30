library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity InterruptGenerator is
    port (
        -- enable bits
        TIE   : in std_logic;   -- tx interrupt enable
        RIE   : in std_logic;   -- rx interrupt enable

        -- status flags
        RDRF  : in std_logic;   -- rx data ready
        OE    : in std_logic;   -- rx overrun error
        TDRE  : in std_logic;   -- tx data register empty

        -- interrupt outputs
        IRQ   : out std_logic_vector(1 downto 0)  -- (1)=tx, (0)=rx
    );
end InterruptGenerator;

architecture rtl of InterruptGenerator is

    signal rx_irq : std_logic;  -- receiver interrupt line
    signal tx_irq : std_logic;  -- transmitter interrupt line

begin

    -- receiver interrupt: only when enabled and data ready or error
    rx_irq <= RIE and (RDRF or OE);

    -- transmitter interrupt: only when enabled and tx register empty
    tx_irq <= TIE and TDRE;

    -- map to IRQ bus: bit 0 = rx, bit 1 = tx
    IRQ(0) <= rx_irq;
    IRQ(1) <= tx_irq;

end rtl;
