//asm(".org 196608");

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

void main() {
    char *uart = 1245184;
    *uart = 49;
	char *test = "\nSD-card Hello World v2\n";
	print(test);
}
