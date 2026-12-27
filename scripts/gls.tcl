set design wrapper
file mkdir sim_gls


rm -rf ./sim_gls/work
vlib ./sim_gls/work
vlog /home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Verilog/NangateOpenCellLibrary.v
vlog ./output/${design}.v
vlog -sv ./Testbenches/wrapper_tb.sv

vsim -voptargs="+acc" -sdfmax /wrapper_tb/dut=./output/${design}.sdf work.wrapper_tb 
#-sdftyp
#-sdfmin
#-sdfmax
add wave -r /*
run -all
