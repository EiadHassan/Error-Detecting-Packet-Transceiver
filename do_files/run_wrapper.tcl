quit -sim

file mkdir sim

# Remove the previous generated simulation library
if {[file exists sim/work]} {
    file delete -force sim/work
}

# Create and map the new library
vlib sim/work
vmap work [file normalize sim/work]

vlog -sv -work work RTL/TX.v
vlog -sv -work work RTL/RX.v
vlog -sv -work work RTL/wrapper.v
vlog -sv -work work Testbenches/wrapper_tb.sv

vsim -voptargs=+acc -onfinish stop work.wrapper_tb

add wave -divider {Clock and Reset}
add wave -label clk   /wrapper_tb/clk
add wave -label rst_n /wrapper_tb/rst_n

add wave -divider {TX Interface}
add wave -label TX_start               /wrapper_tb/TX_start
add wave -radix hex -label TX_data     /wrapper_tb/TX_data
add wave -label TX_busy                /wrapper_tb/TX_busy
add wave -radix hex -label TX_link_out /wrapper_tb/TX_link_out

add wave -divider {TX Internal}
add wave -label tx_cs                      /wrapper_tb/dut/tx_inst/cs
add wave -label tx_ns                      /wrapper_tb/dut/tx_inst/ns
add wave -radix hex -label TX_data_reg     /wrapper_tb/dut/tx_inst/TX_data_reg

add wave -divider {RX Interface}
add wave -radix hex -label rx_link_in  /wrapper_tb/rx_link_in
add wave -label rx_valid               /wrapper_tb/rx_valid
add wave -label rx_error               /wrapper_tb/rx_error
add wave -radix hex -label rx_data     /wrapper_tb/rx_data

add wave -divider {RX Internal}
add wave -label rx_cs                  /wrapper_tb/dut/rx_inst/current_state
add wave -label rx_ns                  /wrapper_tb/dut/rx_inst/next_state
add wave -radix hex -label word_data   /wrapper_tb/dut/rx_inst/word_data
add wave -radix hex -label syn         /wrapper_tb/dut/rx_inst/syn
add wave -label hdr_match              /wrapper_tb/dut/rx_inst/hdr_match

configure wave -signalnamewidth 1

run -all

wave zoom full
