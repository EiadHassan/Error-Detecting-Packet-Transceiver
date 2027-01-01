############### Stage 6: Finishing & Signoff Export ####################
set power_budget   0.2
set supply_voltage 1.1
source ./scripts/pnr/00_common.tcl
open_stage_cel $mw_lib ${design}_6_routed

file mkdir $report_dir $output_dir

insert_stdcell_filler -cell_without_metal {FILLCELL_X32 FILLCELL_X16 FILLCELL_X8 FILLCELL_X4 FILLCELL_X2 FILLCELL_X1} -connect_to_power VDD -connect_to_ground VSS
derive_pg_connection -power_net VDD -ground_net VSS -power_pin VDD -ground_pin VSS
route_zrt_eco -open_net_driven true
insert_zrt_redundant_vias

verify_zrt_route
route_zrt_detail -incremental true -initial_drc_from_input true

verify_lvs -ignore_floating_port -ignore_floating_net -check_open_locator -check_short_locator
verify_pg_nets
check_legality -verbose
#legalize_placement

report_timing -delay_type max -max_paths 10 > ${report_dir}/pnr_timing_setup.rpt
report_timing -delay_type min -max_paths 10 > ${report_dir}/pnr_timing_hold.rpt
report_qor                                 > ${report_dir}/pnr_qor.rpt
report_design -physical                    > ${report_dir}/pnr_physical.rpt
report_congestion                          > ${report_dir}/pnr_congestion.rpt
save_mw_cel -as ${design}_7_signoff_final

set_write_stream_options -map_layer $sc_dir/tech/strmout/FreePDK45_10m_gdsout.map -output_filling fill -child_depth 20 -output_outdated_fill -output_pin {text geometry}
write_stream -lib $mw_lib -format gds -cells ${design}_7_signoff_final ${output_dir}/${design}.gds

define_name_rules no_case -case_insensitive
change_names -rule no_case -hierarchy
change_names -rule verilog -hierarchy
set verilogout_no_tri true
set verilogout_equation false
write_verilog -pg -no_physical_only_cells ${output_dir}/${design}_icc.v
write_verilog -no_physical_only_cells     ${output_dir}/${design}_icc_nopg.v
extract_rc
write_parasitics -output ${output_dir}/${design}.spef
analyze_fp_rail -nets {VDD VSS} -power_budget $power_budget -voltage_supply $supply_voltage

finish_stage 1
