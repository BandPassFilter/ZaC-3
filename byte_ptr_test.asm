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
addi r4, r0, 2 ;GET_32
lui r4, 3 ;GET_32
movi [fp + 0], r4 ;SET


addi r4, r0, 1 ;GET
movi r5, [fp + 0] ;GET
mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 0] ;GET
mvbi r4, [r4 + 0] ;GET
mvbi [fp + 4], r4 ;SET

halt

halt
