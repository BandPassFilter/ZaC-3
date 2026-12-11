lui fp, 3
addi sp, r0, 65532
lui sp, 3
addi ssp, r0, 65532
lui ssp, 4
addi dp, r0, 0
lui dp, 5
lui io, 19

jmp _main

_wait_uart:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

0_start:
movi r3, [fp + 0] ;GET
movi r4, [fp + 12] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
movi r4, [fp + 16] ;GET
sub r1, r3, r4
jz 0_true
addi r3, r0, 0
jmp 0_end
0_true:
addi r3, r0, 1
jmp 0_end
0_end:
sub r3, r3, r0
jz 0_false
jmp 0_start
0_false:

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_printChar:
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

_get_char:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 3 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _wait_uart
addi sp, sp, 8
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

movi r3, [fp + 0] ;GET
mvbi r3, [r3 + 0] ;GET
mvbi [fp + 4], r3 ;SET

addi r4, r0, 0 ;GET
movi r5, [fp + 0] ;GET
addi r6, r0, 1 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET

mvbi r4, [fp + 4] ;/GET
add r1, r0, r4
addi sp, sp, 8
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_printString:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET


1_start:
movi r3, [fp + 16] ;GET
mvbi r3, [r3 + 0] ;GET
addi r4, r0, 0 ;GET
sub r1, r4, r3
jc 1_true
jz 1_false
addi r3, r0, 1
jmp 1_end
1_true:
addi r3, r0, 0
jmp 1_end
1_end:
sub r3, r3, r0
jz 1_false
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
jal _printChar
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

jmp 1_start
1_false:

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_get_int:
subi sp, sp, 24
movi [sp + 20], fp
movi [sp + 16], ra
add fp, r0, sp
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 4], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 8], r3 ;SET

2_start:
movi r3, [fp + 24] ;GET
movi r4, [fp + 0] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
addi r4, r0, 32 ;GET
sub r1, r4, r3
jc 2_true
jz 2_false
addi r3, r0, 1
jmp 2_end
2_true:
addi r3, r0, 0
jmp 2_end
2_end:
sub r3, r3, r0
jz 2_false
movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

movi r4, [fp + 8] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 8], r4 ;SET

jmp 2_start
2_false:

movi r4, [fp + 8] ;GET
addi r5, r0, 2 ;GET
sl r4, r4, r5 ;LEFT_SHIFT

movi [fp + 8], r4 ;SET


;for_init
addi r3, r0, 0 ;GET
movi [fp + 12], r3 ;SET
3_start:

;for_condition
movi r3, [fp + 12] ;GET
movi r4, [fp + 8] ;GET
sub r1, r3, r4
jc 3_true
jz 3_false
addi r3, r0, 1
jmp 3_end
3_true:
addi r3, r0, 0
jmp 3_end
3_end:
sub r1, r1, r0
jz 3_false

;for_body
movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
sub r4, r4, r5 ;SUB

movi [fp + 0], r4 ;SET

movi r4, [fp + 4] ;GET
subi sp, sp, 12
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r5, [fp + 24] ;GET
movi r6, [fp + 0] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET_MEMORY
movi [sp + 0], r5 ;SET
;CALL_PARAM_END
jal _get_hex_int
addi sp, sp, 4
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 12
add r5, r0, r1 ;RETURN_SET
movi r6, [fp + 12] ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET


;for_iter
movi r4, [fp + 12] ;GET
addi r5, r0, 4 ;GET
add r4, r4, r5 ;ADD

movi [fp + 12], r4 ;SET
jmp 3_start
3_false:

movi r4, [fp + 4] ;GET
add r1, r0, r4
addi sp, sp, 16
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 24
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_print_int_hex:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 8] ;GET
addi r4, r0, 16 ;GET
sr r3, r3, r4 ;RIGHT_SHIFT

movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _print_hex
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 8] ;GET
addi r4, r0, 65535 ;GET
and r3, r3, r4 ;BITWISE_AND

movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _print_hex
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_print_hex:
subi sp, sp, 20
movi [sp + 16], fp
movi [sp + 12], ra
add fp, r0, sp



;for_init
addi r3, r0, 16 ;GET
movi [fp + 8], r3 ;SET
4_start:

;for_condition
movi r3, [fp + 8] ;GET
addi r4, r0, 0 ;GET
sub r1, r4, r3
jc 4_true
jz 4_false
addi r3, r0, 1
jmp 4_end
4_true:
addi r3, r0, 0
jmp 4_end
4_end:
sub r1, r1, r0
jz 4_false

;for_body
movi r4, [fp + 20] ;GET
movi r5, [fp + 8] ;GET
addi r6, r0, 4 ;GET
sub r5, r5, r6 ;SUB

sr r4, r4, r5 ;RIGHT_SHIFT

mvbi [fp + 0], r4 ;SET

mvbi r4, [fp + 0] ;/GET
addi r5, r0, 15 ;GET
and r4, r4, r5 ;BITWISE_AND

mvbi [fp + 0], r4 ;SET

mvbi r4, [fp + 0] ;/GET
mvbi [fp + 4], r4 ;SET

mvbi r4, [fp + 4] ;/GET
addi r5, r0, 48 ;GET
add r4, r4, r5 ;ADD

mvbi [fp + 0], r4 ;SET

mvbi r4, [fp + 4] ;/GET
addi r5, r0, 9 ;GET
sub r1, r5, r4
jc 5_true
jz 5_false
addi r4, r0, 1
jmp 5_end
5_true:
addi r4, r0, 0
jmp 5_end
5_end:
sub r4, r4, r0
jz 5_false
mvbi r4, [fp + 4] ;/GET
addi r5, r0, 55 ;GET
add r4, r4, r5 ;ADD

mvbi [fp + 0], r4 ;SET

5_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 0] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printChar
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET


;for_iter
movi r4, [fp + 8] ;GET
addi r5, r0, 4 ;GET
sub r4, r4, r5 ;SUB

movi [fp + 8], r4 ;SET
jmp 4_start
4_false:

addi sp, sp, 20
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_print_hex_byte:
subi sp, sp, 20
movi [sp + 16], fp
movi [sp + 12], ra
add fp, r0, sp



;for_init
addi r3, r0, 8 ;GET
movi [fp + 8], r3 ;SET
6_start:

;for_condition
movi r3, [fp + 8] ;GET
addi r4, r0, 0 ;GET
sub r1, r4, r3
jc 6_true
jz 6_false
addi r3, r0, 1
jmp 6_end
6_true:
addi r3, r0, 0
jmp 6_end
6_end:
sub r1, r1, r0
jz 6_false

;for_body
mvbi r4, [fp + 20] ;/GET
movi r5, [fp + 8] ;GET
addi r6, r0, 4 ;GET
sub r5, r5, r6 ;SUB

sr r4, r4, r5 ;RIGHT_SHIFT

mvbi [fp + 0], r4 ;SET

mvbi r4, [fp + 0] ;/GET
addi r5, r0, 15 ;GET
and r4, r4, r5 ;BITWISE_AND

mvbi [fp + 0], r4 ;SET

mvbi r4, [fp + 0] ;/GET
mvbi [fp + 4], r4 ;SET

mvbi r4, [fp + 4] ;/GET
addi r5, r0, 48 ;GET
add r4, r4, r5 ;ADD

mvbi [fp + 0], r4 ;SET

mvbi r4, [fp + 4] ;/GET
addi r5, r0, 9 ;GET
sub r1, r5, r4
jc 7_true
jz 7_false
addi r4, r0, 1
jmp 7_end
7_true:
addi r4, r0, 0
jmp 7_end
7_end:
sub r4, r4, r0
jz 7_false
mvbi r4, [fp + 4] ;/GET
addi r5, r0, 55 ;GET
add r4, r4, r5 ;ADD

mvbi [fp + 0], r4 ;SET

7_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 0] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printChar
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET


;for_iter
movi r4, [fp + 8] ;GET
addi r5, r0, 4 ;GET
sub r4, r4, r5 ;SUB

movi [fp + 8], r4 ;SET
jmp 6_start
6_false:

addi sp, sp, 20
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_get_hex_int:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, string_0
lui r3, _string_hi_adrs ;GET_32
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
mvbi r4, [fp + 16] ;/GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

addi r4, r0, 48 ;GET
sub r3, r3, r4 ;SUB

mvbi r3, [r3 + 0] ;GET
addi r4, r0, 48 ;GET
sub r3, r3, r4 ;SUB

movi [fp + 4], r3 ;SET

movi r3, [fp + 4] ;GET
add r1, r0, r3
addi sp, sp, 8
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_compare_string:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET

8_start:
movi r3, [fp + 12] ;GET
movi r4, [fp + 0] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
movi r4, [fp + 16] ;GET
movi r5, [fp + 0] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
sub r1, r3, r4
jz 8_true
addi r3, r0, 0
jmp 8_end
8_true:
addi r3, r0, 1
jmp 8_end
8_end:
sub r3, r3, r0
jz 8_false
movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

movi r4, [fp + 16] ;GET
movi r5, [fp + 0] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
addi r5, r0, 0 ;GET
sub r1, r4, r5
jz 9_true
addi r4, r0, 0
jmp 9_end
9_true:
addi r4, r0, 1
jmp 9_end
9_end:
sub r4, r4, r0
jz 9_false
addi r3, r0, 1 ;GET
add r1, r0, r3
addi sp, sp, 4
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

9_false:

movi r4, [fp + 12] ;GET
movi r5, [fp + 0] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
addi r5, r0, 32 ;GET
sub r1, r4, r5
jz 10_true
addi r4, r0, 0
jmp 10_end
10_true:
addi r4, r0, 1
jmp 10_end
10_end:
sub r4, r4, r0
jz 10_false
addi r3, r0, 1 ;GET
add r1, r0, r3
addi sp, sp, 4
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

10_false:

jmp 8_start
8_false:

addi r4, r0, 0 ;GET
add r1, r0, r4
addi sp, sp, 4
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_cls:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, string_1
lui r3, _string_hi_adrs ;GET_32
movi [fp + 0], r3 ;SET

addi r3, r0, string_2
lui r3, _string_hi_adrs ;GET_32
movi [fp + 4], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 27 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 0] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 27 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 4] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_reset_shell:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET

11_start:
movi r3, [fp + 0] ;GET
addi r4, r0, 256 ;GET
sub r1, r3, r4
jc 11_true
jz 11_false
addi r3, r0, 1
jmp 11_end
11_true:
addi r3, r0, 0
jmp 11_end
11_end:
sub r3, r3, r0
jz 11_false
addi r4, r0, 0 ;GET
movi r5, [fp + 16] ;GET
movi r6, [fp + 0] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

jmp 11_start
11_false:

addi r4, r0, string_3
lui r4, _string_hi_adrs ;GET_32
movi [fp + 4], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 4] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_skip_non_space:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
movi r3, [fp + 16] ;GET
movi [fp + 0], r3 ;SET

12_start:
movi r3, [fp + 12] ;GET
movi r4, [fp + 0] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
addi r4, r0, 32 ;GET
sub r1, r4, r3
jc 12_true
jz 12_false
addi r3, r0, 1
jmp 12_end
12_true:
addi r3, r0, 0
jmp 12_end
12_end:
sub r3, r3, r0
jz 12_false
movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

jmp 12_start
12_false:

movi r4, [fp + 0] ;GET
add r1, r0, r4
addi sp, sp, 4
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_dump_command:
subi sp, sp, 52
movi [sp + 48], fp
movi [sp + 44], ra
add fp, r0, sp
addi r3, r0, string_4
lui r3, _string_hi_adrs ;GET_32
movi [fp + 0], r3 ;SET

addi r3, r0, string_5
lui r3, _string_hi_adrs ;GET_32
movi [fp + 4], r3 ;SET

addi r3, r0, string_6
lui r3, _string_hi_adrs ;GET_32
movi [fp + 8], r3 ;SET

addi r3, r0, string_7
lui r3, _string_hi_adrs ;GET_32
movi [fp + 12], r3 ;SET

addi r3, r0, 21568 ;GET_32
lui r3, 137 ;GET_32
movi [fp + 16], r3 ;SET

movi r4, [fp + 56] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 56], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 20], r4 ;SET

movi r4, [fp + 52] ;GET
movi r5, [fp + 56] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
mvbi [fp + 24], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 52] ;GET
movi r5, [fp + 56] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _get_int
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 20], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 52] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_non_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 56], r4 ;SET

movi r4, [fp + 56] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 56], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 28], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 52] ;GET
movi r5, [fp + 56] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _get_int
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 28], r4 ;SET

movi r4, [fp + 20] ;GET
movi [fp + 32], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 36], r4 ;SET

13_start:
movi r4, [fp + 32] ;GET
movi r5, [fp + 20] ;GET
movi r6, [fp + 28] ;GET
add r5, r5, r6 ;ADD

sub r1, r4, r5
jc 13_true
jz 13_false
addi r4, r0, 1
jmp 13_end
13_true:
addi r4, r0, 0
jmp 13_end
13_end:
sub r4, r4, r0
jz 13_false
movi r3, [fp + 36] ;GET
addi r4, r0, 1 ;GET
sub r3, r3, r4 ;SUB

addi r4, r0, 7 ;GET
and r3, r3, r4 ;BITWISE_AND

addi r4, r0, 7 ;GET
sub r1, r3, r4
jz 14_true
addi r3, r0, 0
jmp 14_end
14_true:
addi r3, r0, 1
jmp 14_end
14_end:
sub r3, r3, r0
jz 14_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 32 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

14_false:

movi r3, [fp + 36] ;GET
addi r4, r0, 1 ;GET
sub r3, r3, r4 ;SUB

addi r4, r0, 15 ;GET
and r3, r3, r4 ;BITWISE_AND

addi r4, r0, 15 ;GET
sub r1, r3, r4
jz 15_true
addi r3, r0, 0
jmp 15_end
15_true:
addi r3, r0, 1
jmp 15_end
15_end:
sub r3, r3, r0
jz 15_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 0] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 32] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _print_int_hex
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 58 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 32 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 32 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

15_false:

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 32] ;GET
mvbi r3, [r3 + 0] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _print_hex_byte
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 32 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

movi r4, [fp + 36] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 36], r4 ;SET

movi r4, [fp + 32] ;GET
addi r5, r0, 1 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

movi [fp + 32], r4 ;SET

movi r4, [fp + 32] ;GET
movi r5, [fp + 20] ;GET
sub r1, r5, r4
jc 16_true
jz 16_false
addi r4, r0, 1
jmp 16_end
16_true:
addi r4, r0, 0
jmp 16_end
16_end:
movi r5, [fp + 36] ;GET
addi r6, r0, 1 ;GET
sub r5, r5, r6 ;SUB

addi r6, r0, 15 ;GET
and r5, r5, r6 ;BITWISE_AND

addi r6, r0, 15 ;GET
sub r1, r5, r6
jz 17_true
addi r5, r0, 0
jmp 17_end
17_true:
addi r5, r0, 1
jmp 17_end
17_end:
and r4, r4, r5 ;LOGICAL_AND

sub r4, r4, r0
jz 16_false
addi r4, r0, 0 ;GET
movi [fp + 36], r4 ;SET

18_start:
movi r4, [fp + 36] ;GET
addi r5, r0, 16 ;GET
sub r1, r4, r5
jc 18_true
jz 18_false
addi r4, r0, 1
jmp 18_end
18_true:
addi r4, r0, 0
jmp 18_end
18_end:
sub r4, r4, r0
jz 18_false
movi r3, [fp + 32] ;GET
movi r4, [fp + 36] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

addi r4, r0, 16 ;GET
sub r3, r3, r4 ;SUB

mvbi r3, [r3 + 0] ;GET
mvbi [fp + 40], r3 ;SET

mvbi r3, [fp + 40] ;/GET
addi r4, r0, 31 ;GET
sub r1, r4, r3
jc 19_true
jz 19_false
addi r3, r0, 1
jmp 19_end
19_true:
addi r3, r0, 0
jmp 19_end
19_end:
mvbi r4, [fp + 40] ;/GET
addi r5, r0, 127 ;GET
sub r1, r4, r5
jc 20_true
jz 20_false
addi r4, r0, 1
jmp 20_end
20_true:
addi r4, r0, 0
jmp 20_end
20_end:
and r3, r3, r4 ;LOGICAL_AND

sub r3, r3, r0
jz 19_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r3, [fp + 40] ;GET_MEMORY
mvbi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

19_false:

mvbi r3, [fp + 40] ;/GET
addi r4, r0, 32 ;GET
sub r1, r3, r4
jc 21_true
jz 21_false
addi r3, r0, 1
jmp 21_end
21_true:
addi r3, r0, 0
jmp 21_end
21_end:
mvbi r4, [fp + 40] ;/GET
addi r5, r0, 126 ;GET
sub r1, r5, r4
jc 22_true
jz 22_false
addi r4, r0, 1
jmp 22_end
22_true:
addi r4, r0, 0
jmp 22_end
22_end:
or r3, r3, r4 ;LOGICAL_OR

sub r3, r3, r0
jz 21_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 46 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

21_false:

movi r4, [fp + 36] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 36], r4 ;SET

jmp 18_start
18_false:

16_false:

jmp 13_start
13_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 0] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi sp, sp, 52
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_write_command:
subi sp, sp, 56
movi [sp + 52], fp
movi [sp + 48], ra
add fp, r0, sp
addi r3, r0, string_8
lui r3, _string_hi_adrs ;GET_32
movi [fp + 0], r3 ;SET

addi r3, r0, string_9
lui r3, _string_hi_adrs ;GET_32
movi [fp + 4], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 0] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

movi r4, [fp + 60] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 60], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 8], r4 ;SET

movi r4, [fp + 56] ;GET
movi r5, [fp + 60] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
mvbi [fp + 12], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 56] ;GET
movi r5, [fp + 60] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _get_int
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 8], r4 ;SET

movi r4, [fp + 8] ;GET
movi [fp + 16], r4 ;SET

movi r4, [fp + 16] ;GET
movi [fp + 20], r4 ;SET

addi r4, r0, 0 ;GET
mvbi [fp + 24], r4 ;SET

addi r4, r0, 1 ;GET
movi [fp + 28], r4 ;SET

addi r4, r0, 0 ;GET
mvbi [fp + 32], r4 ;SET

addi r4, r0, 0 ;GET
mvbi [fp + 36], r4 ;SET

addi r4, r0, 0 ;GET
mvbi [fp + 40], r4 ;SET

addi r4, r0, string_10
lui r4, _string_hi_adrs ;GET_32
movi [fp + 44], r4 ;SET

23_start:
movi r4, [fp + 28] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 23_true
addi r4, r0, 0
jmp 23_end
23_true:
addi r4, r0, 1
jmp 23_end
23_end:
sub r4, r4, r0
jz 23_false
movi r4, [fp + 16] ;GET
movi [fp + 20], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 20] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _print_int_hex
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r4, r0, 58 ;GET
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r4, r0, 32 ;GET
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

movi r4, [fp + 28] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 24_true
addi r4, r0, 0
jmp 24_end
24_true:
addi r4, r0, 1
jmp 24_end
24_end:
sub r4, r4, r0
jz 24_false
subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _get_char
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
mvbi [fp + 32], r4 ;SET

24_false:

mvbi r4, [fp + 32] ;/GET
addi r5, r0, 13 ;GET
sub r1, r4, r5
jz 25_true
addi r4, r0, 0
jmp 25_end
25_true:
addi r4, r0, 1
jmp 25_end
25_end:
sub r4, r4, r0
jz 25_false
addi r4, r0, 0 ;GET
movi [fp + 28], r4 ;SET

25_false:

movi r4, [fp + 28] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 26_true
addi r4, r0, 0
jmp 26_end
26_true:
addi r4, r0, 1
jmp 26_end
26_end:
sub r4, r4, r0
jz 26_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r3, [fp + 32] ;GET_MEMORY
mvbi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _get_char
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
mvbi [fp + 36], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 36] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printChar
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

26_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _get_char
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
mvbi [fp + 40], r4 ;SET

mvbi r4, [fp + 40] ;/GET
addi r5, r0, 13 ;GET
sub r1, r4, r5
jz 27_true
addi r4, r0, 0
jmp 27_end
27_true:
addi r4, r0, 1
jmp 27_end
27_end:
sub r4, r4, r0
jz 27_false
addi r4, r0, 0 ;GET
movi [fp + 28], r4 ;SET

27_false:

movi r4, [fp + 28] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 28_true
addi r4, r0, 0
jmp 28_end
28_true:
addi r4, r0, 1
jmp 28_end
28_end:
sub r4, r4, r0
jz 28_false
addi r4, r0, 0 ;GET
mvbi [fp + 24], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 32] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _get_hex_int
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
addi r5, r0, 4 ;GET
sl r4, r4, r5 ;LEFT_SHIFT

mvbi [fp + 24], r4 ;SET

mvbi r4, [fp + 24] ;/GET
subi sp, sp, 12
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r5, [fp + 36] ;GET_MEMORY
mvbi [sp + 0], r5 ;SET
;CALL_PARAM_END_A
jal _get_hex_int
addi sp, sp, 4
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 12
add r5, r0, r1 ;RETURN_SET
add r4, r4, r5 ;ADD

mvbi [fp + 24], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r4, r0, 32 ;GET
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

mvbi r4, [fp + 24] ;/GET
movi r5, [fp + 16] ;GET
mvbi [r5 + 0], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 16] ;GET
mvbi r4, [r4 + 0] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _print_hex_byte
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

28_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 4] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

jmp 23_start
23_false:

addi sp, sp, 56
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_run_command:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, string_11
lui r3, _string_hi_adrs ;GET_32
movi [fp + 0], r3 ;SET

addi r3, r0, 0 ;GET_32
lui r3, 2 ;GET_32
movi [fp + 4], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 0] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi r1, r0, 0

lui r1, 2

jr r1

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_reset:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 7 ;GET_32
movi [fp + 0], r3 ;SET


;for_init
addi r3, r0, 0 ;GET
movi [fp + 4], r3 ;SET
29_start:

;for_condition
movi r3, [fp + 4] ;GET
addi r4, r0, 0 ;GET_32
lui r4, 1 ;GET_32
sub r1, r3, r4
jc 29_true
jz 29_false
addi r3, r0, 1
jmp 29_end
29_true:
addi r3, r0, 0
jmp 29_end
29_end:
sub r1, r1, r0
jz 29_false

;for_body
addi r4, r0, 0 ;GET
movi r5, [fp + 0] ;GET
movi r6, [fp + 4] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET


;for_iter
movi r4, [fp + 4] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET
jmp 29_start
29_false:

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_shell:
subi sp, sp, 80
movi [sp + 76], fp
movi [sp + 72], ra
add fp, r0, sp
addi r3, r0, string_15
lui r3, _string_hi_adrs ;GET_32
movi [fp + 0], r3 ;SET

addi r3, r0, string_16
lui r3, _string_hi_adrs ;GET_32
movi [fp + 4], r3 ;SET

addi r3, r0, string_17
lui r3, _string_hi_adrs ;GET_32
movi [fp + 8], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 12], r3 ;SET

addi r3, r0, string_18
lui r3, _string_hi_adrs ;GET_32
movi [fp + 16], r3 ;SET

addi r3, r0, string_19
lui r3, _string_hi_adrs ;GET_32
movi [fp + 20], r3 ;SET

addi r3, r0, string_20
lui r3, _string_hi_adrs ;GET_32
movi [fp + 24], r3 ;SET

addi r3, r0, 6784 ;GET_32
lui r3, 6 ;GET_32
movi [fp + 28], r3 ;SET

addi r3, r0, string_21
lui r3, _string_hi_adrs ;GET_32
movi [fp + 32], r3 ;SET

addi r3, r0, 32 ;GET
mvbi [fp + 36], r3 ;SET

addi r3, r0, 8 ;GET
mvbi [fp + 40], r3 ;SET

addi r3, r0, 256 ;GET
movi [fp + 44], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 48], r3 ;SET

addi r3, r0, 1 ;GET
movi [fp + 52], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 28] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _reset_shell
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

30_start:
movi r3, [fp + 52] ;GET
addi r4, r0, 1 ;GET
sub r1, r3, r4
jz 30_true
addi r3, r0, 0
jmp 30_end
30_true:
addi r3, r0, 1
jmp 30_end
30_end:
sub r3, r3, r0
jz 30_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _get_char
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
mvbi [fp + 56], r3 ;SET

mvbi r3, [fp + 56] ;/GET
addi r4, r0, 31 ;GET
sub r1, r4, r3
jc 31_true
jz 31_false
addi r3, r0, 1
jmp 31_end
31_true:
addi r3, r0, 0
jmp 31_end
31_end:
sub r3, r3, r0
jz 31_false
mvbi r4, [fp + 56] ;/GET
movi r5, [fp + 28] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 28] ;GET
movi r5, [fp + 48] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

movi r4, [fp + 48] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 48], r4 ;SET

31_false:

movi r4, [fp + 48] ;GET
addi r5, r0, 255 ;GET
sub r1, r5, r4
jc 32_true
jz 32_false
addi r4, r0, 1
jmp 32_end
32_true:
addi r4, r0, 0
jmp 32_end
32_end:
sub r4, r4, r0
jz 32_false
addi r4, r0, 0 ;GET
movi [fp + 48], r4 ;SET

32_false:

mvbi r4, [fp + 56] ;/GET
addi r5, r0, 8 ;GET
sub r1, r4, r5
jz 33_true
addi r4, r0, 0
jmp 33_end
33_true:
addi r4, r0, 1
jmp 33_end
33_end:
sub r4, r4, r0
jz 33_false
movi r3, [fp + 48] ;GET
addi r4, r0, 0 ;GET
sub r1, r4, r3
jc 34_true
jz 34_false
addi r3, r0, 1
jmp 34_end
34_true:
addi r3, r0, 0
jmp 34_end
34_end:
sub r3, r3, r0
jz 34_false
movi r4, [fp + 48] ;GET
addi r5, r0, 1 ;GET
sub r4, r4, r5 ;SUB

movi [fp + 48], r4 ;SET

addi r4, r0, 0 ;GET
movi r5, [fp + 28] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 40] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printChar
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 36] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printChar
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 40] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printChar
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

34_false:

33_false:

mvbi r4, [fp + 56] ;/GET
addi r5, r0, 13 ;GET
sub r1, r4, r5
jz 35_true
addi r4, r0, 0
jmp 35_end
35_true:
addi r4, r0, 1
jmp 35_end
35_end:
sub r4, r4, r0
jz 35_false
addi r3, r0, 0 ;GET
movi [fp + 60], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 64], r3 ;SET

addi r4, r0, 6784 ;GET_32
lui r4, 6 ;GET_32
movi [fp + 28], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 32] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

movi r4, [fp + 48] ;GET
addi r5, r0, 0 ;GET
sub r1, r5, r4
jc 36_true
jz 36_false
addi r4, r0, 1
jmp 36_end
36_true:
addi r4, r0, 0
jmp 36_end
36_end:
sub r4, r4, r0
jz 36_false
subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 0] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 28] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 60], r4 ;SET

movi r4, [fp + 60] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 37_true
addi r4, r0, 0
jmp 37_end
37_true:
addi r4, r0, 1
jmp 37_end
37_end:
sub r4, r4, r0
jz 37_false
addi r4, r0, 4 ;GET
movi [fp + 48], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 48] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 28] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _dump_command
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 64], r4 ;SET

37_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 4] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 28] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 60], r4 ;SET

movi r4, [fp + 60] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 38_true
addi r4, r0, 0
jmp 38_end
38_true:
addi r4, r0, 1
jmp 38_end
38_end:
sub r4, r4, r0
jz 38_false
addi r4, r0, 5 ;GET
movi [fp + 48], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 48] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 28] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _write_command
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 64], r4 ;SET

38_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 8] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 28] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 60], r4 ;SET

movi r4, [fp + 60] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 39_true
addi r4, r0, 0
jmp 39_end
39_true:
addi r4, r0, 1
jmp 39_end
39_end:
sub r4, r4, r0
jz 39_false
addi r4, r0, 3 ;GET
movi [fp + 48], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _run_command
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 64], r4 ;SET

39_false:

movi r4, [fp + 64] ;GET
addi r5, r0, 0 ;GET
sub r1, r4, r5
jz 40_true
addi r4, r0, 0
jmp 40_end
40_true:
addi r4, r0, 1
jmp 40_end
40_end:
sub r4, r4, r0
jz 40_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 20] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

40_false:

36_false:

addi r4, r0, 0 ;GET
movi [fp + 48], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 28] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _reset_shell
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

35_false:

jmp 30_start
30_false:

addi r4, r0, string_22
lui r4, _string_hi_adrs ;GET_32
movi [fp + 68], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 68] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi sp, sp, 80
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_copyRAM:
subi sp, sp, 24
movi [sp + 20], fp
movi [sp + 16], ra
add fp, r0, sp
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET

addi r3, r0, 512 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 4], r3 ;SET

addi r4, r0, 1 ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

addi r4, r0, 0 ;GET_32
lui r4, 19 ;GET_32
addi r5, r0, 16 ;GET
add r4, r4, r5 ;ADD

movi [fp + 8], r4 ;SET

addi r4, r0, string_23
lui r4, _string_hi_adrs ;GET_32
movi [fp + 12], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 12] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 8] ;GET
mvbi r4, [r4 + 0] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _print_hex_byte
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi sp, sp, 24
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_main:
subi sp, sp, 8
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

addi r4, r0, 42 ;GET
movi r5, [fp + 0] ;GET
mvbi [r5 + 0], r4 ;SET

addi r4, r0, string_24
lui r4, _string_hi_adrs ;GET_32
movi [fp + 4], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _cls
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _copyRAM
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 4] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _reset
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _shell
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

halt

.asciiz string_0 = "0123456789       :;<=>?"
.asciiz string_1 = "[2J"
.asciiz string_2 = "[H"
.asciiz string_3 = ">"
.asciiz string_4 = "\n"
.asciiz string_5 = " "
.asciiz string_6 = "dump command detected\n"
.asciiz string_7 = "shell_buf_offset: "
.asciiz string_8 = "write command detected\n"
.asciiz string_9 = "\n"
.asciiz string_10 = "0123456789       :;<=>?"
.asciiz string_11 = "run command detected\n"
.asciiz string_15 = "dump"
.asciiz string_16 = "write"
.asciiz string_17 = "run"
.asciiz string_18 = "Typed string is: "
.asciiz string_19 = "Invalid command\n"
.asciiz string_20 = "\ncarriage return\n"
.asciiz string_21 = "\n"
.asciiz string_22 = "end\n"
.asciiz string_23 = "RAM Mode: "
.asciiz string_24 = "\nZaC-3 OS v0.31 SD-Card\n"
halt
