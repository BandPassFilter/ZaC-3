lui fp, 3
addi sp, r0, 65532
lui sp, 3
addi ssp, r0, 65532
lui ssp, 4
addi dp, r0, 0
lui dp, 5
lui io, 19

jmp _main

.org 15728640

_long_delay:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp

;for_init
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET
0_start:

;for_condition
movi r3, [fp + 0] ;GET
addi r4, r0, 34464 ;GET_32
lui r4, 1 ;GET_32
sub r1, r3, r4
jc 0_true
jz 0_false
addi r3, r0, 1
jmp 0_end
0_true:
addi r3, r0, 0
jmp 0_end
0_end:
sub r1, r1, r0
jz 0_false

;for_body

;for_iter
movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET
jmp 0_start
0_false:

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_delay:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp

;for_init
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET
1_start:

;for_condition
movi r3, [fp + 0] ;GET
addi r4, r0, 1000 ;GET
sub r1, r3, r4
jc 1_true
jz 1_false
addi r3, r0, 1
jmp 1_end
1_true:
addi r3, r0, 0
jmp 1_end
1_end:
sub r1, r1, r0
jz 1_false

;for_body

;for_iter
movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET
jmp 1_start
1_false:

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_CS_DISABLE:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 179 ;GET
add r3, r3, r4 ;ADD

movi [fp + 4], r3 ;SET

addi r4, r0, 1 ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_CS_NORMAL:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 179 ;GET
add r3, r3, r4 ;ADD

movi [fp + 4], r3 ;SET

addi r4, r0, 0 ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_CLK_ALWAYS:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 180 ;GET
add r3, r3, r4 ;ADD

movi [fp + 4], r3 ;SET

addi r4, r0, 1 ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_CLK_NORMAL:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 180 ;GET
add r3, r3, r4 ;ADD

movi [fp + 4], r3 ;SET

addi r4, r0, 0 ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_SPI_read:
subi sp, sp, 28
movi [sp + 24], fp
movi [sp + 20], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 176 ;GET
add r3, r3, r4 ;ADD

movi [fp + 4], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 177 ;GET
add r3, r3, r4 ;ADD

movi [fp + 8], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 178 ;GET
add r3, r3, r4 ;ADD

movi [fp + 12], r3 ;SET

movi r3, [fp + 8] ;GET
mvbi r3, [r3 + 0] ;GET
mvbi [fp + 16], r3 ;SET

2_start:
movi r3, [fp + 12] ;GET
mvbi r3, [r3 + 0] ;GET
addi r4, r0, 1 ;GET
sub r1, r3, r4
jz 2_true
addi r3, r0, 0
jmp 2_end
2_true:
addi r3, r0, 1
jmp 2_end
2_end:
sub r3, r3, r0
jz 2_false
jmp 2_start
2_false:

movi r4, [fp + 4] ;GET
mvbi r4, [r4 + 0] ;GET
add r1, r0, r4
addi sp, sp, 20
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 28
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_SPI_write:
subi sp, sp, 24
movi [sp + 20], fp
movi [sp + 16], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 176 ;GET
add r3, r3, r4 ;ADD

movi [fp + 4], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 177 ;GET
add r3, r3, r4 ;ADD

movi [fp + 8], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 178 ;GET
add r3, r3, r4 ;ADD

movi [fp + 12], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _delay
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

movi r4, [fp + 24] ;GET
movi r5, [fp + 4] ;GET
mvbi [r5 + 0], r4 ;SET

addi r4, r0, 0 ;GET
movi r5, [fp + 8] ;GET
mvbi [r5 + 0], r4 ;SET

3_start:
movi r4, [fp + 12] ;GET
mvbi r4, [r4 + 0] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 3_true
addi r4, r0, 0
jmp 3_end
3_true:
addi r4, r0, 1
jmp 3_end
3_end:
sub r4, r4, r0
jz 3_false
jmp 3_start
3_false:

addi sp, sp, 24
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_SPI_test_write:
subi sp, sp, 28
movi [sp + 24], fp
movi [sp + 20], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 176 ;GET
add r3, r3, r4 ;ADD

movi [fp + 4], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 177 ;GET
add r3, r3, r4 ;ADD

movi [fp + 8], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 178 ;GET
add r3, r3, r4 ;ADD

movi [fp + 12], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 181 ;GET
add r3, r3, r4 ;ADD

movi [fp + 16], r3 ;SET

movi r4, [fp + 28] ;GET
movi r5, [fp + 16] ;GET
mvbi [r5 + 0], r4 ;SET

addi sp, sp, 28
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_SPI_test_read:
subi sp, sp, 28
movi [sp + 24], fp
movi [sp + 20], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 176 ;GET
add r3, r3, r4 ;ADD

movi [fp + 4], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 177 ;GET
add r3, r3, r4 ;ADD

movi [fp + 8], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 178 ;GET
add r3, r3, r4 ;ADD

movi [fp + 12], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 181 ;GET
add r3, r3, r4 ;ADD

movi [fp + 16], r3 ;SET

movi r3, [fp + 16] ;GET
mvbi r3, [r3 + 0] ;GET
add r1, r0, r3
addi sp, sp, 20
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 28
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_SD_command:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_NORMAL
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CLK_NORMAL
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _delay
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 4], r3 ;SET

movi r4, [fp + 4] ;GET
addi r5, r0, 127 ;GET
and r4, r4, r5 ;BITWISE_AND

movi [fp + 4], r4 ;SET

movi r4, [fp + 4] ;GET
addi r5, r0, 64 ;GET
or r4, r4, r5 ;LOGICAL_OR

movi [fp + 4], r4 ;SET

movi r4, [fp + 4] ;GET
movi r5, [fp + 16] ;GET
or r4, r4, r5 ;LOGICAL_OR

movi [fp + 4], r4 ;SET

movi r4, [fp + 36] ;GET
addi r5, r0, 1 ;GET
or r4, r4, r5 ;LOGICAL_OR

movi [fp + 0], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
or r4, r4, r5 ;LOGICAL_OR

movi [fp + 0], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 4] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _SPI_write
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 20] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _SPI_write
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 24] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _SPI_write
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 28] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _SPI_write
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 32] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _SPI_write
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 0] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _SPI_write
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_SD_readResponse:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 64 ;GET
movi [fp + 0], r3 ;SET

addi r3, r0, 255 ;GET
movi [fp + 4], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_NORMAL
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

4_start:
movi r3, [fp + 4] ;GET
addi r4, r0, 255 ;GET
sub r1, r3, r4
jz 4_true
addi r3, r0, 0
jmp 4_end
4_true:
addi r3, r0, 1
jmp 4_end
4_end:
sub r3, r3, r0
jz 4_false
movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
sub r4, r4, r5 ;SUB

movi [fp + 0], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 0 ;GET
sub r1, r4, r5
jz 5_true
addi r4, r0, 0
jmp 5_end
5_true:
addi r4, r0, 1
jmp 5_end
5_end:
sub r4, r4, r0
jz 5_false
addi r3, r0, 84 ;GET
add r1, r0, r3
addi sp, sp, 8
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

5_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r4, r0, 255 ;GET
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 4], r4 ;SET

jmp 4_start
4_false:

movi r4, [fp + 4] ;GET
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

_SD_Power_Up:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CLK_ALWAYS
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET


;for_init
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET
6_start:

;for_condition
movi r3, [fp + 0] ;GET
addi r4, r0, 10 ;GET
sub r1, r3, r4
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
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET


;for_iter
movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET
jmp 6_start
6_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r4, r0, 255 ;GET
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _CLK_NORMAL
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_SD_goIdleState:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_NORMAL
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 149 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SD_command
addi sp, sp, 20
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _SD_readResponse
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_NORMAL
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_SD_sendCMD8:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_NORMAL
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 134 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 170 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 1 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 8 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SD_command
addi sp, sp, 24
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _SD_readResponse
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 12
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 12
add r5, r0, r1 ;RETURN_SET

subi sp, sp, 16
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
movi [sp + 12], r6 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r6, [sp + 12] ;REGISTER_SAVE_POP
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 16
add r6, r0, r1 ;RETURN_SET

subi sp, sp, 20
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
movi [sp + 12], r6 ;REGISTER_SAVE_PUSH
movi [sp + 16], r7 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r7, r0, 255 ;GET
movi [sp + 0], r7 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r7, [sp + 16] ;REGISTER_SAVE_POP
movi r6, [sp + 12] ;REGISTER_SAVE_POP
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 20
add r7, r0, r1 ;RETURN_SET

subi sp, sp, 20
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
movi [sp + 12], r6 ;REGISTER_SAVE_PUSH
movi [sp + 16], r7 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r7, [sp + 16] ;REGISTER_SAVE_POP
movi r6, [sp + 12] ;REGISTER_SAVE_POP
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 20
add r7, r0, r1 ;RETURN_SET

subi sp, sp, 20
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
movi [sp + 12], r6 ;REGISTER_SAVE_PUSH
movi [sp + 16], r7 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r7, r0, 255 ;GET
movi [sp + 0], r7 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r7, [sp + 16] ;REGISTER_SAVE_POP
movi r6, [sp + 12] ;REGISTER_SAVE_POP
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 20
add r7, r0, r1 ;RETURN_SET

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_SD_sendCMD58:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_NORMAL
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 58 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SD_command
addi sp, sp, 24
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _SD_readResponse
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 12
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 12
add r5, r0, r1 ;RETURN_SET

subi sp, sp, 16
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
movi [sp + 12], r6 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r6, [sp + 12] ;REGISTER_SAVE_POP
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 16
add r6, r0, r1 ;RETURN_SET

subi sp, sp, 20
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
movi [sp + 12], r6 ;REGISTER_SAVE_PUSH
movi [sp + 16], r7 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r7, r0, 255 ;GET
movi [sp + 0], r7 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r7, [sp + 16] ;REGISTER_SAVE_POP
movi r6, [sp + 12] ;REGISTER_SAVE_POP
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 20
add r7, r0, r1 ;RETURN_SET

subi sp, sp, 20
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
movi [sp + 12], r6 ;REGISTER_SAVE_PUSH
movi [sp + 16], r7 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r7, [sp + 16] ;REGISTER_SAVE_POP
movi r6, [sp + 12] ;REGISTER_SAVE_POP
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 20
add r7, r0, r1 ;RETURN_SET

subi sp, sp, 20
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
movi [sp + 12], r6 ;REGISTER_SAVE_PUSH
movi [sp + 16], r7 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r7, r0, 255 ;GET
movi [sp + 0], r7 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r7, [sp + 16] ;REGISTER_SAVE_POP
movi r6, [sp + 12] ;REGISTER_SAVE_POP
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 20
add r7, r0, r1 ;RETURN_SET

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_SD_sendCMD55:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_NORMAL
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 55 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SD_command
addi sp, sp, 24
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _SD_readResponse
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r4, r0, 255 ;GET
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r4, r0, 255 ;GET
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_SD_sendACMD41:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _SD_sendCMD55
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_NORMAL
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 64 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 41 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SD_command
addi sp, sp, 24
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _SD_readResponse
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r4, r0, 255 ;GET
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r4, r0, 255 ;GET
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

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

_SD_sendCMD17:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _CS_NORMAL
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 255 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
movi r3, [fp + 20] ;GET
addi r4, r0, 255 ;GET
and r3, r3, r4 ;BITWISE_AND

movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
movi r3, [fp + 20] ;GET
addi r4, r0, 8 ;GET
sr r3, r3, r4 ;RIGHT_SHIFT

addi r4, r0, 255 ;GET
and r3, r3, r4 ;BITWISE_AND

movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
movi r3, [fp + 20] ;GET
addi r4, r0, 16 ;GET
sr r3, r3, r4 ;RIGHT_SHIFT

addi r4, r0, 255 ;GET
and r3, r3, r4 ;BITWISE_AND

movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 17 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SD_command
addi sp, sp, 24
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _SD_readResponse
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 84 ;GET
sub r1, r3, r4
jz 7_true
addi r3, r0, 0
jmp 7_end
7_true:
addi r3, r0, 1
jmp 7_end
7_end:
sub r3, r3, r0
jz 7_false
add r1, r0, r2
addi sp, sp, 8
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

7_false:

8_start:
movi r3, [fp + 0] ;GET
addi r4, r0, 254 ;GET
sub r1, r4, r3
jz 8_true
addi r3, r0, 1
jmp 8_end
8_true:
addi r3, r0, 0
jmp 8_end
8_end:
sub r3, r3, r0
jz 8_false
subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _SD_readResponse
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 0], r4 ;SET

jmp 8_start
8_false:


;for_init
addi r3, r0, 0 ;GET
movi [fp + 4], r3 ;SET
9_start:

;for_condition
movi r3, [fp + 4] ;GET
addi r4, r0, 512 ;GET
sub r1, r3, r4
jc 9_true
jz 9_false
addi r3, r0, 1
jmp 9_end
9_true:
addi r3, r0, 0
jmp 9_end
9_end:
sub r1, r1, r0
jz 9_false

;for_body
subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi r5, [fp + 16] ;GET
movi r6, [fp + 4] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET


;for_iter
movi r4, [fp + 4] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET
jmp 9_start
9_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 12
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
jal _SPI_read
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 12
add r5, r0, r1 ;RETURN_SET

subi sp, sp, 16
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
movi [sp + 12], r6 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r6, r0, 255 ;GET
movi [sp + 0], r6 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r6, [sp + 12] ;REGISTER_SAVE_POP
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 16
add r6, r0, r1 ;RETURN_SET

subi sp, sp, 16
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
movi [sp + 12], r6 ;REGISTER_SAVE_PUSH
jal _CS_DISABLE
movi r6, [sp + 12] ;REGISTER_SAVE_POP
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 16
add r6, r0, r1 ;RETURN_SET

subi sp, sp, 16
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
movi [sp + 12], r6 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r6, r0, 255 ;GET
movi [sp + 0], r6 ;SET
;CALL_PARAM_END
jal _SPI_write
addi sp, sp, 4
movi r6, [sp + 12] ;REGISTER_SAVE_POP
movi r5, [sp + 8] ;REGISTER_SAVE_POP
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 16
add r6, r0, r1 ;RETURN_SET

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_main:
subi sp, sp, 20
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

addi r4, r0, 42 ;GET
movi r5, [fp + 0] ;GET
mvbi [r5 + 0], r4 ;SET

addi r4, r0, string_1
lui r4, _string_hi_adrs ;GET_32
movi [fp + 4], r4 ;SET

addi r4, r0, 10 ;GET
movi [fp + 8], r4 ;SET

addi r4, r0, 43 ;GET
movi r5, [fp + 0] ;GET
mvbi [r5 + 0], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _SD_Power_Up
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _SD_goIdleState
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _delay
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _SD_sendCMD8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _delay
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _SD_sendCMD58
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _delay
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

10_start:
movi r4, [fp + 8] ;GET
addi r5, r0, 0 ;GET
sub r1, r5, r4
jc 10_true
jz 10_false
addi r4, r0, 1
jmp 10_end
10_true:
addi r4, r0, 0
jmp 10_end
10_end:
sub r4, r4, r0
jz 10_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _delay
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _SD_sendACMD41
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 8], r4 ;SET

jmp 10_start
10_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _SD_sendCMD58
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 0 ;GET
movi [fp + 12], r4 ;SET


;for_init
addi r3, r0, 0 ;GET
movi [fp + 16], r3 ;SET
11_start:

;for_condition
movi r3, [fp + 16] ;GET
addi r4, r0, 64 ;GET
sub r1, r3, r4
jc 11_true
jz 11_false
addi r3, r0, 1
jmp 11_end
11_true:
addi r3, r0, 0
jmp 11_end
11_end:
sub r1, r1, r0
jz 11_false

;for_body
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 54752 ;GET_32
lui r3, 12 ;GET_32
movi r4, [fp + 16] ;GET
add r3, r3, r4 ;ADD

movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
movi r3, [fp + 12] ;GET
movi r4, [fp + 16] ;GET
addi r5, r0, 9 ;GET
sl r4, r4, r5 ;LEFT_SHIFT

add r3, r3, r4 ;ADD

movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _SD_sendCMD17
addi sp, sp, 8
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET


;for_iter
movi r4, [fp + 16] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 16], r4 ;SET
jmp 11_start
11_false:

jmp 0

halt

.asciiz string_1 = "sd-card 1st stage\n"
halt
