all: clean comp sim

clean: 
	rm -rf simv* csrc *log *fsdb verdi* novas* ucli*

comp: 
	vcs -full64 -debug_access+all -kdb ./rtl/*.v ./tb/*.v -l comp.log +incdir+./rtl 
	
sim: 
	simv -l sim.log 

verdi: 
	verdi -full64 -ssf novas.fsdb -sswr signal.rc & 
