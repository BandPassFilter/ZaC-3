
void main() {
    char *x = "Hello world\n";
    char *uart = 131072;
    while (*x > 0) {
        *uart = *x;
        x = x + 1;
    }
}
