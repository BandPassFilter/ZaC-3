void print_char(char value) {
    char *uart = 1245184;
    *uart = value;
	*(uart + 2) = 0;
}

char get_char() {
    char *uart = 1245184;
    wait_uart(3);
	char return_value = *uart;
	*(uart + 1) = 0;
    return return_value;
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

void print_hex_byte(char x) {
    char temp;
    char temp_b;
    for (int i = 8; i > 0; i = i - 4) {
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

void print_int_hex(int x) {
    print_hex(x >> 16);
    print_hex(x & 65535);
}

void wait_uart(int offset) {
    char *uart = 1245184;
    while (*(uart + offset) == 0) {
    }
}


int get_hex_int(char c) {
    char *hex_to_dec = "0123456789       :;<=>?";
    int number = *(hex_to_dec + c - 48) - 48;
    return number;
}

void makeUppercase(char character) {
    int i = 0;
	if ((character > 96) && (character < 123)) {
		return character - 32;
	}
	return character;
}

void write_command(int size) {
    char *write_str = "write command detected\n";
    char *cr = "\n";
    print(write_str);
    //shell_buf_offset = shell_buf_offset + 1;
    int input_a = 0;
    //char current_char = *(shell_buf + shell_buf_offset);
    // 32-bit address input

    //for (int i = 32; i > 0; i = i - 4) {
    //    input_a = input_a + get_hex_int(*(shell_buf + shell_buf_offset)) << (i - 4);
    //    shell_buf_offset = shell_buf_offset + 1;
    //}

    //input_a = get_int(shell_buf + shell_buf_offset);

    input_a = 131072;

    char *write_ptr = input_a;
    int display_ptr = write_ptr;
    char write_value = 0;
    int run = 1;
    char input_char_a = 0;
    char input_char_b = 0;
    char input_char_c = 0;
    char *hex_to_dec = "0123456789       :;<=>?";
	int current_size = 0;
	int current_sub_size = 0;
	print_int_hex(display_ptr);
	print_char(32);
	print_hex_byte(*write_ptr);
	print_char(58);
	print_char(32);
    while (run == 1) {
        display_ptr = write_ptr;
        //print_int_hex(display_ptr);
		//print_char(32);
		//print_hex_byte(*write_ptr);
        //print_char(58);
        //print_char(32);
        if (run == 1) {
            input_char_a = get_char();
			while (input_char_a == 32) {
				input_char_a = get_char();
			}
        }
        if (input_char_a == 13) {
            run = 0;
        }
        if (run == 1) {
            //print_char(input_char_a);
            input_char_b = get_char();
			while (input_char_b == 32) {
				input_char_b = get_char();
			}
            //print_char(input_char_b);
        }
        //input_char_c = get_char();
        //if (input_char_c == 13) {
        //    run = 0;
        //}
        if (run == 1) {
			print_char(32);
            write_value = 0;
			//write_value = input_char_a;
            write_value = get_hex_int(input_char_a) << 4;
            write_value = write_value + get_hex_int(input_char_b);
            *write_ptr = write_value;
			char test_write;
			test_write = *write_ptr;
			print_hex_byte(test_write);
            write_ptr = write_ptr + 1;
			current_size = current_size + 1;
			current_sub_size = current_sub_size + 1;
			if (current_size == size) {
				return;
			}
			//if (current_sub_size == 16) {
				//print_char(46);
				//current_sub_size = 0;
			//}
        }


        //print_hex_byte(write_value);
        //print(cr);
    }
}

void reset() {
	char *uart = 1245184;
    char *reset_start = 131072;
    for (int i = 0; i < 131072; i = i + 1) {
        *(reset_start + i) = *(reset_start + i);
    }
	//*(uart + 512) = 1;
}

void main() {
	char *uart = 1245184;
	*uart = 42;
	char *cr = "\n";
    char *serial_boot_str = "Serial boot\n";
	char *run_str = "Running in RAM\n";
	char *run_str_2 = "Running in RAM\n";
	char *enter_size_str = "Enter size hex: ";
	reset();
    print(serial_boot_str);
	print(enter_size_str);
	int size = 0;
	char current_char = get_char();
	char print_curr_char = current_char;
	while (current_char != 13) {
		print_char(current_char);
		size = size << 4;
		size = size + get_hex_int(current_char);
		//print_int_hex(size);
		//print(cr);
		//print_char(0);
		current_char = get_char();
		//print_curr_char = current_char;
	}
	print(cr);
	print_int_hex(size);
	print(cr);
    write_command(size);
    print(run_str);
	//*(uart + 512) = 1;
	asm("jmp 131072");
	
	print(run_str_2);
}