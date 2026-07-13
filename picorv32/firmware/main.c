#include <stdint.h>

#define OUTPORT 0x10000000

static void print_chr(char ch)
{
	*((volatile uint32_t *)OUTPORT) = ch;
}

static void print_str(const char *p)
{
	while (*p != 0)
		print_chr(*(p++));
}

static void print_dec(uint32_t val)
{
	char buffer[16];
	int i = 0;

	if (val == 0) {
		print_chr('0');
		return;
	}

	while (val != 0) {
		buffer[i++] = '0' + (val % 10);
		val /= 10;
	}

	while (i-- > 0)
		print_chr(buffer[i]);
}

void main(void)
{
	uint32_t a = 7;
	uint32_t b = 5;
	uint32_t sum = a + b;
	uint32_t diff = a - b;
	uint32_t prod = a * b;
	uint32_t div = a / b;

	print_str("hello world\n");
	print_str("cpu math test\n");
	print_str("a=7 b=5\n");
	print_str("sum=");
	print_dec(sum);
	print_chr('\n');
	print_str("diff=");
	print_dec(diff);
	print_chr('\n');
	print_str("prod=");
	print_dec(prod);
	print_chr('\n');
	print_str("div=");
	print_dec(div);
	print_chr('\n');

	while (1) {
	}
}
