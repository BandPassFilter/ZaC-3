// Emulator BIOS

// uart + 0 = read/write port
// uart + 1 = instant character
// uart + 2 = keyboard hit
// uart + 3 = uart status register

#include "sd_card_pio_lib.h"

void wait_uart(int offset, int value) {
    char *uart = 1245184;
    while (*(uart + offset) == value) {
    }
}

void print_char(char value) {
    char *uart = 1245184;
    wait_uart(4, 1);
    *uart = value;
}

char get_char() {
    char *uart = 1245184;
    wait_uart(3, 0);
	char return_char = *uart;
	*(uart + 1) = 0;
    return return_char;
}


char get_char_instant() {
    char *uart = 1245184;
    return *(uart + 1);
}

int keyboardhit() {
    char *uart = 1245184;
    return *(uart + 2);
}

void diskRead(int *buffer, int LBA_address) {
    int *disk_io = 1245440;
    //printString(output_str);
    //debug();
	SD_sendCMD17(buffer, LBA_address);
}

void diskWrite(char *buffer, int LBA_address) {
    //int *disk_io = 1245440;
    //printString(output_str);

    //*disk_io = LBA_address;
    //*(disk_io + 3) = 1; // start write to disk
    //for (int i = 0; i < 128; i = i + 1) {
    //   *(disk_io + 4) = *(buffer + i);
    //}
}
