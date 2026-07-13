
CC:=/usr/bin/riscv64-unknown-elf-gcc
COPYOBJ:=/usr/bin/riscv64-unknown-elf-objcopy

clean:
	rm -rf rundir
	rm -rf *.vcd *.log

fclean: clean
	rm -rf firmware/*.o 
	rm -rf firmware/*.bin
	rm -rf firmware/*.hex
	rm -rf tests/*.o 
	rm -rf tests/*.bin
	rm -rf tests/*.hex

comp:
	verilator --binary -Wall -Wno-fatal --trace tb_top.v picorv32.v -o run --Mdir rundir --Wno-UNUSED

run:
	./rundir/run +vcd +vcd_file=run.vcd +mem_file=$(PWD)/firmware/firmware.hex

wave:
	gtkwave simv.vcd

firm:
	cd firmware && $(MAKE) -f Makefile all
