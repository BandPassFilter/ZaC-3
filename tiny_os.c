void wait_uart(int offset) {
    char *uart = 1245184;
    while (*(uart + offset) == 0) {
    }
}

void print_char(char value) {
    char *uart = 1245184;
    //wait_uart(4);
    *uart = value;
}

char get_char() {
    char *uart = 1245184;
    wait_uart(3);
    return *uart;
}

void print(char *str) {
    char *uart = 1245184;
    char current_char;
    while (*str > 0) {
        current_char = *str;
        print_char(current_char);
        str = str + 1;
    }
}

void main() {
	char *uart = 1245184;
	char current_char;
	int run = 1;
	print_char(62);
    char *serial_boot_str = "Tiny OS boot\n";
    print(serial_boot_str);
	while (run == 1) {
		current_char = get_char();
		print_char(current_char);
	}
	print_char(43);
}
