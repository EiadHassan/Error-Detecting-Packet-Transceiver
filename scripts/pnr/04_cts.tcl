############### Stage 4: Clock Tree Synthesis (CTS) ####################
source ./scripts/pnr/00_common.tcl
open_stage_cel $mw_lib ${design}_4

set cts_rpt_dir "${report_dir}/cts"
file mkdir $cts_rpt_dir

run_cpd pre_clock_opt
check_clock_tree
report_clock_tree > ${cts_rpt_dir}/pre_cts_clock_tree.rpt

set_driving_cell -lib_cell BUF_X16 -pin Z [get_ports clk]
set_clock_tree_options -clock_trees clk -target_early_delay 0.1 -target_skew 0.5 -max_capacitance 300 -max_fanout 10 -max_transition 0.3
set_clock_tree_options -clock_trees clk -buffer_relocation true -buffer_sizing true -gate_relocation true -gate_sizing true
set_clock_tree_references -references [get_lib_cells */CLKBUF*]

### Set Clock Physical Constraints
## Clock Non-Default Rules (NDR) - Set it to be double width and double spacing
define_routing_rule my_route_rule -widths {metal3 0.14 metal4 0.28 metal5 0.28} -spacings {metal3 0.14 metal4 0.28 metal5 0.28}
set_clock_tree_options -clock_trees clk -routing_rule my_route_rule -layer_list "metal3 metal4 metal5"

## To avoid NDR at clock sinks
set_clock_tree_options -use_default_routing_for_sinks 1

report_clock_tree -settings > ${cts_rpt_dir}/cts_settings.rpt

## Clock Tree: Synthesis, Optimization, and Routing

## 1- CTS: Builds balanced CLKBUF tree & propagates clock delays
clock_opt -only_cts -no_clock_route

# Post-CTS: real clock skew is now propagated, drop hold uncertainty to 0.05 ns
set_clock_uncertainty -hold 0.05 [get_clocks clk]

report_design_physical -utilization                     > ${cts_rpt_dir}/utilization.rpt
report_clock_tree -summary                              > ${cts_rpt_dir}/clock_tree_summary.rpt
report_clock_timing -type summary                       > ${cts_rpt_dir}/clock_timing_summary.rpt
report_timing -delay_type max -max_paths 10             > ${cts_rpt_dir}/timing_setup.rpt
report_timing -delay_type min -max_paths 10             > ${cts_rpt_dir}/timing_hold.rpt
report_constraints -all_violators -max_delay -min_delay > ${cts_rpt_dir}/constraints_violators.rpt

## 2- CTO: Optimizes data-path setup/hold around real clock skew
clock_opt -only_psyn -no_clock_route

## 3- Clock Tree Routing: Detail-routes all clock nets using my_route_rule (NDR)
route_group -all_clock_nets

# DEFINING POWER/GROUND NETS AND PINS
derive_pg_connection -power_net VDD -ground_net VSS -power_pin VDD -ground_pin VSS

save_mw_cel -as ${design}_5_cts
finish_stage
