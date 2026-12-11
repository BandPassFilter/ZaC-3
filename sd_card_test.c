#include "tiny_stdio.h"

void long_delay() {
	for (int i = 0; i < 100000; i = i + 1) {
	}
}

void delay() {
	for (int i = 0; i < 1000; i = i + 1) {
	}
}

void CS_DISABLE() {
	int IO_base = 1245184;
	char *SD_CARD_CS_OVERRIDE = IO_base + 179;
	*(SD_CARD_CS_OVERRIDE) = 1;
}

void CS_NORMAL() {
	int IO_base = 1245184;
	char *SD_CARD_CS_OVERRIDE = IO_base + 179;
	*(SD_CARD_CS_OVERRIDE) = 0;
}

void CLK_ALWAYS() {
	int IO_base = 1245184;
	char *SD_CARD_CLK_OVERRIDE = IO_base + 180;
	*(SD_CARD_CLK_OVERRIDE) = 1;
}

void CLK_NORMAL() {
	int IO_base = 1245184;
	char *SD_CARD_CLK_OVERRIDE = IO_base + 180;
	*(SD_CARD_CLK_OVERRIDE) = 0;
}

char SPI_read() {
	int IO_base = 1245184;
	char *SPI_data = IO_base + 176;
	char *SPI_run = IO_base + 177;
	char *SPI_busy = IO_base + 178;
	char dummy = *(SPI_run);
	while (*(SPI_busy) == 1) {
	}
	//*(SPI_run) = 0;
	return *(SPI_data);
}

void SPI_write(int value) {
	int IO_base = 1245184;
	char *SPI_data = IO_base + 176;
	char *SPI_run = IO_base + 177;
	char *SPI_busy = IO_base + 178;
	delay();
	*(SPI_data) = value;
	*(SPI_run) = 0;
	while (*(SPI_busy) == 1) {
	}
	///*(SPI_run) = 0;
}

void SPI_test_write(int value) {
	int IO_base = 1245184;
	char *SPI_data = IO_base + 176;
	char *SPI_run = IO_base + 177;
	char *SPI_busy = IO_base + 178;
	char *SPI_test_data = IO_base + 181;
	*(SPI_test_data) = value;
}

int SPI_test_read() {
	int IO_base = 1245184;
	char *SPI_data = IO_base + 176;
	char *SPI_run = IO_base + 177;
	char *SPI_busy = IO_base + 178;
	char *SPI_test_data = IO_base + 181;
	return *(SPI_test_data);
}

void SD_command(int command_index, int arg0, int arg1, int arg2, int arg3, int crc) {
	CS_NORMAL();
	CLK_NORMAL();
	delay();
	int SD_byte_0 = 0;
	int SD_byte_5 = 0;
	
	SD_byte_5 = SD_byte_5 & 127;
	SD_byte_5 = SD_byte_5 | 64;
	SD_byte_5 = SD_byte_5 | command_index;
	
	SD_byte_0 = crc | 1;
	
	SD_byte_0 = SD_byte_0 | 1;
	
	SPI_write(SD_byte_5);
	SPI_write(arg0);
	SPI_write(arg1);
	SPI_write(arg2);
	SPI_write(arg3);
	SPI_write(SD_byte_0);
	CS_DISABLE();
}

int SD_readResponse() {
	int timeout = 64;
	int result_byte = 255;
	CS_NORMAL();
	while (result_byte == 255) {
		timeout = timeout - 1;
		if (timeout == 0) {
			return 84;
		}
		SPI_write(255);
		result_byte = SPI_read();
		//print_hex(result_byte);
		//print_char(32);
	}
	return result_byte;
}

void SD_Power_Up() {
	CS_DISABLE();
	CLK_ALWAYS();
	for (int i = 0; i < 10; i = i + 1) {
		SPI_write(255);
	}
	CS_DISABLE();
	SPI_write(255);
	CLK_NORMAL();
}

void SD_goIdleState() {
	CS_DISABLE();
	SPI_write(255);
	CS_NORMAL();
	SPI_write(255);
	
	SD_command(0, 0, 0, 0, 149);
	int SPI_read_value = SD_readResponse();
	print_hex(SPI_read_value);
	print_char(32);
	
	SPI_write(255);
	CS_DISABLE();
	SPI_write(255);
	CS_NORMAL();
}

void SD_sendCMD8() {
	CS_DISABLE();
	SPI_write(255);
	CS_NORMAL();
	SPI_write(255);
	
	SD_command(8, 0, 0, 1, 170, 134);
	int result = SD_readResponse();
	print_hex(SPI_read());
	print_char(32);
	print_hex(SPI_read());
	print_char(32);
	print_hex(SPI_read());
	print_char(32);
	print_hex(SPI_read());
	print_char(32);
	SPI_write(255);
	CS_DISABLE();
	SPI_write(255);
}

void SD_sendCMD58() {
	CS_DISABLE();
	SPI_write(255);
	CS_NORMAL();
	SPI_write(255);
	
	SD_command(58, 0, 0, 0, 0, 0);
	int result = SD_readResponse();
	print_hex(SPI_read());
	print_char(32);
	print_hex(SPI_read());
	print_char(32);
	print_hex(SPI_read());
	print_char(32);
	print_hex(SPI_read());
	print_char(32);
	SPI_write(255);
	CS_DISABLE();
	SPI_write(255);
}

void SD_sendCMD55() {
	CS_DISABLE();
	SPI_write(255);
	CS_NORMAL();
	SPI_write(255);
	
	SD_command(55, 0, 0, 0, 0, 0);
	int result = SD_readResponse();
	print_hex(SPI_read());
	print_char(32);
	SPI_write(255);
	CS_DISABLE();
	SPI_write(255);
}

int SD_sendACMD41() {
	SD_sendCMD55();
	CS_DISABLE();
	SPI_write(255);
	CS_NORMAL();
	SPI_write(255);
	
	SD_command(41, 64, 0, 0, 0, 0);
	int result = SD_readResponse();
	print_hex(SPI_read());
	print_char(32);
	SPI_write(255);
	CS_DISABLE();
	SPI_write(255);
	return result;
}

void SD_sendCMD17(char *buffer_base, int LBA) {
	CS_DISABLE();
	SPI_write(255);
	CS_NORMAL();
	SPI_write(255);
	
	SD_command(17, 0, (LBA >> 16) & 255, (LBA >> 8) & 255, LBA & 255, 0);
	int result = SD_readResponse();
	if (result == 84) {
		return;
	}
	while (result != 254) {
		result = SD_readResponse();
	}
	for (int i = 0; i < 512; i = i + 1) {
		*(buffer_base + i) = SPI_read(); // read data to buffer
	}
	
	SPI_read(); // read CRC
	SPI_read();
	
	SPI_write(255);
	CS_DISABLE();
	SPI_write(255);
}

void SD_sendCMD24(char *buffer_base, int LBA) {
	CS_DISABLE();
	SPI_write(255);
	CS_NORMAL();
	SPI_write(255);
	
	SD_command(24, 0, (LBA >> 16) & 255, (LBA >> 8) & 255, LBA & 255, 0);
	int result = SD_readResponse();
	if (result == 84) {
		return;
	}
	//while (result != 254) {
	//	result = SD_readResponse();
	//}
	
	SPI_write(254); // start block token
	
	
	for (int i = 0; i < 512; i = i + 1) {
		 SPI_write(*(buffer_base + i)); // write sd-card from buffer
	}
	SD_readResponse();
	
	while (SPI_read() == 0) {
	}
	
	SPI_write(255);
	CS_DISABLE();
	SPI_write(255);
}

void main() {
	char *test_str = "Hello world\n";
	print(test_str);

	int SPI_read_value = 10;
	
	SPI_test_write(20);
	print_hex(SPI_test_read());
	print_char(32);
	
	SD_Power_Up();
	SD_goIdleState();
	delay();
	SD_sendCMD8();
	delay();
	SD_sendCMD58();
	delay();
	while (SPI_read_value > 0) {
		delay();
		SPI_read_value = SD_sendACMD41();
	}
	print_hex(SPI_read_value);
	SD_sendCMD58();
	//int buffer_base = 196608;
	int buffer_base = 0;
	for (int i = 0; i < 16; i = i + 1) {
		SD_sendCMD17(buffer_base + (i << 9), 841248 + i); // read sd-card test file
	}
	//while (1 == 1) {
	//	SPI_read();
	//}
    //asm("addi r1, r0, 0");
    //asm("lui r1, 3");
    //asm("jr r1");
	asm("jmp 0");
}
