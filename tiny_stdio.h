asm(".org 131072");

void print(char *str) {
    char *uart = 1245184;
    char current_char;
    while (*str > 0) {
        current_char = *str;
        print_char(current_char);
        str = str + 1;
    }
}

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

int get_hex_int(char c) {
    char *debug = 9000000;
    //*debug = 0;
    char *hex_to_dec = "0123456789       :;<=>?";
    int number = *(hex_to_dec + c - 48) - 48;
    return number;
}

void print_hex(int x) {
    char temp;
    char temp_b;
    for (int i = 16; i > 0; i = i - 4) {
        temp = x >> (i - 4);
        temp = temp & 15;
        temp_b = temp;
        temp = temp_b + 48;
        if (temp_b > 9) {
            temp = temp_b + 55;
        }
        print_char(temp);
    }
}