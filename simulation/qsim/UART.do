onerror {quit -f}
vlib work
vlog -work work UART.vo
vlog -work work UART.vt
vsim -novopt -c -t 1ps -L cycloneive_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.fsmAndTransmitterBlock_vlg_vec_tst
vcd file -direction UART.msim.vcd
vcd add -internal fsmAndTransmitterBlock_vlg_vec_tst/*
vcd add -internal fsmAndTransmitterBlock_vlg_vec_tst/i1/*
add wave /*
run -all
