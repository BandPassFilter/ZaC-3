#include "tiny_stdio.h"


int SPI_test_read() {
	int IO_base = 1245184;
	char *SPI_data = IO_base + 176;
	char *SPI_run = IO_base + 177;
	char *SPI_busy = IO_base + 178;
	char *SPI_test_data = IO_base + 181;
	return *(SPI_test_data);
}

void SPI_test_write(int value) {
	int IO_base = 1245184;
	char *SPI_data = IO_base + 176;
	char *SPI_run = IO_base + 177;
	char *SPI_busy = IO_base + 178;
	char *SPI_test_data = IO_base + 181;
	*(SPI_test_data) = value;
}





void main() {
	char *test_str = "Hello world\n";
	print(test_str);
	
	for (int i = 0; i < 10; i = i + 1) {
		SPI_test_write(i);
		print_hex(SPI_test_read());
		print_char(32);
	}

}
