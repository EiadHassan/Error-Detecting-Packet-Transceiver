# Shared PnR configuration and helpers (sourced by all stage scripts)

if {[info exists ::env(DESIGN)] && [string length $::env(DESIGN)] > 0} {
    set design $::env(DESIGN)
} else {
    set design wrapper
}

set sc_dir      "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12"
set mw_lib      "./pnr_work/${design}"
set report_dir  "./reports/pnr"
set output_dir  "./output/pnr"
set syn_netlist "./output/syn/${design}.v"
set cons_file   "./scripts/cons_pnr.tcl"

set tlupmax     "$sc_dir/tech/rcxt/FreePDK45_10m_Cmax.tlup"
set tlupmin     "$sc_dir/tech/rcxt/FreePDK45_10m_Cmin.tlup"
set tech2itf    "$sc_dir/tech/rcxt/FreePDK45_10m.map"

set SSDB "NangateOpenCellLibrary_ss0p95v125c.db"
set FFDB "NangateOpenCellLibrary_ff1p25v0c.db"

set_app_var search_path    "$sc_dir/lib/Front_End/Liberty/NLDM"
set_app_var target_library [list $SSDB]
set_app_var link_library   [list * $SSDB $FFDB]
set_min_library $SSDB -min_version $FFDB

# Load TLU+ files (must be called after a Milkyway library is open)
proc load_tlu_plus {} {
    set_tlu_plus_files \
        -max_tluplus  $::tlupmax \
        -min_tluplus  $::tlupmin \
        -tech2itf_map $::tech2itf
}

# Enable BC-WC dual-corner analysis (SS for setup, FF for hold)
proc set_bc_wc_op_cond {} {
    set_operating_conditions -analysis_type bc_wc \
        -max "worst_low" -max_library "NangateOpenCellLibrary_ss0p95v125c" \
        -min "fast"      -min_library "NangateOpenCellLibrary_ff1p25v0c"
}

# Reopen the Milkyway library, checkpoint cell, TLU+, and BC-WC corners in standalone runs
proc open_stage_cel {mw_lib cel_name} {
    if {![info exists ::PNR_FULL_FLOW]} {
        open_mw_lib $mw_lib
        open_mw_cel $cel_name
        load_tlu_plus
        set_bc_wc_op_cond
    }
}

# Run check_physical_design and move its cpd_* folder under $report_dir/cpd/
proc run_cpd {stage} {
    set cpd_dir "${::report_dir}/cpd"
    file mkdir $cpd_dir
    check_physical_design -stage $stage -no_display
    foreach d [glob -nocomplain "./cpd_${stage}_*"] {
        file rename -force $d [file join $cpd_dir [file tail $d]]
    }
}

# Close Milkyway handles in batch mode (keep open in GUI or mid-flow)
proc finish_stage {{is_last 0}} {
    set is_gui [expr {[info exists ::in_gui_session] && $::in_gui_session}]
    if {!$is_gui && ($is_last || ![info exists ::PNR_FULL_FLOW])} {
        close_mw_cel
        close_mw_lib
    }
}
