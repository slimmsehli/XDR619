// This is free and unencumbered software released into the public domain.
//
// Anyone is free to copy, modify, publish, use, compile, sell, or
// distribute this software, either in source code form or as a compiled
// binary, for any purpose, commercial or non-commercial, and by any
// means.

`timescale 1 ns / 1 ps

module tb_top;
	parameter DEBUG = 0;
	reg clk = 1;
	reg resetn = 0;
	wire trap;
	
	

	always #5 clk = ~clk;

	reg [1023:0] vcd_file;
	initial begin
		if ($test$plusargs("vcd")) begin
			if ($value$plusargs("vcd_file=%s", vcd_file)) begin
				$dumpfile(vcd_file);
			end else if ($value$plusargs("vcd=%s", vcd_file)) begin
				$dumpfile(vcd_file);
			end else begin
				$dumpfile("run.vcd");
			end
		end
		repeat (100) @(posedge clk);
		resetn <= 1;
		repeat (1_000_000) @(posedge clk);
		$finish;
	end

	wire mem_valid;
	wire mem_instr;
	reg mem_ready;
	wire [31:0] mem_addr;
	wire [31:0] mem_wdata;
	wire [3:0] mem_wstrb;
	reg  [31:0] mem_rdata;

	always @(posedge clk) begin
		if (DEBUG==1) begin
			if (mem_valid && mem_ready) begin
				if (mem_instr)
					$display("ifetch 0x%08x: 0x%08x", mem_addr, mem_rdata);
				else if (mem_wstrb)
					$display("write  0x%08x: 0x%08x (wstrb=%b)", mem_addr, mem_wdata, mem_wstrb);
				else
					$display("read   0x%08x: 0x%08x", mem_addr, mem_rdata);
			end
		end
	end

	picorv32 #(
	.COMPRESSED_ISA(1),
	.ENABLE_MUL(1),
	.ENABLE_DIV(1),
	.ENABLE_IRQ(1),
	.ENABLE_IRQ_QREGS(1),
	.ENABLE_IRQ_TIMER(1)
	) uut (
		.clk         (clk        ),
		.resetn      (resetn     ),
		.trap        (trap       ),
		.mem_valid   (mem_valid  ),
		.mem_instr   (mem_instr  ),
		.mem_ready   (mem_ready  ),
		.mem_addr    (mem_addr   ),
		.mem_wdata   (mem_wdata  ),
		.mem_wstrb   (mem_wstrb  ),
		.mem_rdata   (mem_rdata  ),
		.irq         (irq        )
	);

	localparam MEM_WORDS = 32768;
	localparam MEM_BYTES = MEM_WORDS * 4;
	reg [31:0] memory [0:MEM_WORDS-1];
	reg [1024*8:1] memfile;

	// memory load from local hex
	initial begin
    if ($value$plusargs("mem_file=%s", memfile))
        $readmemh(memfile, memory, 0);
    else
        $readmemh("firmware.hex", memory, 0);
	end

	/*
	initial begin
		memory[0] = 32'h 3fc00093; //       li      x1,1020
		memory[1] = 32'h 0000a023; //       sw      x0,0(x1)
		memory[2] = 32'h 0000a103; // loop: lw      x2,0(x1)
		memory[3] = 32'h 00110113; //       addi    x2,x2,1
		memory[4] = 32'h 0020a023; //       sw      x2,0(x1)
		memory[5] = 32'h ff5ff06f; //       j       <loop>
	end
	*/

// Memory-mapped IO addresses (must match firmware/print.c: OUTPORT 0x10000000)
localparam [31:0] MMIO_OUT_CHAR = 32'h1000_0000; // byte write => stdout character

always @(posedge clk) begin
mem_ready <= 0;
if (mem_valid && !mem_ready) begin
if (mem_addr < MEM_BYTES) begin
mem_ready <= 1;
mem_rdata <= memory[mem_addr >> 2];
if (mem_wstrb[0]) memory[mem_addr >> 2][ 7: 0] <= mem_wdata[ 7: 0];
if (mem_wstrb[1]) memory[mem_addr >> 2][15: 8] <= mem_wdata[15: 8];
if (mem_wstrb[2]) memory[mem_addr >> 2][23:16] <= mem_wdata[23:16];
if (mem_wstrb[3]) memory[mem_addr >> 2][31:24] <= mem_wdata[31:24];
end
/* memory-mapped IO */
else if (mem_addr == MMIO_OUT_CHAR) begin
mem_ready <= 1;
mem_rdata <= 32'h0;
if (mem_wstrb != 0) begin
$write("%c", mem_wdata[7:0]);
$fflush();
end
end
else begin
// Unmapped access: ack with 0 so the core doesn't hang, but flag it
mem_ready <= 1;
mem_rdata <= 32'h0;
$display("[tb] WARNING: unmapped %s @ 0x%08x wdata=0x%08x wstrb=%b",
         mem_wstrb ? "write" : "read", mem_addr, mem_wdata, mem_wstrb);
end
end
end

// Drive periodic IRQs like the reference testbench so that the
// `picorv32_waitirq_insn(zero)` at reset_vec doesn't stall forever.
reg [31:0] irq = 0;
reg [15:0] count_cycle = 0;
always @(posedge clk) count_cycle <= resetn ? count_cycle + 1 : 0;
always @* begin
irq = 0;
irq[4] = &count_cycle[12:0]; // periodic tick every  8192 clocks
irq[5] = &count_cycle[15:0]; // periodic tick every 65536 clocks
end

// Report core trap
always @(posedge clk) begin
if (resetn && trap) begin
$display("[tb] TRAP asserted at time %0t", $time);
repeat (10) @(posedge clk);
$finish;
end
end
endmodule
