library verilog;
use verilog.vl_types.all;
entity enARdFF_vlg_sample_tst is
    port(
        i_clock         : in     vl_logic;
        i_d             : in     vl_logic;
        i_enable        : in     vl_logic;
        i_reset         : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end enARdFF_vlg_sample_tst;
