if {[info exists ::env(DESIGN)] && [string length $::env(DESIGN)] > 0} {
    set design $::env(DESIGN)
} else {
    set design wrapper
}
file mkdir sim_gls

file delete -force ./sim_gls/work

vlib ./sim_gls/work
vmap work ./sim_gls/work

vlog /home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Verilog/NangateOpenCellLibrary.v

vlog ./output/syn/${design}.v

vlog -sv ./Testbenches/wrapper_tb.sv

vsim -voptargs="+acc" \
    -sdfmax /wrapper_tb/dut=./output/syn/${design}.sdf \
    work.wrapper_tb

add wave -r /*
run -all
