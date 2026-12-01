asm(".org 131072");

void print_char(char x) {
    char *uart = 1245184;
    *uart = x;
}

void main() {
    char *test = 135168;
    char *uart = 1245184;
    
    *test = 53;
    *(test + 1) = 55;
    *(test + 2) = 56;
    *(test + 3) = 57;

    *uart = 48;
    *uart = 49;

    char current_char;
    current_char = 50;
    *uart = current_char;

    int current_int_char;
    current_int_char = 51;
    *uart = current_int_char;

    *uart = 52;

    *uart = *test;
	
	print_char(54);

    *uart = *(test + 1);
    *uart = *(test + 2);
    *uart = *(test + 3);

    *uart = 32;
	
	
}
