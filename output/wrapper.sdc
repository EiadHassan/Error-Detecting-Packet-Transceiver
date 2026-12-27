###################################################################

# Created by write_sdc on Thu Dec 27 04:08:55 2018

###################################################################
set sdc_version 1.9

set_units -time ns -resistance MOhm -capacitance fF -voltage V -current mA
set_operating_conditions -analysis_type bc_wc worst_low -library               \
NangateOpenCellLibrary_ss0p95vn40c
set_wire_load_model -name 5K_hvratio_1_1 -library                              \
NangateOpenCellLibrary_ss0p95vn40c
set_max_area 0
create_clock [get_ports clk]  -period 4  -waveform {0 2}
set_clock_uncertainty 0.35  [get_clocks clk]
set_input_delay -clock clk  -max 0  [get_ports rst_n]
set_input_delay -clock clk  -max 0  [get_ports TX_start]
set_input_delay -clock clk  -max 0  [get_ports {TX_data[10]}]
set_input_delay -clock clk  -max 0  [get_ports {TX_data[9]}]
set_input_delay -clock clk  -max 0  [get_ports {TX_data[8]}]
set_input_delay -clock clk  -max 0  [get_ports {TX_data[7]}]
set_input_delay -clock clk  -max 0  [get_ports {TX_data[6]}]
set_input_delay -clock clk  -max 0  [get_ports {TX_data[5]}]
set_input_delay -clock clk  -max 0  [get_ports {TX_data[4]}]
set_input_delay -clock clk  -max 0  [get_ports {TX_data[3]}]
set_input_delay -clock clk  -max 0  [get_ports {TX_data[2]}]
set_input_delay -clock clk  -max 0  [get_ports {TX_data[1]}]
set_input_delay -clock clk  -max 0  [get_ports {TX_data[0]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[14]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[13]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[12]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[11]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[10]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[9]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[8]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[7]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[6]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[5]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[4]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[3]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[2]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[1]}]
set_input_delay -clock clk  -max 0  [get_ports {rx_link_in[0]}]
set_output_delay -clock clk  -max 0  [get_ports TX_busy]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[14]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[13]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[12]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[11]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[10]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[9]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[8]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[7]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[6]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[5]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[4]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[3]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[2]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[1]}]
set_output_delay -clock clk  -max 0  [get_ports {TX_link_out[0]}]
set_output_delay -clock clk  -max 0  [get_ports {rx_data[10]}]
set_output_delay -clock clk  -max 0  [get_ports {rx_data[9]}]
set_output_delay -clock clk  -max 0  [get_ports {rx_data[8]}]
set_output_delay -clock clk  -max 0  [get_ports {rx_data[7]}]
set_output_delay -clock clk  -max 0  [get_ports {rx_data[6]}]
set_output_delay -clock clk  -max 0  [get_ports {rx_data[5]}]
set_output_delay -clock clk  -max 0  [get_ports {rx_data[4]}]
set_output_delay -clock clk  -max 0  [get_ports {rx_data[3]}]
set_output_delay -clock clk  -max 0  [get_ports {rx_data[2]}]
set_output_delay -clock clk  -max 0  [get_ports {rx_data[1]}]
set_output_delay -clock clk  -max 0  [get_ports {rx_data[0]}]
set_output_delay -clock clk  -max 0  [get_ports rx_valid]
set_output_delay -clock clk  -max 0  [get_ports rx_error]
