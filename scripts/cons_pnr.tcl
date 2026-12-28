create_clock -name clk -period 4 -waveform {0 2} [get_ports clk]

set_input_delay  -max 2 -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay -max 2 -clock [get_clocks clk] [all_outputs]

set_clock_uncertainty -setup 0.35 [get_clocks clk]
set_clock_uncertainty -hold  0.35 [get_clocks clk]
