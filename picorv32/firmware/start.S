	.section .text
	.global start

start:
	lui sp, (128*1024)>>12
	jal ra, main
1:
	j 1b
