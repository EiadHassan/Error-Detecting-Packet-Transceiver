############### Stage 2: Floorplan & Power Network ####################
source ./scripts/pnr/00_common.tcl
open_stage_cel $mw_lib ${design}_1_imported

set power_budget   0.2
set supply_voltage 1.1

############### FloorPlan ####################
# Core ~ 20.14 x 19.60 um; 3.6 um io2core -> compact ~ 27.34 x 26.80 um die
create_floorplan -core_utilization 0.60 \
    -start_first_row -flip_first_row \
    -left_io2core 3.6 -bottom_io2core 3.6 -right_io2core 3.6 -top_io2core 3.6
save_mw_cel -as ${design}_2_fp

############### Power Network ####################
derive_pg_connection -power_net VDD -ground_net VSS -power_pin VDD -ground_pin VSS

# Compact core ring: 0.5 um offset + 0.8 um ring + 0.4 um spacing + 0.8 um ring = 2.5 um
# (fits cleanly inside the 3.6 um io2core channel with 1.1 um clearance to I/O pins)
create_rectangular_rings -nets {VDD VSS} \
    -left_offset   0.5 -left_segment_layer   metal8 -left_segment_width   0.8 \
    -right_offset  0.5 -right_segment_layer  metal8 -right_segment_width  0.8 \
    -bottom_offset 0.5 -bottom_segment_layer metal7 -bottom_segment_width 0.8 \
    -top_offset    0.5 -top_segment_layer    metal7 -top_segment_width    0.8

# Slim power straps (metal6 V & metal7 H) — leaves metal1-metal5 free for routing & CTS
# 2 vertical VDD/VSS pairs across core x in [3.60, 23.74] um
create_power_straps -direction vertical \
    -nets {VDD VSS} -layer metal6 -width 0.4 \
    -configure groups_and_step -start_at 9.5 -num_groups 2 -step 8.0 -pitch_within_group 0.8

# 1 horizontal VDD/VSS pair across center of core y in [3.60, 23.20] um
create_power_straps -direction horizontal \
    -nets {VDD VSS} -layer metal7 -width 0.4 \
    -configure groups_and_step -start_at 13.0 -num_groups 1 -step 8.0 -pitch_within_group 0.8

# Preroute standard-cell M1 rails and connect up to metal6 vertical straps
set_preroute_drc_strategy -max_layer metal6
preroute_standard_cells -fill_empty_rows -remove_floating_pieces

# Coarse placement before IR-drop analysis so PNA sees placed instances
create_fp_placement -incremental all

# Virtual pads placed directly on the VDD (inner) & VSS (outer) core ring centerlines
# Core bbox: (3.60, 3.60) to (23.74, 23.20) um; offset=0.5, width=0.8, spacing=0.4
#   VDD (inner) ring centerlines: x = 2.70 / 24.64,  y = 2.70 / 24.10
#   VSS (outer) ring centerlines: x = 1.50 / 25.84,  y = 1.50 / 25.30
create_fp_virtual_pad -net VDD -point {13.67  2.70}
create_fp_virtual_pad -net VDD -point {13.67 24.10}
create_fp_virtual_pad -net VDD -point { 2.70 13.40}
create_fp_virtual_pad -net VDD -point {24.64 13.40}

create_fp_virtual_pad -net VSS -point {13.67  1.50}
create_fp_virtual_pad -net VSS -point {13.67 25.30}
create_fp_virtual_pad -net VSS -point { 1.50 13.40}
create_fp_virtual_pad -net VSS -point {25.84 13.40}

analyze_fp_rail -nets {VDD VSS} -power_budget $power_budget -voltage_supply $supply_voltage

add_tap_cell_array -master TAP -distance 30 -pattern stagger_every_other_row

save_mw_cel -as ${design}_3_power
finish_stage
