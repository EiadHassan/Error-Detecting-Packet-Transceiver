############### Stage 1: Design Setup & Import ####################
source ./scripts/pnr/00_common.tcl

file mkdir ./pnr_work $report_dir $output_dir
file delete -force $mw_lib

create_mw_lib $mw_lib \
    -technology $sc_dir/tech/techfile/milkyway/FreePDK45_10m.tf \
    -mw_reference_library $sc_dir/lib/Back_End/mdb \
    -open

load_tlu_plus

import_designs $syn_netlist -format verilog -top ${design} -cel ${design}
set_bc_wc_op_cond
source $cons_file

save_mw_cel -as ${design}_1_imported
finish_stage
