set design wrapper
set SSDB "NangateOpenCellLibrary_ss0p95vn40c.db"
set FFDB "NangateOpenCellLibrary_ff1p25v0c.db"
set TTDB "NangateOpenCellLibrary_tt1p1v25c.db"
set_app_var search_path "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

# synthesize with SS cells only; FF is loaded for min delays
set_app_var target_library [list $SSDB]
set_app_var link_library   [list * $SSDB $FFDB]
set_min_library $SSDB -min_version $FFDB

sh rm -rf work reports output
sh mkdir -p work output reports
define_design_lib work -path ./work

analyze -library work -format verilog [list ./RTL/TX.v ./RTL/RX.v ./RTL/${design}.v]
elaborate $design -lib work
current_design $design
link
check_design

source ./scripts/constraint.sdc
set_operating_conditions -analysis_type bc_wc \
    -max "worst_low" -max_library "NangateOpenCellLibrary_ss0p95vn40c" 
# SS wire loads for setup, FF wire loads for hold
set_wire_load_model -name "5K_hvratio_1_1" -max \
    -library "NangateOpenCellLibrary_ss0p95vn40c"

set_max_area 0
report_clock > ./reports/clock.rpt
check_timing

compile -map_effort medium

report_area      > ./reports/synth_area.rpt
report_cell      > ./reports/synth_cells.rpt
report_qor       > ./reports/synth_qor.rpt
report_resources > ./reports/synth_resources.rpt
report_timing -delay_type max -max_paths 10 > ./reports/ss_setup.rpt
report_power     > ./reports/sta_ss_power.rpt

define_name_rules no_case -case_insensitive
change_names -rule no_case -hierarchy
change_names -rule verilog -hierarchy
set verilogout_no_tri   true
set verilogout_equation false

write_sdc output/${design}.sdc
write -hierarchy -format verilog -output output/${design}.v
write -f ddc -hierarchy -output output/${design}.ddc
write_sdf output/${design}.sdf

# TT pass: reload the netlist and link it to TT
remove_design -all
set_app_var link_library   [list * $TTDB]
set_app_var target_library [list $TTDB]
read_verilog ./output/${design}.v
current_design $design
link
source ./scripts/constraint.sdc
set_operating_conditions -analysis_type single \
    -library "NangateOpenCellLibrary_tt1p1v25c" "typical"
set_wire_load_model -name "5K_hvratio_1_1" \
    -library "NangateOpenCellLibrary_tt1p1v25c"

report_timing -delay_type max -max_paths 10 > ./reports/sta_tt_setup.rpt
report_timing -delay_type min -max_paths 10 > ./reports/sta_tt_hold.rpt
report_power > ./reports/sta_tt_power.rpt

# FF pass: reload the same netlist and link it to FF
remove_design -all
set_app_var link_library   [list * $FFDB]
set_app_var target_library [list $FFDB]

read_verilog ./output/${design}.v
current_design $design
link
source ./scripts/constraint.sdc

set_operating_conditions -analysis_type single \
    -library "NangateOpenCellLibrary_ff1p25v0c" "fast"
set_wire_load_model -name "5K_hvratio_1_1" \
    -library "NangateOpenCellLibrary_ff1p25v0c"

report_timing -delay_type min -max_paths 10 > ./reports/ff_hold.rpt
report_power > ./reports/sta_ff_power.rpt

