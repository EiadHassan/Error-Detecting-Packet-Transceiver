create_clock -name clk -period 1.6 -waveform {0 0.8} [get_ports clk]

set_input_delay  -max 0 -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay -max 0 -clock [get_clocks clk] [all_outputs]

set_clock_uncertainty -setup 0.15 [get_clocks clk]
set_clock_uncertainty -hold  0.05 [get_clocks clk]
