lui fp, 3
addi sp, r0, 65532
lui sp, 3
addi ssp, r0, 65532
lui ssp, 4
addi dp, r0, 0
lui dp, 5
lui io, 19

jmp _main

.org 131072

_print_char:
subi sp, sp, 4
movi [sp + 0], fp
subi sp, sp, 4
movi [sp + 0], ra
subi sp, sp, 4
add fp, r0, sp
addi r4, r0, 0 ;GET_32
lui r4, 19 ;GET_32
movi [fp + 0], r4 ;SET

mvbi r4, [fp + 12] ;/GET
movi r5, [fp + 0] ;GET
mvbi [r5 + 0], r4 ;SET

addi sp, sp, 4
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

_main:
subi sp, sp, 16
add fp, r0, sp
addi r4, r0, 4096 ;GET_32
lui r4, 2 ;GET_32
movi [fp + 0], r4 ;SET

addi r4, r0, 0 ;GET_32
lui r4, 19 ;GET_32
movi [fp + 4], r4 ;SET

addi r4, r0, 53 ;GET
movi r5, [fp + 0] ;GET
mvbi [r5 + 0], r4 ;SET

addi r4, r0, 55 ;GET
movi r5, [fp + 0] ;GET
addi r6, r0, 1 ;GET
add r2, r0, r6
add r1, r0, r5
add r1, r1, r2
add r5, r0, r1 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET

addi r4, r0, 56 ;GET
movi r5, [fp + 0] ;GET
addi r6, r0, 2 ;GET
add r2, r0, r6
add r1, r0, r5
add r1, r1, r2
add r5, r0, r1 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET

addi r4, r0, 57 ;GET
movi r5, [fp + 0] ;GET
addi r6, r0, 3 ;GET
add r2, r0, r6
add r1, r0, r5
add r1, r1, r2
add r5, r0, r1 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET

addi r4, r0, 48 ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

addi r4, r0, 49 ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET


addi r4, r0, 50 ;GET
mvbi [fp + 8], r4 ;SET

mvbi r4, [fp + 8] ;/GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET


addi r4, r0, 51 ;GET
movi [fp + 12], r4 ;SET

movi r4, [fp + 12] ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

addi r4, r0, 52 ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 0] ;GET
mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi [sp + 0], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r4, r0, 54 ;GET
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _print_char
addi sp, sp, 4
movi r4, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r4, r0, r1 ;RETURN_SET

movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r2, r0, r5
add r1, r0, r4
add r1, r1, r2
add r4, r0, r1 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 2 ;GET
add r2, r0, r5
add r1, r0, r4
add r1, r1, r2
add r4, r0, r1 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 3 ;GET
add r2, r0, r5
add r1, r0, r4
add r1, r1, r2
add r4, r0, r1 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

addi r4, r0, 32 ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

halt

halt
