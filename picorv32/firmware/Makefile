CC := /usr/bin/riscv64-unknown-elf-gcc
OBJCOPY := /usr/bin/riscv64-unknown-elf-objcopy
PYTHON := python3

CFLAGS = -Os -mabi=ilp32 -march=rv32imc -ffreestanding -nostdlib -fno-builtin -Wall -Wextra -Werror
LDFLAGS = -mabi=ilp32 -march=rv32imc -nostartfiles -nostdlib -Wl,--build-id=none,-Bstatic,-T,sections.lds,-Map,firmware.map,--strip-debug

all:
	$(CC) -c $(CFLAGS) -o start.o start.S
	$(CC) $(CFLAGS) -c -o main.o main.c
	$(CC) $(LDFLAGS) -o firmware.elf start.o main.o -lgcc
	$(OBJCOPY) -O binary firmware.elf firmware.bin
	$(PYTHON) makehex.py firmware.bin 32768 > firmware.hex

clean:
	rm -f *.o firmware.elf firmware.bin firmware.hex firmware.map
