


void main() {
    char *string = "Test string\n";
    char *uart = 1245184;

    *uart = 42;

    while (*string != 0) {
        *uart = *string;
        string = string + 1;
    }

    //current_char = 44;
    //*uart = current_char;
    //*uart = 32;
}
