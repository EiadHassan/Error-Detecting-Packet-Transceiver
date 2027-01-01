############### Stage 3: Placement ####################
source ./scripts/pnr/00_common.tcl
open_stage_cel $mw_lib ${design}_3_power

report_ignored_layers
check_physical_design -stage pre_place_opt
check_physical_constraints

place_opt
psynopt
check_legality
derive_pg_connection -power_net VDD -ground_net VSS -power_pin VDD -ground_pin VSS

save_mw_cel -as ${design}_4
finish_stage
