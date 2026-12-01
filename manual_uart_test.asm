_main:
addi r1, r0, 131072 ;assembly_test
mvbi r2, [r1 + 0]
mvbi [r1 + 0], r2
jmp _main