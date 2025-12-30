library verilog;
use verilog.vl_types.all;
entity uart_fsm is
    port(
        in_clk          : in     vl_logic;
        in_reset        : in     vl_logic;
        in_state        : in     vl_logic_vector(1 downto 0);
        in_changeDetected: in     vl_logic;
        out_sel         : out    vl_logic_vector(2 downto 0)
    );
end uart_fsm;
