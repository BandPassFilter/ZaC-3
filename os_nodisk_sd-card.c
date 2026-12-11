// OS for ZaC-3

// Todo:
// - When in the write command, only accept number-letter inputs, if it's a space or enter or whatever, then skip it. This is to allow simple
//   copy-pasting of HEX files into the terminal if you want to quickly load programs and data.
//
// - Change the "exit" key from write command from an enter to esc.
//
// - Implement run command, this would use my C-compiler specific "run" keyword which sets the program counter to the specified address.
//   Normally in modern C you would use a function pointer, but I don't have function pointers implemented in my C compiler, so I use this
//   method instead of just making my own special keywords.

//asm(".org 131072");

void wait_uart(int offset, int value) {
    char *uart = 1245184;
    while (*(uart + offset) == value) {
    }
}

void printChar(char value) {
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

void printString(char *str) {
    char *uart = 1245184;
    char current_char;
    while (*str > 0) {
        current_char = *str;
        printChar(current_char);
        str = str + 1;
    }
}

int get_int(char *shell_buf) {
    int shell_buf_offset = 0;
    int result = 0;
    int int_length = 0;
    //cr();
    while (*(shell_buf + shell_buf_offset) > 32) {
        //printChar(*(shell_buf + shell_buf_offset));
        shell_buf_offset = shell_buf_offset + 1;
        int_length = int_length + 1;
    }
    int_length = int_length << 2;
    for (int i = 0; i < int_length; i = i + 4) {
        shell_buf_offset = shell_buf_offset - 1;
        result = result + (get_hex_int(*(shell_buf + shell_buf_offset)) << i);
        
    }
    
    return result;
}

void print_int_hex(int x) {
    print_hex(x >> 16);
    print_hex(x & 65535);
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
        printChar(temp);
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
        printChar(temp);
    }
}

int get_hex_int(char c) {
    char *hex_to_dec = "0123456789       :;<=>?";
    int number = *(hex_to_dec + c - 48) - 48;
    return number;
}

//int compare_fixed_string(char *str_a, char *str_b, int size) {
//    int i = 0;
//    //printChar(43);
//    while ((i < size) && (*(str_a + i) == *(str_b + i))) {
//        i = i + 1;
//        //printChar(42);
//    }
//    if (i == size) {
//        return 1;
//    }
//    return 0;
//}

int compare_string(char *str_a, char *str_b) {
    int i = 0;

    while (*(str_a + i) == *(str_b + i)) {
        i = i + 1;
        if (*(str_b + i) == 0) {
            return 1;
        }
        
        if (*(str_a + i) == 32) {
            return 1;
        }
    }
    return 0;
}

void cls() {
    char *esc_vt100 = "[2J";
	char *cls_vt100 = "[H";
    printChar(27);
    printString(esc_vt100);
    printChar(27);
    printString(cls_vt100);
}


//void show_cursor() {
//    char *clear = "[?25h";
//    printChar(27);
//    printString(clear);
//}

void reset_shell(char *shell_buf) {
    
    //show_cursor();
    int shell_buf_offset = 0;
    while (shell_buf_offset < 256) {
        *(shell_buf + shell_buf_offset) = 0;
        shell_buf_offset = shell_buf_offset + 1;
    }
    char *prompt = ">";
    printString(prompt);
}

//int read_halfword_hex(char *string_buf) {
//    int offset = 0;
//    offset = offset + 1;
//    int input_a = 0;
//    char current_char = *(string_buf + offset);
//    input_a = (*(string_buf + offset) - 48) << 12;
//    offset = offset + 1;
//    input_a = input_a + ((*(string_buf + offset) - 48) << 8);
//    offset = offset + 1;
//    input_a = input_a + ((*(string_buf + offset) - 48) << 4);
//    offset = offset + 1;
//    input_a = input_a + (*(string_buf + offset) - 48);
//    offset = offset + 1;
//    return input_a;
//}

//int skip_space_old(char *shell_buf) {
//    int offset = 0;
//    while (*(shell_buf + offset) < 33) {
//        offset = offset + 1;
//    }
//    return offset;
//}

int skip_non_space(char *shell_buf, int shell_buf_offset) {
    int offset = shell_buf_offset;
    while (*(shell_buf + offset) > 32) {
        offset = offset + 1;
    }
    return offset;
}

void dump_command(char *shell_buf, int shell_buf_offset) {
    char *cr = "\n";
    char *space = " ";
    char *dump_success = "dump command detected\n";
    char *offset_str = "shell_buf_offset: ";
    char *debug = 9000000;
    //printString(dump_success);
    //printString(offset_str);
    //print_hex(shell_buf_offset);
    //printString(cr);
    shell_buf_offset = shell_buf_offset + 1;
    int input_a = 0;
    char current_char = *(shell_buf + shell_buf_offset);

    
    input_a = get_int(shell_buf + shell_buf_offset);
    shell_buf_offset = skip_non_space(shell_buf, shell_buf_offset);
    //print_int_hex(input_a);
    shell_buf_offset = shell_buf_offset + 1;

    int input_b = 0;
    input_b = get_int(shell_buf + shell_buf_offset);
    //cr();
    //print_int_hex(input_b);
    //cr();
    char *dump_ptr = input_a;
    int col_ctr = 0;
    while (dump_ptr < input_a + input_b) {
        if (((col_ctr - 1) & 7) == 7) {
            printChar(32);
        }
        if (((col_ctr - 1) & 15) == 15) {
            printString(cr);
            print_int_hex(dump_ptr);
            printChar(58);
            printChar(32);
            printChar(32);
            
        }
        print_hex_byte(*dump_ptr);
        printChar(32);
        col_ctr = col_ctr + 1;
        dump_ptr = dump_ptr + 1;
        if ((dump_ptr > input_a) && (((col_ctr - 1) & 15) == 15)) {
            //printString(cr);
            col_ctr = 0;
            while (col_ctr < 16) {
                char dump_char = *(dump_ptr + col_ctr - 16);
                if (dump_char > 31 && dump_char < 127) {
                    printChar(dump_char);
                }
                if (dump_char < 32 || dump_char > 126) {
                    printChar(46);
                }
                col_ctr = col_ctr + 1;
            }
        }
    }
    printString(cr);
}

void write_command(char *shell_buf, int shell_buf_offset) {
    char *write_str = "write command detected\n";
    char *cr = "\n";
    printString(write_str);
    shell_buf_offset = shell_buf_offset + 1;
    int input_a = 0;
    char current_char = *(shell_buf + shell_buf_offset);
    // 32-bit address input

    //for (int i = 32; i > 0; i = i - 4) {
    //    input_a = input_a + get_hex_int(*(shell_buf + shell_buf_offset)) << (i - 4);
    //    shell_buf_offset = shell_buf_offset + 1;
    //}

    input_a = get_int(shell_buf + shell_buf_offset);

    char *write_ptr = input_a;
    int display_ptr = write_ptr;
    char write_value = 0;
    int run = 1;
    char input_char_a = 0;
    char input_char_b = 0;
    char input_char_c = 0;
    char *hex_to_dec = "0123456789       :;<=>?";
    while (run == 1) {
        display_ptr = write_ptr;
        print_int_hex(display_ptr);
        printChar(58);
        printChar(32);
        if (run == 1) {
            input_char_a = get_char();
        }
        if (input_char_a == 13) {
            run = 0;
        }
        if (run == 1) {
            printChar(input_char_a);
            input_char_b = get_char();
            printChar(input_char_b);
        }
        input_char_c = get_char();
        if (input_char_c == 13) {
            run = 0;
        }
        if (run == 1) {
            write_value = 0;
            write_value = get_hex_int(input_char_a) << 4;
            write_value = write_value + get_hex_int(input_char_b);
            printChar(32);
			*write_ptr = write_value;
			print_hex_byte(*write_ptr);
            write_ptr = write_ptr + 1;
        }


        
        printString(cr);
    }
}

void run_command(char *shell_buf, int shell_buf_offset) {
    char *run_str = "run command detected\n";
    int run_address = 131072;
    //char *debug = 9000000;
    printString(run_str);
    //$run run_address;
    asm("addi r1, r0, 0");
    asm("lui r1, 2");
    asm("jr r1");
}





//void makeUppercase(char *string) {
//    int i = 0;
//    while ((i < 256) && ((*(string + i) != 0))) {
//        if ((*(string + i) > 96) && (*(string + i) < 123)) {
//            *(string + i) = *(string + i) - 32;
//        }
//        i = i + 1;
//    }
//}


//int skip_space(char *shell_buf, int shell_buf_offset) {
//    int i = shell_buf_offset;
//    while ((i < 256) && ((*(shell_buf + i)) == 32)) {
//        i = i + 1;
//    }
//    return i;
//}

void reset() {
    char *reset_start = 458752;
    for (int i = 0; i < 65536; i = i + 1) {
        *(reset_start + i) = 0;
    }
}

void shell() {
	char *dump_str = "dump";
    char *write_str = "write";
    char *run_str = "run";
    //char *mount_str = "mount";
    //char *dir_str = "dir";
    //char *open_str = "open";
    //char *close_str = "close";
    //char *filerd_str = "filerd";
    //char *filewr_str = "filewr";
    //char *searchfile_str = "search";
    //char *run_prg_str = "./";
    int mount_values = 0;

    char *output_str = "Typed string is: ";
    char *invalid_command_str = "Invalid command\n";
    char *cr_string = "\ncarriage return\n";
	char *shell_buf = 400000;
    char *cr = "\n";
    char space = 32;
    char bs = 8;

	int SHELL_BUF_SIZE = 256;

    int shell_buf_offset = 0;
	
    int do_loop = 1;
    reset_shell(shell_buf);
    while (do_loop == 1) {
        char temp = get_char();
        if (temp > 31) {
		    *(shell_buf + shell_buf_offset) = temp;
            printChar(*(shell_buf + shell_buf_offset));
            shell_buf_offset = shell_buf_offset + 1;
        }
        if (shell_buf_offset > 255) {
            shell_buf_offset = 0;
        }
        if (temp == 8) {
            if (shell_buf_offset > 0) {
                shell_buf_offset = shell_buf_offset - 1;
                *(shell_buf + shell_buf_offset) = 0;
                printChar(bs);
                printChar(space);
                printChar(bs);
            }
        }
        if (temp == 13) {
            int result = 0;
            int command_success = 0;
            shell_buf = 400000;
            
            printString(cr);
            if (shell_buf_offset > 0) {
                
                result = compare_string(shell_buf, dump_str);
                if (result == 1) {
                    shell_buf_offset = 4;
                    dump_command(shell_buf, shell_buf_offset);
                    command_success = 1;
                }
                result = compare_string(shell_buf, write_str);
                if (result == 1) {
                    shell_buf_offset = 5;
                    write_command(shell_buf, shell_buf_offset);
                    command_success = 1;
                }
                result = compare_string(shell_buf, run_str);
                if (result == 1) {
                    shell_buf_offset = 3;
                    run_command();
                    command_success = 1;
                }
                if (command_success == 0) {
                    printString(invalid_command_str);
                }
            }
            shell_buf_offset = 0;
            reset_shell(shell_buf);
        }
    }
    char *end = "end\n";
    printString(end);
}

void copyRAM() {
    char *i = 0;
    //for (i = 0; i < 131072; i = i + 1) {
    //    *i = *i; // copy ROM to RAM
    //}
    char *RAM_mode = 1245696;
    *RAM_mode = 1;
	char *test = 1245184 + 16;
	char *x = "RAM Mode: ";
	printString(x);
	print_hex_byte(*test);
}

void main() {
	char *uart = 1245184;
	*uart = 42;
    //asm("addi sys, r0, _system_call");
    char *x = "\nZaC-3 OS v0.31 SD-Card\n";
	cls();
    copyRAM();
    printString(x);
    reset();
    //mount_command();
	//get_char();
	shell();
}
