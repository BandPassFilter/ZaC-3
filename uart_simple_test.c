
void main() {
    char *uart = 1245184;
    *uart = 48;
	asm("addi r1, r0, 5");
	asm("addi r2, r0, 3");
	asm("add r3, r1, r2");
}
