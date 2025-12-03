onerror {quit -f}
vlib work
vlog -work work square3Bit.vo
vlog -work work square3Bit.vt
vsim -novopt -c -t 1ps -L cycloneii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.topModule_vlg_vec_tst
vcd file -direction square3Bit.msim.vcd
vcd add -internal topModule_vlg_vec_tst/*
vcd add -internal topModule_vlg_vec_tst/i1/*
add wave /*
run -all
