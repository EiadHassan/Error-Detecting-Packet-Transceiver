# PrimeTime Multi-Corner STA Script (Post-Layout Netlist)

if {[info exists ::env(DESIGN)] && [string length $::env(DESIGN)] > 0} {
    set design $::env(DESIGN)
} else {
    set design wrapper
}

set netlist_file "./output/pnr/${design}_icc_nopg.v"
set cons_file    "./scripts/cons_pnr.tcl"
set report_dir   "./reports/pt"
set LIB_PATH     "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

sh rm -rf $report_dir
sh mkdir -p $report_dir

# Flat list: every 4 elements are {Corner_Tag  DB_Filename  Operating_Condition  SPEF_File}
set corners [list \
    SS_corner  NangateOpenCellLibrary_ss0p95v125c.db  worst_low  ./output/pnr/${design}.spef.max \
    FF_corner  NangateOpenCellLibrary_ff1p25v0c.db   fast       ./output/pnr/${design}.spef.min \
]

foreach {tag db_file op_cond spef_file} $corners {

    # 1. Load single-corner Liberty DB
    set search_path    [list . $LIB_PATH]
    set target_library [list $db_file]
    set link_library   [list * $db_file]

    # 2. Read post-P&R gate-level netlist and link
    read_verilog $netlist_file
    current_design $design
    link_design

    # 3. Set corner operating conditions
    set_operating_conditions $op_cond

    # 4. Back-annotate corner-specific post-route RC parasitics
    read_parasitics -format spef $spef_file

    # 5. Apply timing constraints, switch to propagated clock, and use post-CTS hold uncertainty
    source $cons_file
    set_propagated_clock [all_clocks]
    set_clock_uncertainty -hold 0.05 [all_clocks]

    # 6. Audit constraints and generate Setup (max) and Hold (min) reports
    check_timing -verbose > ${report_dir}/${design}_${tag}_check_timing.rpt
    report_timing -delay_type max -max_paths 10 -slack_lesser_than 10 > ${report_dir}/${design}_${tag}_setup.rpt
    report_timing -delay_type min -max_paths 10 -slack_lesser_than 10 > ${report_dir}/${design}_${tag}_hold.rpt

    # 7. Clear design from memory before next corner
    remove_design -all
}

exit
