Design   ?=   	 wrapper
SYN      ?=    	./scripts/syn.tcl
FM       ?=    	./scripts/fm_run.tcl
GLS      ?=	   	./scripts/gls.tcl
.PHONY: all syn fm gls 


all: syn 


syn:

	dc_shell -f ${SYN} | tee ./logs/syn.log

fm: 

	fm_shell -f ${FM} | tee ./logs/fm.log


gls:
	vsim -do ${GLS}
