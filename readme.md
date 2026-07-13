

# Notes
- This is a a 32 bits microcontoller based on the picorv32 riscv core 

# Install dependencies
- sudo apt install gtkwave iverilog verilator
- sudo apt install -y gcc-riscv64-unknown-elf binutils-riscv64-unknown-elf picolibc-riscv64-unknown-elf
- sudo apt install autoconf automake autotools-dev curl python3 python3-pip python3-tomli libmpc-dev libmpfr-dev libgmp-dev gawk build-essential bison flex texinfo gperf libtool patchutils bc zlib1g-dev libexpat-dev ninja-build git cmake libglib2.0-dev libslirp-dev libncurses-dev

# Download rsicv toolchain
## Source code
- Download: git clone https://github.com/riscv-collab/riscv-gnu-toolchain.git
- docs:
- prerequites: $ sudo apt install autoconf automake autotools-dev curl python3 python3-pip python3-tomli libmpc-dev libmpfr-dev libgmp-dev gawk build-essential bison flex texinfo gperf libtool patchutils bc zlib1g-dev libexpat-dev ninja-build git cmake libglib2.0-dev libslirp-dev libncurses-dev

- ./configure --prefix=/opt/riscv --with-arch=rv32gc --with-abi=ilp32d
- ./configure --prefix=/opt/riscv --enable-multilib
- ./configure --prefix=/Volumes/case-sensitive/opt/riscv --with-arch=rv64gc_zifencei --with-abi=lp64d --enable-linux --disable-gdb
- ./configure --prefix=/opt/riscv --with-endian=big
- make linux

## Prebuilt
- apt install -y gcc-riscv64-unknown-elf binutils-riscv64-unknown-elf picolibc-riscv64-unknown-elf
- which riscv64-unknown-elf-gcc
- cd picorv32 : need to replace the default path for riscv compiler in the picorv32 core directory 
- replace : RISCV_GNU_TOOLCHAIN_INSTALL_PREFIX = /opt/riscv32 | RISCV_GNU_TOOLCHAIN_INSTALL_PREFIX = /usr/bin
- replace : TOOLCHAIN_PREFIX = $(RISCV_GNU_TOOLCHAIN_INSTALL_PREFIX)i/bin/riscv32-unknown-elf- | TOOLCHAIN_PREFIX = $(RISCV_GNU_TOOLCHAIN_INSTALL_PREFIX)/riscv64-unknown-elf-
- run : make

# Download picorv32 core
- Download: git clone https://github.com/YosysHQ/picorv32.git


------------------------------------------------------------
# simple run to start with : prebuild riscv compiler and picorv32 core 
- sudo apt install gtkwave iverilog verilator
- sudo apt install -y gcc-riscv64-unknown-elf binutils-riscv64-unknown-elf picolibc-riscv64-unknown-elf
- sudo apt install autoconf automake autotools-dev curl python3 python3-pip python3-tomli libmpc-dev libmpfr-dev libgmp-dev gawk build-essential bison flex texinfo gperf libtool patchutils bc zlib1g-dev libexpat-dev ninja-build git cmake libglib2.0-dev libslirp-dev libncurses-dev
- git clone https://github.com/YosysHQ/picorv32.git
- cd picorv32 : need to replace the default path for riscv compiler in the picorv32 core directory 
- replace in Makefile : RISCV_GNU_TOOLCHAIN_INSTALL_PREFIX = /opt/riscv32 | RISCV_GNU_TOOLCHAIN_INSTALL_PREFIX = /usr/bin
- replace in Makefile : TOOLCHAIN_PREFIX = $(RISCV_GNU_TOOLCHAIN_INSTALL_PREFIX)i/bin/riscv32-unknown-elf- | TOOLCHAIN_PREFIX = $(RISCV_GNU_TOOLCHAIN_INSTALL_PREFIX)/riscv64-unknown-elf-
- run make -j$(nproc)
- the below message should be whown indicating everything is okay

------------------------------------------------------------
Number of fast external IRQs counted: 54
Number of slow external IRQs counted: 6
Number of timer IRQs counted: 22
TRAP after 477707 clock cycles
ALL TESTS PASSED.
testbench.v:266: $finish called at 4778170000 (1ps)
------------------------------------------------------------

# standalone
- the picrv32 directory has the main standalone testbench, firmware to test the core in isolation of the main git repo
