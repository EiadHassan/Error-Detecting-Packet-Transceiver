export DESIGN ?= wrapper
GUI ?= 1

SYN     ?= ./scripts/syn.tcl
FM      ?= ./scripts/fm_run.tcl
GLS     ?= ./scripts/gls.tcl
SIM     ?= ./do_files/run_wrapper.tcl
PNR     ?= ./scripts/pnr.tcl
PNR_DIR ?= ./scripts/pnr
PT      ?= ./scripts/pt_pnr.tcl

ICC_GUI := $(if $(filter 1,$(GUI)),-gui,)

.PHONY: all syn fm gls pnr pnr_init pnr_fp pnr_place pnr_cts pnr_route pnr_finish pt clean clean_pnr sim

all: syn

syn:
	@mkdir -p ./logs
	dc_shell -f $(SYN) | tee ./logs/syn.log

fm:
	@mkdir -p ./logs
	fm_shell -f $(FM) | tee ./logs/fm.log

gls:
	vsim -do $(GLS)

sim:
	vsim -do $(SIM)

pnr:
	@mkdir -p ./logs
	icc_shell -f $(PNR) | tee ./logs/pnr.log

pnr_init:
	@mkdir -p ./logs
	icc_shell $(ICC_GUI) -f $(PNR_DIR)/01_init.tcl | tee ./logs/pnr_init.log

pnr_fp:
	@mkdir -p ./logs
	icc_shell $(ICC_GUI) -f $(PNR_DIR)/02_floorplan_power.tcl | tee ./logs/pnr_fp.log

pnr_place:
	@mkdir -p ./logs
	icc_shell $(ICC_GUI) -f $(PNR_DIR)/03_place.tcl | tee ./logs/pnr_place.log

pnr_cts:
	@mkdir -p ./logs
	icc_shell $(ICC_GUI) -f $(PNR_DIR)/04_cts.tcl | tee ./logs/pnr_cts.log

pnr_route:
	@mkdir -p ./logs
	icc_shell $(ICC_GUI) -f $(PNR_DIR)/05_route.tcl | tee ./logs/pnr_route.log

pnr_finish:
	@mkdir -p ./logs
	icc_shell $(ICC_GUI) -f $(PNR_DIR)/06_finish.tcl | tee ./logs/pnr_finish.log

pt:
	@mkdir -p ./logs
	pt_shell -f $(PT) | tee ./logs/pt.log

clean_pnr:
	rm -rf pnr_work pna_output cpd_* reports/pnr output/pnr \
		icc_gui.output icc_output.txt .dbg .tmp.itf2TLU.* net.acts *_port_map.*

clean:
	rm -rf work sim sim_gls vsim.wlf wlf* modelsim.ini transcript plusacc \
		syn_work FM_WORK pnr_work logs reports output formality_svf alib-52 pna_output cpd_* \
		.dbg .tmp.itf2TLU.* net.acts icc_gui.output icc_output.txt *_port_map.* \
		command.log default.svf filenames.log fm_shell_command.log formality.log *.lck
