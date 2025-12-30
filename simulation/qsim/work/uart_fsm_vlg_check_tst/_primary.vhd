library verilog;
use verilog.vl_types.all;
entity uart_fsm_vlg_check_tst is
    port(
        out_sel         : in     vl_logic_vector(2 downto 0);
        sampler_rx      : in     vl_logic
    );
end uart_fsm_vlg_check_tst;
