asm(".org 131072");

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

void print_bcd(int x) {
    int bcd_a;
    int bcd_b;
    int temp_x;

    temp_x = x;
    bcd_a = 0;
    bcd_b = 0;

    int bcd_a_carry = 0;
    int bcd_b_carry = 0;

    for (int i = 0; i < 16; i = i + 1) {
        if ((bcd_a & 15) > 4) {
            bcd_a = bcd_a + 3;
        }
        if ((bcd_a & 240) > 64) {
            bcd_a = bcd_a + 48;
        }
        if ((bcd_a & 3840) > 1024) {
            bcd_a = bcd_a + 768;
        }
        if ((bcd_a & 61440) > 16384) {
            bcd_a = bcd_a + 12288;
        }
        if ((bcd_b & 15) > 4) {
            bcd_b = bcd_b + 3;
        }
        
        if ((temp_x & 32768) == 32768) {
            bcd_a_carry = 1;
        }
        if ((temp_x & 32768) == 0) {
            bcd_a_carry = 0;
        }
        if ((bcd_a & 32768) == 32768) {
            bcd_b_carry = 1;
        }
        if ((bcd_a & 32768) == 0) {
            bcd_b_carry = 0;
        }
        temp_x = temp_x << 1;
        bcd_a = bcd_a << 1;
        bcd_a = bcd_a | bcd_a_carry;
        bcd_b = bcd_b << 1;
        bcd_b = bcd_b | bcd_b_carry;
        

    }
        
    char temp_print = 0;
    int not_leading_zero = 0;

    temp_print = (bcd_b & 15) + 48;
    if (temp_print != 48) {
        not_leading_zero = 1;
        print_char(temp_print);
    }
    if (temp_print == 48 && not_leading_zero == 1) {
        print_char(temp_print);
    }

    for (i = 16; i > 0; i = i - 4) {
        temp_print = ((bcd_a >> (i - 4)) & 15) + 48;
        if (temp_print != 48) {
            not_leading_zero = 1;
            print_char(temp_print);
        }
        if (temp_print == 48 && not_leading_zero == 1) {
            print_char(temp_print);
        }
    }
}

void print_hex(int x) {
    char temp;
    char temp_b;
    temp = x >> 12;
    temp = temp & 15;
    temp_b = temp;
    temp = temp_b + 48;
    if (temp_b > 9) {
        temp = temp_b + 55;
    }
    print_char(temp);
    temp = x >> 8;
    temp = temp & 15;
    temp_b = temp;
    temp = temp_b + 48;
    if (temp_b > 9) {
        temp = temp_b + 55;
    }
    print_char(temp);
    temp = x >> 4;
    temp = temp & 15;
    temp_b = temp;
    temp = temp_b + 48;
    if (temp_b > 9) {
        temp = temp_b + 55;
    }
    print_char(temp);
    temp = x;
    temp = temp & 15;
    temp_b = temp;
    temp = temp_b + 48;
    if (temp_b > 9) {
        temp = temp_b + 55;
    }
    print_char(temp);
}



void cr() {
    char temp = 10;
    print_char(temp);
    temp = 13;
    print_char(temp);
}

int multiply(int a, int b) {
    int result = 0;
    for (int i = 0; i < b; i = i + 1) {
        result = result + a;
    }
    return result;
}

int divide(int a, int b) {
    int result = 0;
    int diff = a;
    while (diff < 32768) {
        diff = diff - b;
        result = result + 1;
    }
    return result;
}

int mod(int a, int b) {
    int result = 0;
    int diff = a;
    while (diff < 32768) {
        diff = diff - b;
        result = result + 1;
    }
    result = diff + b;
    return result;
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

void tab() {
    print_char(9);
}

void main() {
    print_char(42);
    int a = 3;
    int b = 2;
    int c = 1;
    int col = 0;
    cr();
    int not_prime = 0;
    char *end_str = "Finished!\n";
    while (a < 32768) {
        not_prime = 0;
        while (b < (a >> 1)) {
            c = mod(a, b);
            if (c == 0) {
                not_prime = 1;
            }
            b = b + 1;
        }
        if (not_prime == 0) {
            print_bcd(a);
            tab();
            col = col + 1;
            if (col == 8) {
                cr();
                col = 0;
            }
        }
        a = a + 1;
        b = 2;
    }
    cr();
    print(end_str);
}
