lui fp, 3
addi sp, r0, 65532
lui sp, 3
addi ssp, r0, 65532
lui ssp, 4
addi dp, r0, 0
lui dp, 5
lui io, 19

jmp _main

_main:
subi sp, sp, 8
add fp, r0, sp
addi r4, r0, string_0
lui r4, _string_hi_adrs ;GET_32
movi [fp + 0], r4 ;SET

addi r4, r0, 0 ;GET_32
lui r4, 19 ;GET_32
movi [fp + 4], r4 ;SET

addi r4, r0, 42 ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

0_start:
movi r4, [fp + 0] ;GET
mvbi r4, [r4 + 0] ;GET
addi r5, r0, 0 ;GET
sub r1, r5, r4
jz 0_true
addi r4, r0, 1
jmp 0_end
0_true:
addi r4, r0, 0
jmp 0_end
0_end:
sub r4, r4, r0
jz 0_false
movi r4, [fp + 0] ;GET
mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r2, r0, r5
add r1, r0, r4
add r1, r1, r2
add r4, r0, r1 ;ADD_POINTER

movi [fp + 0], r4 ;SET

jmp 0_start
0_false:

halt

.asciiz string_0 = "Test string\n"
halt
