# Simple firmware example

This directory contains a tiny standalone firmware image for the PicoRV32 testbench.

## Build

```sh
cd /mnt/c/Users/dmseh/Downloads/XDR619/picorv32/simple_firmware
make
```

This produces:
- firmware.elf
- firmware.bin
- firmware.hex

The firmware prints `hello world` and a few simple arithmetic results to the output port at `0x10000000`.
