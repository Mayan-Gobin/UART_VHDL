library verilog;
use verilog.vl_types.all;
entity uart_fsm_vlg_sample_tst is
    port(
        in_changeDetected: in     vl_logic;
        in_clk          : in     vl_logic;
        in_reset        : in     vl_logic;
        in_state        : in     vl_logic_vector(1 downto 0);
        sampler_tx      : out    vl_logic
    );
end uart_fsm_vlg_sample_tst;
