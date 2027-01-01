##NOTE: make sure the network is connected before running formality
if {[info exists ::env(DESIGN)] && [string length $::env(DESIGN)] > 0} {
    set design $::env(DESIGN)
} else {
    set design wrapper
}
set SSLIB "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM/NangateOpenCellLibrary_ss0p95v125c.db"
set_app_var search_path "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"
read_db -technology_library [list NangateOpenCellLibrary_ss0p95v125c.db]
set synopsys_auto_setup true
set_svf "./output/syn/${design}.svf"


##Reference Container

# Read reference Design Verilog Files
read_verilog -container r "./RTL/${design}.v ./RTL/TX.v ./RTL/RX.v"
#read_db -container r [list $SSLIB]
#set_reference_design r:/WORK/${design}
set_top r:/WORK/${design}


##Implementation Container

# Read implementation Design Files
#read_ddc -container i "/home/ahesham/LABS/LAB3/output/sdet.ddc"

# Read implementation technology libraries
#read_db -container i [list $SSLIB]

# set the top implementation Design
#set_implementation_design i:/WORK/${design}
read_verilog -container i "./output/syn/${design}.v"
set_top i:/WORK/${design}



#Don't verify
#scan in
#set_dont_verify_points -type port r:/WORK/*/SI
#set_dont_verify_points -type port i:/WORK/*/SI

#scan_out
#set_dont_verify_points -type port r:/WORK/*/SO
#set_dont_verify_points -type port i:/WORK/*/SO




#Match compare points (DFFs and output ports) and run formal proof

match

######################### Run Verification ########################

set successful [verify]
if {!$successful} {
diagnose
analyze_points -failing
}

########################### Reporting ############################# 
file mkdir ./reports/fm
report_passing_points > ./reports/fm/passing_points.rpt
report_failing_points > ./reports/fm/failing_points.rpt
report_aborted_points > ./reports/fm/aborted_points.rpt
report_unverified_points > ./reports/fm/unverified_points.rpt

report_status > ./reports/fm/formality_verification_result.rpt
########################### Start GUI ############################# 
start_gui








