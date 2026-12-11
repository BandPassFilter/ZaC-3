#include "tiny_stdio.h"

void arg_test(int a, int b, int c, int d, int e) {
	print_hex(a);
	print_char(32);
	print_hex(b);
	print_char(32);
	print_hex(c);
	print_char(32);
	print_hex(d);
	print_char(32);
	print_hex(e);
	print_char(32);			
}

void main() {
	arg_test(1, 2, 3, 4, 5);
}