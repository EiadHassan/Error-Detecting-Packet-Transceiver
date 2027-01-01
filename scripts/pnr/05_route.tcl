############### Stage 5: Routing ####################
source ./scripts/pnr/00_common.tcl
open_stage_cel $mw_lib ${design}_5_cts

## Before starting to route, add spare cells (scaled for ~160-cell core)
insert_spare_cells -lib_cell {NOR2_X4 NAND2_X4} -num_instances 3 -cell_name SPARE_PREFIX_NAME -tie

run_cpd pre_route_opt
check_routeability

set_delay_calculation_options -arnoldi_effort low
set_route_options -groute_timing_driven true -groute_incremental true -track_assign_timing_driven true -same_net_notch check_and_fix
set_si_options -route_xtalk_prevention true -delta_delay true -min_delta_delay true -static_noise true -timing_window true

## To Consider Hold Fix
set_fix_hold [all_clocks]
set_prefer -min [get_lib_cells "*/BUF_X2 */BUF_X1"]
set_fix_hold_options -preferred_buffer

route_opt
psynopt -only_hold_time -congestion
derive_pg_connection -power_net VDD -ground_net VSS -power_pin VDD -ground_pin VSS

save_mw_cel -as ${design}_6_routed
finish_stage
