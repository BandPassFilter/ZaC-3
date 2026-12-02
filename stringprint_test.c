asm(".org 131072");

void print_char(char value) {
    char *uart = 1245184;
    *uart = value;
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

void func() {
	char *string_c = "Test string_c\n";
    char *debug = 9000000;
    //*debug = 0;
	print(string_c);
}

void main() {
    char *string = "Test string\n";
    char *string_b = "Test string_b\n";
    print(string_b);
	func();
	
}
