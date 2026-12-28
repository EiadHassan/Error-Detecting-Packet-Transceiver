if {![info exists design]} {
    if {[info exists ::env(DESIGN)] && [string length $::env(DESIGN)] > 0} {
        set design $::env(DESIGN)
    } else {
        set design wrapper
    }
}
set_app_var link_library   [list * $TTDB]
set_app_var target_library [list $TTDB]
read_verilog ./output/syn/${design}.v
current_design $design
link
source ./output/syn/${design}.sdc
set_operating_conditions -analysis_type single \
    -library "NangateOpenCellLibrary_tt1p1v25c" "typical"
set_wire_load_model -name "5K_hvratio_1_1" \
    -library "NangateOpenCellLibrary_tt1p1v25c"

sh mkdir -p ./reports/syn/tt
report_timing -delay_type max -max_paths 10 > ./reports/syn/tt/setup_tt.rpt
report_timing -delay_type min -max_paths 10 > ./reports/syn/tt/hold_tt.rpt
report_power > ./reports/syn/tt/power_tt.rpt
