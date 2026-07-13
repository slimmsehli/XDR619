
CC:=/usr/bin/riscv64-unknown-elf-gcc
COPYOBJ:=/usr/bin/riscv64-unknown-elf-objcopy

clean:
	rm -rf firmware/*.o 
	rm -rf firmware/*.bin
	rm -rf firmware/*.hex
	rm -rf tests/*.o 
	rm -rf tests/*.bin
	rm -rf tests/*.hex
	rm -rf rundir
	rm -rf *.vcd *.log

comp:
	verilator --binary -Wall -Wno-fatal --trace tb_top.v picorv32.v -o run --Mdir rundir --Wno-UNUSED

run:
	./rundir/run +vcd +vcd_file=run.vcd +mem_file=$(PWD)/firmware/firmware.hex

wave:
	gtkwave simv.vcd


firm:
	$(CC) -c -mabi=ilp32 -march=rv32imc -o firmware/start.o firmware/start.S
	$(CC) -c -mabi=ilp32 -march=rv32ic -Os --std=c99 -Werror -Wall -Wextra -Wshadow -Wundef -Wpointer-arith -Wcast-qual -Wcast-align -Wwrite-strings -Wredundant-decls -Wstrict-prototypes -Wmissing-prototypes -pedantic  -ffreestanding -nostdlib -o firmware/irq.o firmware/irq.c
	$(CC) -c -mabi=ilp32 -march=rv32ic -Os --std=c99 -Werror -Wall -Wextra -Wshadow -Wundef -Wpointer-arith -Wcast-qual -Wcast-align -Wwrite-strings -Wredundant-decls -Wstrict-prototypes -Wmissing-prototypes -pedantic  -ffreestanding -nostdlib -o firmware/print.o firmware/print.c
	$(CC) -c -mabi=ilp32 -march=rv32ic -Os --std=c99 -Werror -Wall -Wextra -Wshadow -Wundef -Wpointer-arith -Wcast-qual -Wcast-align -Wwrite-strings -Wredundant-decls -Wstrict-prototypes -Wmissing-prototypes -pedantic  -ffreestanding -nostdlib -o firmware/hello.o firmware/hello.c
	$(CC) -c -mabi=ilp32 -march=rv32ic -Os --std=c99 -Werror -Wall -Wextra -Wshadow -Wundef -Wpointer-arith -Wcast-qual -Wcast-align -Wwrite-strings -Wredundant-decls -Wstrict-prototypes -Wmissing-prototypes -pedantic  -ffreestanding -nostdlib -o firmware/sieve.o firmware/sieve.c
	$(CC) -c -mabi=ilp32 -march=rv32ic -Os --std=c99 -Werror -Wall -Wextra -Wshadow -Wundef -Wpointer-arith -Wcast-qual -Wcast-align -Wwrite-strings -Wredundant-decls -Wstrict-prototypes -Wmissing-prototypes -pedantic  -ffreestanding -nostdlib -o firmware/multest.o firmware/multest.c
	$(CC) -c -mabi=ilp32 -march=rv32ic -Os --std=c99 -Werror -Wall -Wextra -Wshadow -Wundef -Wpointer-arith -Wcast-qual -Wcast-align -Wwrite-strings -Wredundant-decls -Wstrict-prototypes -Wmissing-prototypes -pedantic  -ffreestanding -nostdlib -o firmware/stats.o firmware/stats.c
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/add.o -DTEST_FUNC_NAME=add \
			-DTEST_FUNC_TXT='"add"' -DTEST_FUNC_RET=add_ret tests/add.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/addi.o -DTEST_FUNC_NAME=addi \
			-DTEST_FUNC_TXT='"addi"' -DTEST_FUNC_RET=addi_ret tests/addi.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/and.o -DTEST_FUNC_NAME=and \
			-DTEST_FUNC_TXT='"and"' -DTEST_FUNC_RET=and_ret tests/and.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/andi.o -DTEST_FUNC_NAME=andi \
			-DTEST_FUNC_TXT='"andi"' -DTEST_FUNC_RET=andi_ret tests/andi.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/auipc.o -DTEST_FUNC_NAME=auipc \
			-DTEST_FUNC_TXT='"auipc"' -DTEST_FUNC_RET=auipc_ret tests/auipc.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/beq.o -DTEST_FUNC_NAME=beq \
			-DTEST_FUNC_TXT='"beq"' -DTEST_FUNC_RET=beq_ret tests/beq.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/bge.o -DTEST_FUNC_NAME=bge \
			-DTEST_FUNC_TXT='"bge"' -DTEST_FUNC_RET=bge_ret tests/bge.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/bgeu.o -DTEST_FUNC_NAME=bgeu \
			-DTEST_FUNC_TXT='"bgeu"' -DTEST_FUNC_RET=bgeu_ret tests/bgeu.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/blt.o -DTEST_FUNC_NAME=blt \
			-DTEST_FUNC_TXT='"blt"' -DTEST_FUNC_RET=blt_ret tests/blt.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/bltu.o -DTEST_FUNC_NAME=bltu \
			-DTEST_FUNC_TXT='"bltu"' -DTEST_FUNC_RET=bltu_ret tests/bltu.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/bne.o -DTEST_FUNC_NAME=bne \
			-DTEST_FUNC_TXT='"bne"' -DTEST_FUNC_RET=bne_ret tests/bne.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/div.o -DTEST_FUNC_NAME=div \
			-DTEST_FUNC_TXT='"div"' -DTEST_FUNC_RET=div_ret tests/div.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/divu.o -DTEST_FUNC_NAME=divu \
			-DTEST_FUNC_TXT='"divu"' -DTEST_FUNC_RET=divu_ret tests/divu.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/j.o -DTEST_FUNC_NAME=j \
			-DTEST_FUNC_TXT='"j"' -DTEST_FUNC_RET=j_ret tests/j.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/jal.o -DTEST_FUNC_NAME=jal \
			-DTEST_FUNC_TXT='"jal"' -DTEST_FUNC_RET=jal_ret tests/jal.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/jalr.o -DTEST_FUNC_NAME=jalr \
			-DTEST_FUNC_TXT='"jalr"' -DTEST_FUNC_RET=jalr_ret tests/jalr.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/lb.o -DTEST_FUNC_NAME=lb \
			-DTEST_FUNC_TXT='"lb"' -DTEST_FUNC_RET=lb_ret tests/lb.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/lbu.o -DTEST_FUNC_NAME=lbu \
			-DTEST_FUNC_TXT='"lbu"' -DTEST_FUNC_RET=lbu_ret tests/lbu.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/lh.o -DTEST_FUNC_NAME=lh \
			-DTEST_FUNC_TXT='"lh"' -DTEST_FUNC_RET=lh_ret tests/lh.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/lhu.o -DTEST_FUNC_NAME=lhu \
			-DTEST_FUNC_TXT='"lhu"' -DTEST_FUNC_RET=lhu_ret tests/lhu.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/lui.o -DTEST_FUNC_NAME=lui \
			-DTEST_FUNC_TXT='"lui"' -DTEST_FUNC_RET=lui_ret tests/lui.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/lw.o -DTEST_FUNC_NAME=lw \
			-DTEST_FUNC_TXT='"lw"' -DTEST_FUNC_RET=lw_ret tests/lw.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/mul.o -DTEST_FUNC_NAME=mul \
			-DTEST_FUNC_TXT='"mul"' -DTEST_FUNC_RET=mul_ret tests/mul.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/mulh.o -DTEST_FUNC_NAME=mulh \
			-DTEST_FUNC_TXT='"mulh"' -DTEST_FUNC_RET=mulh_ret tests/mulh.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/mulhsu.o -DTEST_FUNC_NAME=mulhsu \
			-DTEST_FUNC_TXT='"mulhsu"' -DTEST_FUNC_RET=mulhsu_ret tests/mulhsu.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/mulhu.o -DTEST_FUNC_NAME=mulhu \
			-DTEST_FUNC_TXT='"mulhu"' -DTEST_FUNC_RET=mulhu_ret tests/mulhu.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/or.o -DTEST_FUNC_NAME=or \
			-DTEST_FUNC_TXT='"or"' -DTEST_FUNC_RET=or_ret tests/or.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/ori.o -DTEST_FUNC_NAME=ori \
			-DTEST_FUNC_TXT='"ori"' -DTEST_FUNC_RET=ori_ret tests/ori.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/rem.o -DTEST_FUNC_NAME=rem \
			-DTEST_FUNC_TXT='"rem"' -DTEST_FUNC_RET=rem_ret tests/rem.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/remu.o -DTEST_FUNC_NAME=remu \
			-DTEST_FUNC_TXT='"remu"' -DTEST_FUNC_RET=remu_ret tests/remu.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/sb.o -DTEST_FUNC_NAME=sb \
			-DTEST_FUNC_TXT='"sb"' -DTEST_FUNC_RET=sb_ret tests/sb.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/sh.o -DTEST_FUNC_NAME=sh \
			-DTEST_FUNC_TXT='"sh"' -DTEST_FUNC_RET=sh_ret tests/sh.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/simple.o -DTEST_FUNC_NAME=simple \
			-DTEST_FUNC_TXT='"simple"' -DTEST_FUNC_RET=simple_ret tests/simple.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/sll.o -DTEST_FUNC_NAME=sll \
			-DTEST_FUNC_TXT='"sll"' -DTEST_FUNC_RET=sll_ret tests/sll.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/slli.o -DTEST_FUNC_NAME=slli \
			-DTEST_FUNC_TXT='"slli"' -DTEST_FUNC_RET=slli_ret tests/slli.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/slt.o -DTEST_FUNC_NAME=slt \
			-DTEST_FUNC_TXT='"slt"' -DTEST_FUNC_RET=slt_ret tests/slt.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/slti.o -DTEST_FUNC_NAME=slti \
			-DTEST_FUNC_TXT='"slti"' -DTEST_FUNC_RET=slti_ret tests/slti.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/sra.o -DTEST_FUNC_NAME=sra \
			-DTEST_FUNC_TXT='"sra"' -DTEST_FUNC_RET=sra_ret tests/sra.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/srai.o -DTEST_FUNC_NAME=srai \
			-DTEST_FUNC_TXT='"srai"' -DTEST_FUNC_RET=srai_ret tests/srai.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/srl.o -DTEST_FUNC_NAME=srl \
			-DTEST_FUNC_TXT='"srl"' -DTEST_FUNC_RET=srl_ret tests/srl.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/srli.o -DTEST_FUNC_NAME=srli \
			-DTEST_FUNC_TXT='"srli"' -DTEST_FUNC_RET=srli_ret tests/srli.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/sub.o -DTEST_FUNC_NAME=sub \
			-DTEST_FUNC_TXT='"sub"' -DTEST_FUNC_RET=sub_ret tests/sub.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/sw.o -DTEST_FUNC_NAME=sw \
			-DTEST_FUNC_TXT='"sw"' -DTEST_FUNC_RET=sw_ret tests/sw.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/xor.o -DTEST_FUNC_NAME=xor \
			-DTEST_FUNC_TXT='"xor"' -DTEST_FUNC_RET=xor_ret tests/xor.S
	$(CC) -c -mabi=ilp32 -march=rv32im -o tests/xori.o -DTEST_FUNC_NAME=xori \
			-DTEST_FUNC_TXT='"xori"' -DTEST_FUNC_RET=xori_ret tests/xori.S
	$(CC) -Os -mabi=ilp32 -march=rv32imc -ffreestanding -nostdlib -o firmware/firmware.elf \
			-Wl,--build-id=none,-Bstatic,-T,firmware/sections.lds,-Map,firmware/firmware.map,--strip-debug \
			firmware/start.o firmware/irq.o firmware/print.o firmware/hello.o firmware/sieve.o firmware/multest.o firmware/stats.o tests/add.o tests/addi.o tests/and.o tests/andi.o tests/auipc.o tests/beq.o tests/bge.o tests/bgeu.o tests/blt.o tests/bltu.o tests/bne.o tests/div.o tests/divu.o tests/j.o tests/jal.o tests/jalr.o tests/lb.o tests/lbu.o tests/lh.o tests/lhu.o tests/lui.o tests/lw.o tests/mul.o tests/mulh.o tests/mulhsu.o tests/mulhu.o tests/or.o tests/ori.o tests/rem.o tests/remu.o tests/sb.o tests/sh.o tests/simple.o tests/sll.o tests/slli.o tests/slt.o tests/slti.o tests/sra.o tests/srai.o tests/srl.o tests/srli.o tests/sub.o tests/sw.o tests/xor.o tests/xori.o -lgcc
	chmod -x firmware/firmware.elf
	/usr/bin/riscv64-unknown-elf-objcopy -O binary firmware/firmware.elf firmware/firmware.bin
	chmod -x firmware/firmware.bin
	python3 firmware/makehex.py firmware/firmware.bin 32768 > firmware/firmware.hex


