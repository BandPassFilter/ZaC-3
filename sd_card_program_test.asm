lui fp, 3
addi sp, r0, 65532
lui sp, 3
addi ssp, r0, 65532
lui ssp, 4
addi dp, r0, 0
lui dp, 5
lui io, 19

jmp _main

_print:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET


0_start:
movi r3, [fp + 16] ;GET
mvbi r3, [r3 + 0] ;GET
addi r4, r0, 0 ;GET
sub r1, r4, r3
jc 0_true
jz 0_false
addi r3, r0, 1
jmp 0_end
0_true:
addi r3, r0, 0
jmp 0_end
0_end:
sub r3, r3, r0
jz 0_false
movi r4, [fp + 16] ;GET
mvbi r4, [r4 + 0] ;GET
mvbi [fp + 4], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 4] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _print_char
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

movi r4, [fp + 16] ;GET
addi r5, r0, 1 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

movi [fp + 16], r4 ;SET

jmp 0_start
0_false:

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_wait_uart:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

1_start:
movi r3, [fp + 0] ;GET
movi r4, [fp + 12] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
movi r4, [fp + 16] ;GET
sub r1, r3, r4
jz 1_true
addi r3, r0, 0
jmp 1_end
1_true:
addi r3, r0, 1
jmp 1_end
1_end:
sub r3, r3, r0
jz 1_false
jmp 1_start
1_false:

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_print_char:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 1 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 4 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _wait_uart
addi sp, sp, 8
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

mvbi r4, [fp + 12] ;/GET
movi r5, [fp + 0] ;GET
mvbi [r5 + 0], r4 ;SET

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_main:
subi sp, sp, 8
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

addi r4, r0, 49 ;GET
movi r5, [fp + 0] ;GET
mvbi [r5 + 0], r4 ;SET

addi r4, r0, string_0
lui r4, _string_hi_adrs ;GET_32
movi [fp + 4], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 4] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _print
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

halt

.asciiz string_0 = "\nSD-card Hello World v2\n"
halt
