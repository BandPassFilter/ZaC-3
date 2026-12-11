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
subi sp, sp, 4
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

addi r4, r0, 48 ;GET
movi r5, [fp + 0] ;GET
mvbi [r5 + 0], r4 ;SET

addi r1, r0, 5

addi r2, r0, 3

add r3, r1, r2

halt

halt
