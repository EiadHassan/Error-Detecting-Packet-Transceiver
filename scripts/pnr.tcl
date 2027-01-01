# Master Place & Route script — runs all 6 ICC stages sequentially
set PNR_FULL_FLOW 1

source ./scripts/pnr/01_init.tcl
source ./scripts/pnr/02_floorplan_power.tcl
source ./scripts/pnr/03_place.tcl
source ./scripts/pnr/04_cts.tcl
source ./scripts/pnr/05_route.tcl
source ./scripts/pnr/06_finish.tcl
