
quit -sim
if {[file exists work]} { vdel -lib work -all }
vlib work
vmap work work


vlog -work work RTL/RX.v
vlog -sv -work work Testbenches/RX_tb.sv

vsim -voptargs=+acc -onfinish stop work.rx_tb


add wave -divider {Clock and Reset}
add wave -label clk   /rx_tb/clk
add wave -label rst_n /rx_tb/rst_n

add wave -divider {Input}
add wave -radix hex -label rx_link_in /rx_tb/rx_link_in

add wave -divider {Internal}
add wave -label current_state /rx_tb/dut/current_state
add wave -label next_state    /rx_tb/dut/next_state
add wave -radix hex -label word_data /rx_tb/dut/word_data
add wave -radix hex -label syn       /rx_tb/dut/syn
add wave -label hdr_match            /rx_tb/dut/hdr_match

add wave -divider {Outputs}
add wave -label rx_valid /rx_tb/rx_valid
add wave -label rx_error /rx_tb/rx_error
add wave -radix hex -label rx_data /rx_tb/rx_data

configure wave -signalnamewidth 1


run -all

wave zoom range 0ns 800ns
