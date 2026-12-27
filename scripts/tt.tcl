set_app_var link_library   [list * $TTDB]
set_app_var target_library [list $TTDB]
read_verilog output/${design}.v
current_design $design
link
source output/${design}.sdc
set_operating_conditions -analysis_type single \
    -library "NangateOpenCellLibrary_tt1p1v25c" "typical"
set_wire_load_model -name "5K_hvratio_1_1" \
    -library "NangateOpenCellLibrary_tt1p1v25c"

sh mkdir -p ./reports/tt
report_timing -delay_type max -max_paths 10 > ./reports/tt/setup.rpt
report_timing -delay_type min -max_paths 10 > ./reports/tt/hold.rpt
report_power > ./reports/tt/power.rpt
