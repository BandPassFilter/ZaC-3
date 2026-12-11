lui fp, 3
addi sp, r0, 65532
lui sp, 3
addi ssp, r0, 65532
lui ssp, 4
addi dp, r0, 0
lui dp, 5
lui io, 19

jmp _main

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

_SD_init:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

addi r4, r0, 42 ;GET
movi r5, [fp + 0] ;GET
mvbi [r5 + 0], r4 ;SET

addi r4, r0, 10 ;GET
movi [fp + 4], r4 ;SET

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
movi r4, [fp + 4] ;GET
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
movi [fp + 4], r4 ;SET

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

11_start:
movi r3, [fp + 0] ;GET
movi r4, [fp + 12] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
movi r4, [fp + 16] ;GET
sub r1, r3, r4
jz 11_true
addi r3, r0, 0
jmp 11_end
11_true:
addi r3, r0, 1
jmp 11_end
11_end:
sub r3, r3, r0
jz 11_false
jmp 11_start
11_false:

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

_get_char_instant:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 1 ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
add r1, r0, r3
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

_keyboardhit:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 2 ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
add r1, r0, r3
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

_diskRead:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 256 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 16] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r3, [fp + 12] ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _SD_sendCMD17
addi sp, sp, 8
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_diskWrite:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_syscall_execute:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 21568 ;GET_32
lui r3, 137 ;GET_32
movi [fp + 0], r3 ;SET

movi r3, [fp + 12] ;GET
movi [dp + syscall_execute_sfunc], r3 ;SET

movi r3, [fp + 16] ;GET
movi [dp + syscall_execute_sarg0], r3 ;SET

movi r3, [fp + 20] ;GET
movi [dp + syscall_execute_sarg1], r3 ;SET

movi r3, [fp + 24] ;GET
movi [dp + syscall_execute_sarg2], r3 ;SET

movi r3, [fp + 28] ;GET
movi [dp + syscall_execute_sarg3], r3 ;SET

addi r3, r0, 0 ;GET
movi [dp + syscall_execute_return_value], r3 ;SET

movi r16, [dp + syscall_execute_sfunc] ;GET

movi r17, [dp + syscall_execute_sarg0] ;GET

movi r18, [dp + syscall_execute_sarg1] ;GET

movi r19, [dp + syscall_execute_sarg2] ;GET

movi r20, [dp + syscall_execute_sarg3] ;GET

syscall

movi [dp + syscall_execute_return_value], r17 ;GET

movi r3, [dp + syscall_execute_return_value] ;GET
add r1, r0, r3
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

_printChar:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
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
mvbi r3, [fp + 8] ;GET_MEMORY
mvbi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
addi r3, r0, 0 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _syscall_execute
addi sp, sp, 20
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getChar:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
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
addi r3, r0, 1 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _syscall_execute
addi sp, sp, 20
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
add r1, r0, r3
addi sp, sp, 0
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getCharInstant:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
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
addi r3, r0, 1 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 1 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _syscall_execute
addi sp, sp, 20
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
add r1, r0, r3
addi sp, sp, 0
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_kbhit:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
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
addi r3, r0, 2 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
addi r3, r0, 1 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _syscall_execute
addi sp, sp, 20
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
add r1, r0, r3
addi sp, sp, 0
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

__printString:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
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
movi r3, [fp + 8] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
addi r3, r0, 2 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _syscall_execute
addi sp, sp, 20
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_exit:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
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
addi r3, r0, 10 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _syscall_execute
addi sp, sp, 20
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_get_hex_int:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, string_7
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

_cr:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 10 ;GET
mvbi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r3, [fp + 0] ;GET_MEMORY
mvbi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi r4, r0, 13 ;GET
mvbi [fp + 0], r4 ;SET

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

addi sp, sp, 12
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


12_start:
movi r3, [fp + 16] ;GET
mvbi r3, [r3 + 0] ;GET
addi r4, r0, 0 ;GET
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

jmp 12_start
12_false:

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_print_hex_byte:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp


mvbi r4, [fp + 16] ;/GET
addi r5, r0, 4 ;GET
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
mvbi r4, [fp + 4] ;/GET
addi r5, r0, 55 ;GET
add r4, r4, r5 ;ADD

mvbi [fp + 0], r4 ;SET

13_false:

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

mvbi r4, [fp + 16] ;/GET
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
jc 14_true
jz 14_false
addi r4, r0, 1
jmp 14_end
14_true:
addi r4, r0, 0
jmp 14_end
14_end:
sub r4, r4, r0
jz 14_false
mvbi r4, [fp + 4] ;/GET
addi r5, r0, 55 ;GET
add r4, r4, r5 ;ADD

mvbi [fp + 0], r4 ;SET

14_false:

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

addi sp, sp, 16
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
15_start:

;for_condition
movi r3, [fp + 8] ;GET
addi r4, r0, 0 ;GET
sub r1, r4, r3
jc 15_true
jz 15_false
addi r3, r0, 1
jmp 15_end
15_true:
addi r3, r0, 0
jmp 15_end
15_end:
sub r1, r1, r0
jz 15_false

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
jc 16_true
jz 16_false
addi r4, r0, 1
jmp 16_end
16_true:
addi r4, r0, 0
jmp 16_end
16_end:
sub r4, r4, r0
jz 16_false
mvbi r4, [fp + 4] ;/GET
addi r5, r0, 55 ;GET
add r4, r4, r5 ;ADD

mvbi [fp + 0], r4 ;SET

16_false:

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
jmp 15_start
15_false:

addi sp, sp, 20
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

_print_bcd:
subi sp, sp, 40
movi [sp + 36], fp
movi [sp + 32], ra
add fp, r0, sp



movi r4, [fp + 40] ;GET
movi [fp + 8], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 0], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 4], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 12], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 16], r4 ;SET


;for_init
addi r3, r0, 0 ;GET
movi [fp + 20], r3 ;SET
17_start:

;for_condition
movi r3, [fp + 20] ;GET
addi r4, r0, 16 ;GET
sub r1, r3, r4
jc 17_true
jz 17_false
addi r3, r0, 1
jmp 17_end
17_true:
addi r3, r0, 0
jmp 17_end
17_end:
sub r1, r1, r0
jz 17_false

;for_body
movi r3, [fp + 0] ;GET
addi r4, r0, 15 ;GET
and r3, r3, r4 ;BITWISE_AND

addi r4, r0, 4 ;GET
sub r1, r4, r3
jc 18_true
jz 18_false
addi r3, r0, 1
jmp 18_end
18_true:
addi r3, r0, 0
jmp 18_end
18_end:
sub r3, r3, r0
jz 18_false
movi r4, [fp + 0] ;GET
addi r5, r0, 3 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

18_false:

movi r4, [fp + 0] ;GET
addi r5, r0, 240 ;GET
and r4, r4, r5 ;BITWISE_AND

addi r5, r0, 64 ;GET
sub r1, r5, r4
jc 19_true
jz 19_false
addi r4, r0, 1
jmp 19_end
19_true:
addi r4, r0, 0
jmp 19_end
19_end:
sub r4, r4, r0
jz 19_false
movi r4, [fp + 0] ;GET
addi r5, r0, 48 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

19_false:

movi r4, [fp + 0] ;GET
addi r5, r0, 3840 ;GET
and r4, r4, r5 ;BITWISE_AND

addi r5, r0, 1024 ;GET
sub r1, r5, r4
jc 20_true
jz 20_false
addi r4, r0, 1
jmp 20_end
20_true:
addi r4, r0, 0
jmp 20_end
20_end:
sub r4, r4, r0
jz 20_false
movi r4, [fp + 0] ;GET
addi r5, r0, 768 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

20_false:

movi r4, [fp + 0] ;GET
addi r5, r0, 61440 ;GET
and r4, r4, r5 ;BITWISE_AND

addi r5, r0, 16384 ;GET
sub r1, r5, r4
jc 21_true
jz 21_false
addi r4, r0, 1
jmp 21_end
21_true:
addi r4, r0, 0
jmp 21_end
21_end:
sub r4, r4, r0
jz 21_false
movi r4, [fp + 0] ;GET
addi r5, r0, 12288 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

21_false:

movi r4, [fp + 4] ;GET
addi r5, r0, 15 ;GET
and r4, r4, r5 ;BITWISE_AND

addi r5, r0, 4 ;GET
sub r1, r5, r4
jc 22_true
jz 22_false
addi r4, r0, 1
jmp 22_end
22_true:
addi r4, r0, 0
jmp 22_end
22_end:
sub r4, r4, r0
jz 22_false
movi r4, [fp + 4] ;GET
addi r5, r0, 3 ;GET
add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET

22_false:

movi r4, [fp + 8] ;GET
addi r5, r0, 32768 ;GET
and r4, r4, r5 ;BITWISE_AND

addi r5, r0, 32768 ;GET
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
addi r4, r0, 1 ;GET
movi [fp + 12], r4 ;SET

23_false:

movi r4, [fp + 8] ;GET
addi r5, r0, 32768 ;GET
and r4, r4, r5 ;BITWISE_AND

addi r5, r0, 0 ;GET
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
addi r4, r0, 0 ;GET
movi [fp + 12], r4 ;SET

24_false:

movi r4, [fp + 0] ;GET
addi r5, r0, 32768 ;GET
and r4, r4, r5 ;BITWISE_AND

addi r5, r0, 32768 ;GET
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
addi r4, r0, 1 ;GET
movi [fp + 16], r4 ;SET

25_false:

movi r4, [fp + 0] ;GET
addi r5, r0, 32768 ;GET
and r4, r4, r5 ;BITWISE_AND

addi r5, r0, 0 ;GET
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
addi r4, r0, 0 ;GET
movi [fp + 16], r4 ;SET

26_false:

movi r4, [fp + 8] ;GET
addi r5, r0, 1 ;GET
sl r4, r4, r5 ;LEFT_SHIFT

movi [fp + 8], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
sl r4, r4, r5 ;LEFT_SHIFT

movi [fp + 0], r4 ;SET

movi r4, [fp + 0] ;GET
movi r5, [fp + 12] ;GET
or r4, r4, r5 ;LOGICAL_OR

movi [fp + 0], r4 ;SET

movi r4, [fp + 4] ;GET
addi r5, r0, 1 ;GET
sl r4, r4, r5 ;LEFT_SHIFT

movi [fp + 4], r4 ;SET

movi r4, [fp + 4] ;GET
movi r5, [fp + 16] ;GET
or r4, r4, r5 ;LOGICAL_OR

movi [fp + 4], r4 ;SET


;for_iter
movi r4, [fp + 20] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 20], r4 ;SET
jmp 17_start
17_false:

addi r4, r0, 0 ;GET
mvbi [fp + 24], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 28], r4 ;SET

movi r4, [fp + 4] ;GET
addi r5, r0, 15 ;GET
and r4, r4, r5 ;BITWISE_AND

addi r5, r0, 48 ;GET
add r4, r4, r5 ;ADD

mvbi [fp + 24], r4 ;SET

mvbi r4, [fp + 24] ;/GET
addi r5, r0, 48 ;GET
sub r1, r5, r4
jz 27_true
addi r4, r0, 1
jmp 27_end
27_true:
addi r4, r0, 0
jmp 27_end
27_end:
sub r4, r4, r0
jz 27_false
addi r4, r0, 1 ;GET
movi [fp + 28], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 24] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printChar
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

27_false:

mvbi r4, [fp + 24] ;/GET
addi r5, r0, 48 ;GET
sub r1, r4, r5
jz 28_true
addi r4, r0, 0
jmp 28_end
28_true:
addi r4, r0, 1
jmp 28_end
28_end:
movi r5, [fp + 28] ;GET
addi r6, r0, 1 ;GET
sub r1, r5, r6
jz 29_true
addi r5, r0, 0
jmp 29_end
29_true:
addi r5, r0, 1
jmp 29_end
29_end:
and r4, r4, r5 ;LOGICAL_AND

sub r4, r4, r0
jz 28_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r3, [fp + 24] ;GET_MEMORY
mvbi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

28_false:


;for_init
addi r4, r0, 16 ;GET
movi [fp + 20], r4 ;SET
30_start:

;for_condition
movi r4, [fp + 20] ;GET
addi r5, r0, 0 ;GET
sub r1, r5, r4
jc 30_true
jz 30_false
addi r4, r0, 1
jmp 30_end
30_true:
addi r4, r0, 0
jmp 30_end
30_end:
sub r1, r1, r0
jz 30_false

;for_body
movi r4, [fp + 0] ;GET
movi r5, [fp + 20] ;GET
addi r6, r0, 4 ;GET
sub r5, r5, r6 ;SUB

sr r4, r4, r5 ;RIGHT_SHIFT

addi r5, r0, 15 ;GET
and r4, r4, r5 ;BITWISE_AND

addi r5, r0, 48 ;GET
add r4, r4, r5 ;ADD

mvbi [fp + 24], r4 ;SET

mvbi r4, [fp + 24] ;/GET
addi r5, r0, 48 ;GET
sub r1, r5, r4
jz 31_true
addi r4, r0, 1
jmp 31_end
31_true:
addi r4, r0, 0
jmp 31_end
31_end:
sub r4, r4, r0
jz 31_false
addi r4, r0, 1 ;GET
movi [fp + 28], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 24] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printChar
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

31_false:

mvbi r4, [fp + 24] ;/GET
addi r5, r0, 48 ;GET
sub r1, r4, r5
jz 32_true
addi r4, r0, 0
jmp 32_end
32_true:
addi r4, r0, 1
jmp 32_end
32_end:
movi r5, [fp + 28] ;GET
addi r6, r0, 1 ;GET
sub r1, r5, r6
jz 33_true
addi r5, r0, 0
jmp 33_end
33_true:
addi r5, r0, 1
jmp 33_end
33_end:
and r4, r4, r5 ;LOGICAL_AND

sub r4, r4, r0
jz 32_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r3, [fp + 24] ;GET_MEMORY
mvbi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

32_false:


;for_iter
movi r4, [fp + 20] ;GET
addi r5, r0, 4 ;GET
sub r4, r4, r5 ;SUB

movi [fp + 20], r4 ;SET
jmp 30_start
30_false:

movi r4, [fp + 28] ;GET
addi r5, r0, 0 ;GET
sub r1, r4, r5
jz 34_true
addi r4, r0, 0
jmp 34_end
34_true:
addi r4, r0, 1
jmp 34_end
34_end:
sub r4, r4, r0
jz 34_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 48 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

34_false:

addi sp, sp, 40
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_debug:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 21568 ;GET_32
lui r3, 137 ;GET_32
movi [fp + 0], r3 ;SET

addi r4, r0, 0 ;GET
movi r5, [fp + 0] ;GET
mvbi [r5 + 0], r4 ;SET

addi sp, sp, 12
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

35_start:
movi r3, [fp + 24] ;GET
movi r4, [fp + 0] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
addi r4, r0, 32 ;GET
sub r1, r4, r3
jc 35_true
jz 35_false
addi r3, r0, 1
jmp 35_end
35_true:
addi r3, r0, 0
jmp 35_end
35_end:
sub r3, r3, r0
jz 35_false
movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

movi r4, [fp + 8] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 8], r4 ;SET

jmp 35_start
35_false:

movi r4, [fp + 8] ;GET
addi r5, r0, 2 ;GET
sl r4, r4, r5 ;LEFT_SHIFT

movi [fp + 8], r4 ;SET


;for_init
addi r3, r0, 0 ;GET
movi [fp + 12], r3 ;SET
36_start:

;for_condition
movi r3, [fp + 12] ;GET
movi r4, [fp + 8] ;GET
sub r1, r3, r4
jc 36_true
jz 36_false
addi r3, r0, 1
jmp 36_end
36_true:
addi r3, r0, 0
jmp 36_end
36_end:
sub r1, r1, r0
jz 36_false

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
jmp 36_start
36_false:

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

_compare_fixed_string:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET

37_start:
movi r3, [fp + 0] ;GET
movi r4, [fp + 20] ;GET
sub r1, r3, r4
jc 37_true
jz 37_false
addi r3, r0, 1
jmp 37_end
37_true:
addi r3, r0, 0
jmp 37_end
37_end:
movi r4, [fp + 12] ;GET
movi r5, [fp + 0] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 16] ;GET
movi r6, [fp + 0] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
sub r1, r4, r5
jz 38_true
addi r4, r0, 0
jmp 38_end
38_true:
addi r4, r0, 1
jmp 38_end
38_end:
and r3, r3, r4 ;LOGICAL_AND

sub r3, r3, r0
jz 37_false
movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

jmp 37_start
37_false:

movi r4, [fp + 0] ;GET
movi r5, [fp + 20] ;GET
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
addi r3, r0, 1 ;GET
add r1, r0, r3
addi sp, sp, 4
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

39_false:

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

_compare_string:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET

40_start:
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
jz 40_true
addi r3, r0, 0
jmp 40_end
40_true:
addi r3, r0, 1
jmp 40_end
40_end:
sub r3, r3, r0
jz 40_false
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
jz 41_true
addi r4, r0, 0
jmp 41_end
41_true:
addi r4, r0, 1
jmp 41_end
41_end:
sub r4, r4, r0
jz 41_false
addi r3, r0, 1 ;GET
add r1, r0, r3
addi sp, sp, 4
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

41_false:

movi r4, [fp + 12] ;GET
movi r5, [fp + 0] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
addi r5, r0, 32 ;GET
sub r1, r4, r5
jz 42_true
addi r4, r0, 0
jmp 42_end
42_true:
addi r4, r0, 1
jmp 42_end
42_end:
sub r4, r4, r0
jz 42_false
addi r3, r0, 1 ;GET
add r1, r0, r3
addi sp, sp, 4
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

42_false:

jmp 40_start
40_false:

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
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, string_8
lui r3, _string_hi_adrs ;GET_32
movi [fp + 0], r3 ;SET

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
addi r3, r0, 91 ;GET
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
addi r3, r0, 72 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_show_cursor:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, string_9
lui r3, _string_hi_adrs ;GET_32
movi [fp + 0], r3 ;SET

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

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_reset_shell:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _show_cursor
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET

43_start:
movi r3, [fp + 0] ;GET
addi r4, r0, 256 ;GET
sub r1, r3, r4
jc 43_true
jz 43_false
addi r3, r0, 1
jmp 43_end
43_true:
addi r3, r0, 0
jmp 43_end
43_end:
sub r3, r3, r0
jz 43_false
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

jmp 43_start
43_false:

addi r4, r0, string_10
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

_read_halfword_hex:
subi sp, sp, 20
movi [sp + 16], fp
movi [sp + 12], ra
add fp, r0, sp
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 4], r4 ;SET

movi r4, [fp + 20] ;GET
movi r5, [fp + 0] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
mvbi [fp + 8], r4 ;SET

movi r4, [fp + 20] ;GET
movi r5, [fp + 0] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
addi r5, r0, 48 ;GET
sub r4, r4, r5 ;SUB

addi r5, r0, 12 ;GET
sl r4, r4, r5 ;LEFT_SHIFT

movi [fp + 4], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

movi r4, [fp + 4] ;GET
movi r5, [fp + 20] ;GET
movi r6, [fp + 0] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 48 ;GET
sub r5, r5, r6 ;SUB

addi r6, r0, 8 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

movi r4, [fp + 4] ;GET
movi r5, [fp + 20] ;GET
movi r6, [fp + 0] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 48 ;GET
sub r5, r5, r6 ;SUB

addi r6, r0, 4 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

movi r4, [fp + 4] ;GET
movi r5, [fp + 20] ;GET
movi r6, [fp + 0] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 48 ;GET
sub r5, r5, r6 ;SUB

add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

movi r4, [fp + 4] ;GET
add r1, r0, r4
addi sp, sp, 12
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 20
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_skip_space_old:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET

44_start:
movi r3, [fp + 12] ;GET
movi r4, [fp + 0] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
addi r4, r0, 33 ;GET
sub r1, r3, r4
jc 44_true
jz 44_false
addi r3, r0, 1
jmp 44_end
44_true:
addi r3, r0, 0
jmp 44_end
44_end:
sub r3, r3, r0
jz 44_false
movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

jmp 44_start
44_false:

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

_skip_non_space:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
movi r3, [fp + 16] ;GET
movi [fp + 0], r3 ;SET

45_start:
movi r3, [fp + 12] ;GET
movi r4, [fp + 0] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
addi r4, r0, 32 ;GET
sub r1, r4, r3
jc 45_true
jz 45_false
addi r3, r0, 1
jmp 45_end
45_true:
addi r3, r0, 0
jmp 45_end
45_end:
sub r3, r3, r0
jz 45_false
movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

jmp 45_start
45_false:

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
subi sp, sp, 48
movi [sp + 44], fp
movi [sp + 40], ra
add fp, r0, sp
addi r3, r0, string_11
lui r3, _string_hi_adrs ;GET_32
movi [fp + 0], r3 ;SET

addi r3, r0, string_12
lui r3, _string_hi_adrs ;GET_32
movi [fp + 4], r3 ;SET

addi r3, r0, string_13
lui r3, _string_hi_adrs ;GET_32
movi [fp + 8], r3 ;SET

addi r3, r0, 21568 ;GET_32
lui r3, 137 ;GET_32
movi [fp + 12], r3 ;SET

movi r4, [fp + 52] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 52], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 16], r4 ;SET

movi r4, [fp + 48] ;GET
movi r5, [fp + 52] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
mvbi [fp + 20], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 48] ;GET
movi r5, [fp + 52] ;GET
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
movi [fp + 16], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 52] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 48] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_non_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 52], r4 ;SET

movi r4, [fp + 52] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 52], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 24], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 48] ;GET
movi r5, [fp + 52] ;GET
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
movi [fp + 24], r4 ;SET

movi r4, [fp + 16] ;GET
movi [fp + 28], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 32], r4 ;SET

46_start:
movi r4, [fp + 28] ;GET
movi r5, [fp + 16] ;GET
movi r6, [fp + 24] ;GET
add r5, r5, r6 ;ADD

sub r1, r4, r5
jc 46_true
jz 46_false
addi r4, r0, 1
jmp 46_end
46_true:
addi r4, r0, 0
jmp 46_end
46_end:
sub r4, r4, r0
jz 46_false
movi r3, [fp + 32] ;GET
addi r4, r0, 1 ;GET
sub r3, r3, r4 ;SUB

addi r4, r0, 7 ;GET
and r3, r3, r4 ;BITWISE_AND

addi r4, r0, 7 ;GET
sub r1, r3, r4
jz 47_true
addi r3, r0, 0
jmp 47_end
47_true:
addi r3, r0, 1
jmp 47_end
47_end:
sub r3, r3, r0
jz 47_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 32 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _print_char
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

47_false:

movi r3, [fp + 32] ;GET
addi r4, r0, 1 ;GET
sub r3, r3, r4 ;SUB

addi r4, r0, 15 ;GET
and r3, r3, r4 ;BITWISE_AND

addi r4, r0, 15 ;GET
sub r1, r3, r4
jz 48_true
addi r3, r0, 0
jmp 48_end
48_true:
addi r3, r0, 1
jmp 48_end
48_end:
sub r3, r3, r0
jz 48_false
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
movi r3, [fp + 28] ;GET_MEMORY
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
jal _print_char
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
jal _print_char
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
jal _print_char
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

48_false:

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 28] ;GET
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
jal _print_char
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

movi r4, [fp + 32] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 32], r4 ;SET

movi r4, [fp + 28] ;GET
addi r5, r0, 1 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

movi [fp + 28], r4 ;SET

movi r4, [fp + 28] ;GET
movi r5, [fp + 16] ;GET
sub r1, r5, r4
jc 49_true
jz 49_false
addi r4, r0, 1
jmp 49_end
49_true:
addi r4, r0, 0
jmp 49_end
49_end:
movi r5, [fp + 32] ;GET
addi r6, r0, 1 ;GET
sub r5, r5, r6 ;SUB

addi r6, r0, 15 ;GET
and r5, r5, r6 ;BITWISE_AND

addi r6, r0, 15 ;GET
sub r1, r5, r6
jz 50_true
addi r5, r0, 0
jmp 50_end
50_true:
addi r5, r0, 1
jmp 50_end
50_end:
and r4, r4, r5 ;LOGICAL_AND

sub r4, r4, r0
jz 49_false
addi r4, r0, 0 ;GET
movi [fp + 32], r4 ;SET

51_start:
movi r4, [fp + 32] ;GET
addi r5, r0, 16 ;GET
sub r1, r4, r5
jc 51_true
jz 51_false
addi r4, r0, 1
jmp 51_end
51_true:
addi r4, r0, 0
jmp 51_end
51_end:
sub r4, r4, r0
jz 51_false
movi r3, [fp + 28] ;GET
movi r4, [fp + 32] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

addi r4, r0, 16 ;GET
sub r3, r3, r4 ;SUB

mvbi r3, [r3 + 0] ;GET
mvbi [fp + 36], r3 ;SET

mvbi r3, [fp + 36] ;/GET
addi r4, r0, 31 ;GET
sub r1, r4, r3
jc 52_true
jz 52_false
addi r3, r0, 1
jmp 52_end
52_true:
addi r3, r0, 0
jmp 52_end
52_end:
mvbi r4, [fp + 36] ;/GET
addi r5, r0, 127 ;GET
sub r1, r4, r5
jc 53_true
jz 53_false
addi r4, r0, 1
jmp 53_end
53_true:
addi r4, r0, 0
jmp 53_end
53_end:
and r3, r3, r4 ;LOGICAL_AND

sub r3, r3, r0
jz 52_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r3, [fp + 36] ;GET_MEMORY
mvbi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _print_char
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

52_false:

mvbi r3, [fp + 36] ;/GET
addi r4, r0, 32 ;GET
sub r1, r3, r4
jc 54_true
jz 54_false
addi r3, r0, 1
jmp 54_end
54_true:
addi r3, r0, 0
jmp 54_end
54_end:
mvbi r4, [fp + 36] ;/GET
addi r5, r0, 126 ;GET
sub r1, r5, r4
jc 55_true
jz 55_false
addi r4, r0, 1
jmp 55_end
55_true:
addi r4, r0, 0
jmp 55_end
55_end:
or r3, r3, r4 ;LOGICAL_OR

sub r3, r3, r0
jz 54_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 46 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _print_char
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

54_false:

movi r4, [fp + 32] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 32], r4 ;SET

jmp 51_start
51_false:

49_false:

jmp 46_start
46_false:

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

addi sp, sp, 48
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_write_command:
subi sp, sp, 52
movi [sp + 48], fp
movi [sp + 44], ra
add fp, r0, sp
addi r3, r0, string_14
lui r3, _string_hi_adrs ;GET_32
movi [fp + 0], r3 ;SET

movi r4, [fp + 56] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 56], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 4], r4 ;SET

movi r4, [fp + 52] ;GET
movi r5, [fp + 56] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
mvbi [fp + 8], r4 ;SET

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
movi [fp + 4], r4 ;SET

movi r4, [fp + 4] ;GET
movi [fp + 12], r4 ;SET

movi r4, [fp + 12] ;GET
movi [fp + 16], r4 ;SET

addi r4, r0, 0 ;GET
mvbi [fp + 20], r4 ;SET

addi r4, r0, 1 ;GET
movi [fp + 24], r4 ;SET

addi r4, r0, 0 ;GET
mvbi [fp + 28], r4 ;SET

addi r4, r0, 0 ;GET
mvbi [fp + 32], r4 ;SET

addi r4, r0, 0 ;GET
mvbi [fp + 36], r4 ;SET

addi r4, r0, string_15
lui r4, _string_hi_adrs ;GET_32
movi [fp + 40], r4 ;SET

56_start:
movi r4, [fp + 24] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 56_true
addi r4, r0, 0
jmp 56_end
56_true:
addi r4, r0, 1
jmp 56_end
56_end:
sub r4, r4, r0
jz 56_false
movi r4, [fp + 12] ;GET
movi [fp + 16], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 16] ;GET_MEMORY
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
jal _print_char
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
jal _print_char
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

movi r4, [fp + 24] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 57_true
addi r4, r0, 0
jmp 57_end
57_true:
addi r4, r0, 1
jmp 57_end
57_end:
sub r4, r4, r0
jz 57_false
subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _get_char
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
mvbi [fp + 28], r4 ;SET

57_false:

mvbi r4, [fp + 28] ;/GET
addi r5, r0, 13 ;GET
sub r1, r4, r5
jz 58_true
addi r4, r0, 0
jmp 58_end
58_true:
addi r4, r0, 1
jmp 58_end
58_end:
sub r4, r4, r0
jz 58_false
addi r4, r0, 0 ;GET
movi [fp + 24], r4 ;SET

58_false:

movi r4, [fp + 24] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 59_true
addi r4, r0, 0
jmp 59_end
59_true:
addi r4, r0, 1
jmp 59_end
59_end:
sub r4, r4, r0
jz 59_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r3, [fp + 28] ;GET_MEMORY
mvbi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _print_char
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
mvbi [fp + 32], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 32] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _print_char
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

59_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _get_char
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
mvbi [fp + 36], r4 ;SET

mvbi r4, [fp + 36] ;/GET
addi r5, r0, 13 ;GET
sub r1, r4, r5
jz 60_true
addi r4, r0, 0
jmp 60_end
60_true:
addi r4, r0, 1
jmp 60_end
60_end:
sub r4, r4, r0
jz 60_false
addi r4, r0, 0 ;GET
movi [fp + 24], r4 ;SET

60_false:

movi r4, [fp + 24] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 61_true
addi r4, r0, 0
jmp 61_end
61_true:
addi r4, r0, 1
jmp 61_end
61_end:
sub r4, r4, r0
jz 61_false
addi r4, r0, 0 ;GET
mvbi [fp + 20], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 28] ;GET_MEMORY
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

mvbi [fp + 20], r4 ;SET

mvbi r4, [fp + 20] ;/GET
subi sp, sp, 12
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
movi [sp + 8], r5 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r5, [fp + 32] ;GET_MEMORY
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

mvbi [fp + 20], r4 ;SET

mvbi r4, [fp + 20] ;/GET
movi r5, [fp + 12] ;GET
mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 12] ;GET
addi r5, r0, 1 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

movi [fp + 12], r4 ;SET

61_false:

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

jmp 56_start
56_false:

addi sp, sp, 52
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_run_command:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 2 ;GET_32
movi [fp + 0], r3 ;SET

addi r1, r0, 0

lui r1, 2

jr r1

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_multiply:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET


;for_init
addi r3, r0, 0 ;GET
movi [fp + 4], r3 ;SET
62_start:

;for_condition
movi r3, [fp + 4] ;GET
movi r4, [fp + 20] ;GET
sub r1, r3, r4
jc 62_true
jz 62_false
addi r3, r0, 1
jmp 62_end
62_true:
addi r3, r0, 0
jmp 62_end
62_end:
sub r1, r1, r0
jz 62_false

;for_body
movi r4, [fp + 0] ;GET
movi r5, [fp + 16] ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET


;for_iter
movi r4, [fp + 4] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET
jmp 62_start
62_false:

movi r4, [fp + 0] ;GET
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

_divide:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET

movi r3, [fp + 16] ;GET
movi [fp + 4], r3 ;SET

63_start:
movi r3, [fp + 4] ;GET
addi r4, r0, 32768 ;GET
sub r1, r3, r4
jc 63_true
jz 63_false
addi r3, r0, 1
jmp 63_end
63_true:
addi r3, r0, 0
jmp 63_end
63_end:
sub r3, r3, r0
jz 63_false
movi r4, [fp + 4] ;GET
movi r5, [fp + 20] ;GET
sub r4, r4, r5 ;SUB

movi [fp + 4], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

jmp 63_start
63_false:

movi r4, [fp + 0] ;GET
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

_mod:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET

movi r3, [fp + 16] ;GET
movi [fp + 4], r3 ;SET

64_start:
movi r3, [fp + 4] ;GET
addi r4, r0, 32768 ;GET
sub r1, r3, r4
jc 64_true
jz 64_false
addi r3, r0, 1
jmp 64_end
64_true:
addi r3, r0, 0
jmp 64_end
64_end:
sub r3, r3, r0
jz 64_false
movi r4, [fp + 4] ;GET
movi r5, [fp + 20] ;GET
sub r4, r4, r5 ;SUB

movi [fp + 4], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

jmp 64_start
64_false:

movi r4, [fp + 4] ;GET
movi r5, [fp + 20] ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

movi r4, [fp + 0] ;GET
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

_system_call:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp





movi [dp + system_call_func_number], r16

movi [dp + system_call_arg0], r17

movi [dp + system_call_arg1], r18

movi [dp + system_call_arg2], r19

movi [dp + system_call_arg3], r20

addi r3, r0, 21568 ;GET_32
lui r3, 137 ;GET_32
movi [fp + 0], r3 ;SET

addi r3, r0, 0 ;GET
movi [dp + system_call_return_value], r3 ;SET

movi r3, [dp + system_call_func_number] ;GET
addi r4, r0, 0 ;GET
sub r1, r3, r4
jz 65_true
addi r3, r0, 0
jmp 65_end
65_true:
addi r3, r0, 1
jmp 65_end
65_end:
sub r3, r3, r0
jz 65_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [dp + system_call_arg0] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _print_char
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

65_false:

movi r3, [dp + system_call_func_number] ;GET
addi r4, r0, 1 ;GET
sub r1, r3, r4
jz 66_true
addi r3, r0, 0
jmp 66_end
66_true:
addi r3, r0, 1
jmp 66_end
66_end:
sub r3, r3, r0
jz 66_false
movi r3, [dp + system_call_arg0] ;GET
addi r4, r0, 0 ;GET
sub r1, r3, r4
jz 67_true
addi r3, r0, 0
jmp 67_end
67_true:
addi r3, r0, 1
jmp 67_end
67_end:
sub r3, r3, r0
jz 67_false
subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _get_char
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [dp + system_call_return_value], r4 ;SET

67_false:

movi r4, [dp + system_call_arg0] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 68_true
addi r4, r0, 0
jmp 68_end
68_true:
addi r4, r0, 1
jmp 68_end
68_end:
sub r4, r4, r0
jz 68_false
subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _get_char_instant
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [dp + system_call_return_value], r4 ;SET

68_false:

movi r4, [dp + system_call_arg0] ;GET
addi r5, r0, 2 ;GET
sub r1, r4, r5
jz 69_true
addi r4, r0, 0
jmp 69_end
69_true:
addi r4, r0, 1
jmp 69_end
69_end:
sub r4, r4, r0
jz 69_false
subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _keyboardhit
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [dp + system_call_return_value], r4 ;SET

69_false:

66_false:

movi r4, [dp + system_call_func_number] ;GET
addi r5, r0, 2 ;GET
sub r1, r4, r5
jz 70_true
addi r4, r0, 0
jmp 70_end
70_true:
addi r4, r0, 1
jmp 70_end
70_end:
sub r4, r4, r0
jz 70_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [dp + system_call_arg0] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _printString
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

70_false:

movi r3, [dp + system_call_func_number] ;GET
addi r4, r0, 10 ;GET
sub r1, r3, r4
jz 71_true
addi r3, r0, 0
jmp 71_end
71_true:
addi r3, r0, 1
jmp 71_end
71_end:
sub r3, r3, r0
jz 71_false
addi r1, r0, _shell

jr r1

71_false:

movi r17, [dp + system_call_return_value]

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_setMountValues:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 256 ;GET_32
lui r3, 7 ;GET_32
movi [fp + 0], r3 ;SET

movi r4, [fp + 12] ;GET
movi r5, [fp + 0] ;GET
movi [r5 + 0], r4 ;SET

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getMountValues:
subi sp, sp, 20
movi [sp + 16], fp
movi [sp + 12], ra
add fp, r0, sp
addi r3, r0, 256 ;GET_32
lui r3, 7 ;GET_32
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
movi r3, [r3 + 0] ;GET
movi [fp + 4], r3 ;SET

addi r3, r0, string_27
lui r3, _string_hi_adrs ;GET_32
movi [fp + 8], r3 ;SET

movi r3, [fp + 4] ;GET
addi r4, r0, 0 ;GET
sub r1, r3, r4
jz 72_true
addi r3, r0, 0
jmp 72_end
72_true:
addi r3, r0, 1
jmp 72_end
72_end:
sub r3, r3, r0
jz 72_false
subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _mount_command
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 4], r4 ;SET

72_false:

movi r4, [fp + 4] ;GET
add r1, r0, r4
addi sp, sp, 12
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 20
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getFileInstanceTable:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 7 ;GET_32
add r1, r0, r3
addi sp, sp, 0
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getMountValuesBase:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
addi r3, r0, 256 ;GET_32
lui r3, 7 ;GET_32
add r1, r0, r3
addi sp, sp, 0
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getSectorsPerCluster:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getMountValuesBase
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 4 ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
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

_mount_command:
subi sp, sp, 100
movi [sp + 96], fp
movi [sp + 92], ra
add fp, r0, sp
addi r3, r0, 256 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getMountValuesBase
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 4], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getDiskBufferBase
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 8], r3 ;SET

movi r3, [fp + 8] ;GET
movi [fp + 12], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _SD_init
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
movi r3, [fp + 8] ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _diskRead
addi sp, sp, 8
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET







addi r3, r0, 512 ;GET
movi [fp + 40], r3 ;SET


movi r4, [fp + 12] ;GET
addi r5, r0, 13 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi [fp + 16], r4 ;SET

movi r4, [fp + 12] ;GET
addi r5, r0, 16 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi [fp + 20], r4 ;SET

movi r4, [fp + 12] ;GET
addi r5, r0, 17 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 12] ;GET
addi r6, r0, 18 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 8 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 24], r4 ;SET

movi r4, [fp + 12] ;GET
addi r5, r0, 22 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 12] ;GET
addi r6, r0, 23 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 8 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 28], r4 ;SET

movi r4, [fp + 12] ;GET
addi r5, r0, 14 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 12] ;GET
addi r6, r0, 15 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 8 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 32], r4 ;SET

movi r4, [fp + 12] ;GET
addi r5, r0, 17 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 12] ;GET
addi r6, r0, 18 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 8 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 36], r4 ;SET

movi r4, [fp + 12] ;GET
addi r5, r0, 510 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 12] ;GET
addi r6, r0, 511 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 8 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 44], r4 ;SET

movi r4, [fp + 44] ;GET
addi r5, r0, 43605 ;GET
sub r1, r5, r4
jz 73_true
addi r4, r0, 1
jmp 73_end
73_true:
addi r4, r0, 0
jmp 73_end
73_end:
sub r4, r4, r0
jz 73_false
addi r3, r0, string_28
lui r3, _string_hi_adrs ;GET_32
movi [fp + 48], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 48] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _exit
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

73_false:

movi r4, [fp + 16] ;GET
movi r5, [fp + 4] ;GET
addi r6, r0, 4 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET




movi r4, [fp + 32] ;GET
movi [fp + 52], r4 ;SET


movi r4, [fp + 28] ;GET
addi r5, r0, 1 ;GET
sl r4, r4, r5 ;LEFT_SHIFT

movi [fp + 64], r4 ;SET

movi r4, [fp + 52] ;GET
movi r5, [fp + 64] ;GET
add r4, r4, r5 ;ADD

movi [fp + 56], r4 ;SET


movi r4, [fp + 36] ;GET
addi r5, r0, 5 ;GET
sl r4, r4, r5 ;LEFT_SHIFT

movi r5, [fp + 40] ;GET
add r4, r4, r5 ;ADD

addi r5, r0, 1 ;GET
sub r4, r4, r5 ;SUB

addi r5, r0, 9 ;GET
sr r4, r4, r5 ;RIGHT_SHIFT

movi [fp + 68], r4 ;SET

movi r4, [fp + 56] ;GET
movi r5, [fp + 68] ;GET
add r4, r4, r5 ;ADD

movi [fp + 60], r4 ;SET

addi r4, r0, string_29
lui r4, _string_hi_adrs ;GET_32
movi [fp + 72], r4 ;SET

addi r4, r0, string_30
lui r4, _string_hi_adrs ;GET_32
movi [fp + 76], r4 ;SET

addi r4, r0, string_31
lui r4, _string_hi_adrs ;GET_32
movi [fp + 80], r4 ;SET

addi r4, r0, string_32
lui r4, _string_hi_adrs ;GET_32
movi [fp + 84], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 72] ;GET_MEMORY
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
movi r4, [fp + 52] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _print_bcd
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _cr
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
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
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _print_bcd
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _cr
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 80] ;GET_MEMORY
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
movi r4, [fp + 60] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _print_bcd
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _cr
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 84] ;GET_MEMORY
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
movi r4, [fp + 16] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _print_bcd
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _cr
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

movi r4, [fp + 52] ;GET
movi r5, [fp + 56] ;GET
addi r6, r0, 8 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi r5, [fp + 60] ;GET
addi r6, r0, 16 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 88], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 88] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _setMountValues
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

movi r5, [fp + 88] ;GET
add r1, r0, r5
addi sp, sp, 92
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 100
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getDiskIOBase:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
addi r3, r0, 256 ;GET_32
lui r3, 19 ;GET_32
add r1, r0, r3
addi sp, sp, 0
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getDiskBufferBase:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
addi r3, r0, 0 ;GET_32
lui r3, 8 ;GET_32
add r1, r0, r3
addi sp, sp, 0
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_dir_command:
subi sp, sp, 76
movi [sp + 72], fp
movi [sp + 68], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getMountValues
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

addi r3, r0, 256 ;GET_32
lui r3, 19 ;GET_32
movi [fp + 4], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getDiskBufferBase
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 8], r3 ;SET

movi r3, [fp + 8] ;GET
movi [fp + 12], r3 ;SET

addi r3, r0, string_33
lui r3, _string_hi_adrs ;GET_32
movi [fp + 16], r3 ;SET




movi r4, [fp + 0] ;GET
addi r5, r0, 255 ;GET
and r4, r4, r5 ;BITWISE_AND

movi [fp + 20], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 8 ;GET
sr r4, r4, r5 ;RIGHT_SHIFT

addi r5, r0, 255 ;GET
and r4, r4, r5 ;BITWISE_AND

movi [fp + 24], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 16 ;GET
sr r4, r4, r5 ;RIGHT_SHIFT

addi r5, r0, 255 ;GET
and r4, r4, r5 ;BITWISE_AND

movi [fp + 28], r4 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 0 ;GET
sub r1, r4, r5
jz 74_true
addi r4, r0, 0
jmp 74_end
74_true:
addi r4, r0, 1
jmp 74_end
74_end:
sub r4, r4, r0
jz 74_false
addi r3, r0, string_34
lui r3, _string_hi_adrs ;GET_32
movi [fp + 32], r3 ;SET

74_false:

addi r3, r0, 0 ;GET
movi [fp + 36], r3 ;SET


;for_init
movi r3, [fp + 24] ;GET
movi [fp + 40], r3 ;SET
75_start:

;for_condition
movi r3, [fp + 40] ;GET
movi r4, [fp + 28] ;GET
sub r1, r3, r4
jc 75_true
jz 75_false
addi r3, r0, 1
jmp 75_end
75_true:
addi r3, r0, 0
jmp 75_end
75_end:
sub r1, r1, r0
jz 75_false

;for_body
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 40] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r3, [fp + 8] ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _diskRead
addi sp, sp, 8
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET


;for_init
addi r3, r0, 0 ;GET
movi [fp + 44], r3 ;SET
76_start:

;for_condition
movi r3, [fp + 44] ;GET
addi r4, r0, 512 ;GET
sub r1, r3, r4
jc 76_true
jz 76_false
addi r3, r0, 1
jmp 76_end
76_true:
addi r3, r0, 0
jmp 76_end
76_end:
sub r1, r1, r0
jz 76_false

;for_body
movi r3, [fp + 12] ;GET
movi r4, [fp + 44] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

addi r4, r0, 11 ;GET
add r3, r3, r4 ;ADD

mvbi r3, [r3 + 0] ;GET
movi [fp + 48], r3 ;SET

movi r3, [fp + 12] ;GET
movi r4, [fp + 44] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
movi [fp + 52], r3 ;SET

movi r3, [fp + 48] ;GET
addi r4, r0, 15 ;GET
sub r1, r4, r3
jz 77_true
addi r3, r0, 1
jmp 77_end
77_true:
addi r3, r0, 0
jmp 77_end
77_end:
movi r4, [fp + 52] ;GET
addi r5, r0, 128 ;GET
sub r1, r4, r5
jc 78_true
jz 78_false
addi r4, r0, 1
jmp 78_end
78_true:
addi r4, r0, 0
jmp 78_end
78_end:
and r3, r3, r4 ;LOGICAL_AND

movi r4, [fp + 52] ;GET
addi r5, r0, 0 ;GET
sub r1, r5, r4
jc 79_true
jz 79_false
addi r4, r0, 1
jmp 79_end
79_true:
addi r4, r0, 0
jmp 79_end
79_end:
and r3, r3, r4 ;LOGICAL_AND

sub r3, r3, r0
jz 77_false
movi r3, [fp + 36] ;GET
addi r4, r0, 0 ;GET
sub r1, r4, r3
jc 80_true
jz 80_false
addi r3, r0, 1
jmp 80_end
80_true:
addi r3, r0, 0
jmp 80_end
80_end:
sub r3, r3, r0
jz 80_false
movi r3, [fp + 48] ;GET
addi r4, r0, 8 ;GET
sub r1, r4, r3
jz 81_true
addi r3, r0, 1
jmp 81_end
81_true:
addi r3, r0, 0
jmp 81_end
81_end:
sub r3, r3, r0
jz 81_false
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

81_false:

80_false:

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 5 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
subi sp, sp, 4
movi r3, [fp + 36] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _mod
addi sp, sp, 8
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
addi r4, r0, 0 ;GET
sub r1, r3, r4
jz 82_true
addi r3, r0, 0
jmp 82_end
82_true:
addi r3, r0, 1
jmp 82_end
82_end:
sub r3, r3, r0
jz 82_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _cr
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

82_false:

movi r3, [fp + 48] ;GET
addi r4, r0, 16 ;GET
and r3, r3, r4 ;BITWISE_AND

addi r4, r0, 16 ;GET
sub r1, r3, r4
jz 83_true
addi r3, r0, 0
jmp 83_end
83_true:
addi r3, r0, 1
jmp 83_end
83_end:
sub r3, r3, r0
jz 83_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r3, r0, 42 ;GET
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

83_false:

movi r3, [fp + 48] ;GET
addi r4, r0, 16 ;GET
and r3, r3, r4 ;BITWISE_AND

addi r4, r0, 16 ;GET
sub r1, r4, r3
jz 84_true
addi r3, r0, 1
jmp 84_end
84_true:
addi r3, r0, 0
jmp 84_end
84_end:
sub r3, r3, r0
jz 84_false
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

84_false:

movi r3, [fp + 48] ;GET
addi r4, r0, 8 ;GET
sub r1, r3, r4
jz 85_true
addi r3, r0, 0
jmp 85_end
85_true:
addi r3, r0, 1
jmp 85_end
85_end:
sub r3, r3, r0
jz 85_false
addi r3, r0, string_35
lui r3, _string_hi_adrs ;GET_32
movi [fp + 56], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 56] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

85_false:

movi r3, [fp + 48] ;GET
addi r4, r0, 8 ;GET
sub r1, r4, r3
jz 86_true
addi r3, r0, 1
jmp 86_end
86_true:
addi r3, r0, 0
jmp 86_end
86_end:
sub r3, r3, r0
jz 86_false
movi r4, [fp + 36] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 36], r4 ;SET

86_false:


;for_init
addi r3, r0, 0 ;GET
movi [fp + 60], r3 ;SET
87_start:

;for_condition
movi r3, [fp + 60] ;GET
addi r4, r0, 11 ;GET
sub r1, r3, r4
jc 87_true
jz 87_false
addi r3, r0, 1
jmp 87_end
87_true:
addi r3, r0, 0
jmp 87_end
87_end:
sub r1, r1, r0
jz 87_false

;for_body
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 12] ;GET
movi r4, [fp + 44] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

movi r4, [fp + 60] ;GET
add r3, r3, r4 ;ADD

mvbi r3, [r3 + 0] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _printChar
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET


;for_iter
movi r4, [fp + 60] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 60], r4 ;SET
jmp 87_start
87_false:

movi r4, [fp + 48] ;GET
addi r5, r0, 8 ;GET
sub r1, r4, r5
jz 88_true
addi r4, r0, 0
jmp 88_end
88_true:
addi r4, r0, 1
jmp 88_end
88_end:
sub r4, r4, r0
jz 88_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _cr
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

88_false:

77_false:


;for_iter
movi r4, [fp + 44] ;GET
addi r5, r0, 32 ;GET
add r4, r4, r5 ;ADD

movi [fp + 44], r4 ;SET
jmp 76_start
76_false:


;for_iter
movi r4, [fp + 40] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 40], r4 ;SET
jmp 75_start
75_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _cr
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, string_36
lui r4, _string_hi_adrs ;GET_32
movi [fp + 64], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
addi r4, r0, 9 ;GET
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
addi r4, r0, 9 ;GET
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
movi r4, [fp + 36] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _print_bcd
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 64] ;GET_MEMORY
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
jal _cr
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 0 ;GET
add r1, r0, r4
addi sp, sp, 68
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 76
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_searchfile_command:
subi sp, sp, 20
movi [sp + 16], fp
movi [sp + 12], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 20] ;GET
movi r4, [fp + 24] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _searchFile
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 9 ;GET
sr r3, r3, r4 ;RIGHT_SHIFT

movi [fp + 4], r3 ;SET

movi r3, [fp + 0] ;GET
addi r4, r0, 511 ;GET
and r3, r3, r4 ;BITWISE_AND

movi [fp + 8], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 4] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _print_hex
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _cr
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 8] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _print_hex
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _cr
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi sp, sp, 20
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getDirectoryStart:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
movi r3, [fp + 8] ;GET
addi r4, r0, 8 ;GET
sr r3, r3, r4 ;RIGHT_SHIFT

addi r4, r0, 255 ;GET
and r3, r3, r4 ;BITWISE_AND

add r1, r0, r3
addi sp, sp, 0
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getDataStart:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
movi r3, [fp + 8] ;GET
addi r4, r0, 16 ;GET
sr r3, r3, r4 ;RIGHT_SHIFT

addi r4, r0, 255 ;GET
and r3, r3, r4 ;BITWISE_AND

add r1, r0, r3
addi sp, sp, 0
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getFATStart:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
movi r3, [fp + 8] ;GET
addi r4, r0, 255 ;GET
and r3, r3, r4 ;BITWISE_AND

add r1, r0, r3
addi sp, sp, 0
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_makeUppercase:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
addi r3, r0, 0 ;GET
movi [fp + 0], r3 ;SET

89_start:
movi r3, [fp + 0] ;GET
addi r4, r0, 256 ;GET
sub r1, r3, r4
jc 89_true
jz 89_false
addi r3, r0, 1
jmp 89_end
89_true:
addi r3, r0, 0
jmp 89_end
89_end:
movi r4, [fp + 12] ;GET
movi r5, [fp + 0] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
addi r5, r0, 0 ;GET
sub r1, r5, r4
jz 90_true
addi r4, r0, 1
jmp 90_end
90_true:
addi r4, r0, 0
jmp 90_end
90_end:
and r3, r3, r4 ;LOGICAL_AND

sub r3, r3, r0
jz 89_false
movi r3, [fp + 12] ;GET
movi r4, [fp + 0] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
addi r4, r0, 96 ;GET
sub r1, r4, r3
jc 91_true
jz 91_false
addi r3, r0, 1
jmp 91_end
91_true:
addi r3, r0, 0
jmp 91_end
91_end:
movi r4, [fp + 12] ;GET
movi r5, [fp + 0] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
addi r5, r0, 123 ;GET
sub r1, r4, r5
jc 92_true
jz 92_false
addi r4, r0, 1
jmp 92_end
92_true:
addi r4, r0, 0
jmp 92_end
92_end:
and r3, r3, r4 ;LOGICAL_AND

sub r3, r3, r0
jz 91_false
movi r4, [fp + 12] ;GET
movi r5, [fp + 0] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
addi r5, r0, 32 ;GET
sub r4, r4, r5 ;SUB

movi r5, [fp + 12] ;GET
movi r6, [fp + 0] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET

91_false:

movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

jmp 89_start
89_false:

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_searchFile:
subi sp, sp, 68
movi [sp + 64], fp
movi [sp + 60], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getMountValues
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 0] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _getDirectoryStart
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 4], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 0] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _getDataStart
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 8], r3 ;SET

addi r3, r0, string_37
lui r3, _string_hi_adrs ;GET_32
movi [fp + 12], r3 ;SET

addi r3, r0, string_38
lui r3, _string_hi_adrs ;GET_32
movi [fp + 16], r3 ;SET

addi r3, r0, string_39
lui r3, _string_hi_adrs ;GET_32
movi [fp + 20], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 68] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _makeUppercase
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi r3, r0, 0 ;GET
movi [fp + 24], r3 ;SET


;for_init
addi r4, r0, 0 ;GET
movi [fp + 24], r4 ;SET
93_start:

;for_condition
movi r4, [fp + 24] ;GET
addi r5, r0, 8 ;GET
sub r1, r4, r5
jc 93_true
jz 93_false
addi r4, r0, 1
jmp 93_end
93_true:
addi r4, r0, 0
jmp 93_end
93_end:
sub r1, r1, r0
jz 93_false

;for_body
addi r4, r0, 32 ;GET
movi r5, [fp + 12] ;GET
movi r6, [fp + 24] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET


;for_iter
movi r4, [fp + 24] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 24], r4 ;SET
jmp 93_start
93_false:


;for_init
addi r4, r0, 0 ;GET
movi [fp + 24], r4 ;SET
94_start:

;for_condition
movi r4, [fp + 24] ;GET
addi r5, r0, 3 ;GET
sub r1, r4, r5
jc 94_true
jz 94_false
addi r4, r0, 1
jmp 94_end
94_true:
addi r4, r0, 0
jmp 94_end
94_end:
sub r1, r1, r0
jz 94_false

;for_body
addi r4, r0, 32 ;GET
movi r5, [fp + 16] ;GET
movi r6, [fp + 24] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET


;for_iter
movi r4, [fp + 24] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 24], r4 ;SET
jmp 94_start
94_false:

addi r4, r0, 0 ;GET
movi [fp + 24], r4 ;SET

95_start:
movi r4, [fp + 24] ;GET
addi r5, r0, 8 ;GET
sub r1, r4, r5
jc 95_true
jz 95_false
addi r4, r0, 1
jmp 95_end
95_true:
addi r4, r0, 0
jmp 95_end
95_end:
movi r5, [fp + 68] ;GET
movi r6, [fp + 24] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 46 ;GET
sub r1, r6, r5
jz 96_true
addi r5, r0, 1
jmp 96_end
96_true:
addi r5, r0, 0
jmp 96_end
96_end:
and r4, r4, r5 ;LOGICAL_AND

movi r5, [fp + 68] ;GET
movi r6, [fp + 24] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 0 ;GET
sub r1, r6, r5
jc 97_true
jz 97_false
addi r5, r0, 1
jmp 97_end
97_true:
addi r5, r0, 0
jmp 97_end
97_end:
and r4, r4, r5 ;LOGICAL_AND

sub r4, r4, r0
jz 95_false
movi r4, [fp + 68] ;GET
movi r5, [fp + 24] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 12] ;GET
movi r6, [fp + 24] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 24] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 24], r4 ;SET

jmp 95_start
95_false:

movi r4, [fp + 24] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 24], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 28], r4 ;SET

98_start:
movi r4, [fp + 24] ;GET
addi r5, r0, 11 ;GET
sub r1, r4, r5
jc 98_true
jz 98_false
addi r4, r0, 1
jmp 98_end
98_true:
addi r4, r0, 0
jmp 98_end
98_end:
movi r5, [fp + 68] ;GET
movi r6, [fp + 24] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 0 ;GET
sub r1, r6, r5
jz 99_true
addi r5, r0, 1
jmp 99_end
99_true:
addi r5, r0, 0
jmp 99_end
99_end:
movi r6, [fp + 68] ;GET
movi r7, [fp + 24] ;GET
add r2, r0, r7
add r6, r6, r2 ;ADD_POINTER

mvbi r6, [r6 + 0] ;GET
addi r7, r0, 32 ;GET
sub r1, r7, r6
jz 100_true
addi r6, r0, 1
jmp 100_end
100_true:
addi r6, r0, 0
jmp 100_end
100_end:
or r5, r5, r6 ;LOGICAL_OR

and r4, r4, r5 ;LOGICAL_AND

movi r5, [fp + 68] ;GET
movi r6, [fp + 24] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 0 ;GET
sub r1, r6, r5
jc 101_true
jz 101_false
addi r5, r0, 1
jmp 101_end
101_true:
addi r5, r0, 0
jmp 101_end
101_end:
and r4, r4, r5 ;LOGICAL_AND

sub r4, r4, r0
jz 98_false
movi r4, [fp + 68] ;GET
movi r5, [fp + 24] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 16] ;GET
movi r6, [fp + 28] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 24] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 24], r4 ;SET

movi r4, [fp + 28] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 28], r4 ;SET

jmp 98_start
98_false:


;for_init
addi r4, r0, 0 ;GET
movi [fp + 24], r4 ;SET
102_start:

;for_condition
movi r4, [fp + 24] ;GET
addi r5, r0, 8 ;GET
sub r1, r4, r5
jc 102_true
jz 102_false
addi r4, r0, 1
jmp 102_end
102_true:
addi r4, r0, 0
jmp 102_end
102_end:
sub r1, r1, r0
jz 102_false

;for_body
movi r4, [fp + 12] ;GET
movi r5, [fp + 24] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 20] ;GET
movi r6, [fp + 24] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET


;for_iter
movi r4, [fp + 24] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 24], r4 ;SET
jmp 102_start
102_false:

movi r4, [fp + 24] ;GET
movi [fp + 28], r4 ;SET


;for_init
addi r4, r0, 0 ;GET
movi [fp + 24], r4 ;SET
103_start:

;for_condition
movi r4, [fp + 24] ;GET
addi r5, r0, 3 ;GET
sub r1, r4, r5
jc 103_true
jz 103_false
addi r4, r0, 1
jmp 103_end
103_true:
addi r4, r0, 0
jmp 103_end
103_end:
sub r1, r1, r0
jz 103_false

;for_body
movi r4, [fp + 16] ;GET
movi r5, [fp + 24] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 20] ;GET
movi r6, [fp + 28] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 28] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 28], r4 ;SET


;for_iter
movi r4, [fp + 24] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 24], r4 ;SET
jmp 103_start
103_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _getDiskBufferBase
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 32], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 36], r4 ;SET

addi r4, r0, 11 ;GET
movi [fp + 40], r4 ;SET


;for_init
movi r3, [fp + 4] ;GET
movi [fp + 44], r3 ;SET
104_start:

;for_condition
movi r3, [fp + 44] ;GET
movi r4, [fp + 8] ;GET
sub r1, r3, r4
jc 104_true
jz 104_false
addi r3, r0, 1
jmp 104_end
104_true:
addi r3, r0, 0
jmp 104_end
104_end:
sub r1, r1, r0
jz 104_false

;for_body
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 44] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r3, [fp + 32] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _diskRead
addi sp, sp, 8
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET


;for_init
addi r4, r0, 0 ;GET
movi [fp + 24], r4 ;SET
105_start:

;for_condition
movi r4, [fp + 24] ;GET
addi r5, r0, 512 ;GET
sub r1, r4, r5
jc 105_true
jz 105_false
addi r4, r0, 1
jmp 105_end
105_true:
addi r4, r0, 0
jmp 105_end
105_end:
sub r1, r1, r0
jz 105_false

;for_body
movi r3, [fp + 32] ;GET
movi r4, [fp + 24] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

addi r4, r0, 11 ;GET
add r3, r3, r4 ;ADD

mvbi r3, [r3 + 0] ;GET
movi [fp + 48], r3 ;SET

movi r3, [fp + 32] ;GET
movi r4, [fp + 24] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

mvbi r3, [r3 + 0] ;GET
movi [fp + 52], r3 ;SET

movi r3, [fp + 48] ;GET
addi r4, r0, 15 ;GET
sub r1, r4, r3
jz 106_true
addi r3, r0, 1
jmp 106_end
106_true:
addi r3, r0, 0
jmp 106_end
106_end:
movi r4, [fp + 52] ;GET
addi r5, r0, 128 ;GET
sub r1, r4, r5
jc 107_true
jz 107_false
addi r4, r0, 1
jmp 107_end
107_true:
addi r4, r0, 0
jmp 107_end
107_end:
and r3, r3, r4 ;LOGICAL_AND

movi r4, [fp + 52] ;GET
addi r5, r0, 0 ;GET
sub r1, r5, r4
jc 108_true
jz 108_false
addi r4, r0, 1
jmp 108_end
108_true:
addi r4, r0, 0
jmp 108_end
108_end:
and r3, r3, r4 ;LOGICAL_AND

sub r3, r3, r0
jz 106_false
movi r4, [fp + 36] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 36], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 40] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 20] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 32] ;GET
movi r5, [fp + 24] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _compare_fixed_string
addi sp, sp, 12
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 56], r4 ;SET

movi r4, [fp + 56] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 109_true
addi r4, r0, 0
jmp 109_end
109_true:
addi r4, r0, 1
jmp 109_end
109_end:
sub r4, r4, r0
jz 109_false
movi r3, [fp + 44] ;GET
addi r4, r0, 9 ;GET
sl r3, r3, r4 ;LEFT_SHIFT

movi r4, [fp + 24] ;GET
add r3, r3, r4 ;ADD

add r1, r0, r3
addi sp, sp, 60
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

109_false:

106_false:


;for_iter
movi r4, [fp + 24] ;GET
addi r5, r0, 32 ;GET
add r4, r4, r5 ;ADD

movi [fp + 24], r4 ;SET
jmp 105_start
105_false:


;for_iter
movi r4, [fp + 44] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 44], r4 ;SET
jmp 104_start
104_false:

addi r4, r0, 0 ;GET_32
lui r4, 1 ;GET_32
add r1, r0, r4
addi sp, sp, 60
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 68
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_openFile:
subi sp, sp, 60
movi [sp + 56], fp
movi [sp + 52], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getFileInstanceTable
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
movi [fp + 4], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getMountValues
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 8], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 8] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _getDirectoryStart
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 12], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 8] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _getFATStart
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 16], r3 ;SET


subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 60] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _searchFile
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 20], r4 ;SET

movi r4, [fp + 20] ;GET
addi r5, r0, 0 ;GET_32
lui r5, 1 ;GET_32
sub r1, r4, r5
jz 110_true
addi r4, r0, 0
jmp 110_end
110_true:
addi r4, r0, 1
jmp 110_end
110_end:
sub r4, r4, r0
jz 110_false
addi r3, r0, 255 ;GET
add r1, r0, r3
addi sp, sp, 52
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

110_false:

movi r4, [fp + 20] ;GET
addi r5, r0, 9 ;GET
sr r4, r4, r5 ;RIGHT_SHIFT

movi [fp + 24], r4 ;SET

movi r4, [fp + 20] ;GET
addi r5, r0, 511 ;GET
and r4, r4, r5 ;BITWISE_AND

movi [fp + 28], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _getDiskBufferBase
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 32], r4 ;SET

movi r4, [fp + 32] ;GET
movi r5, [fp + 28] ;GET
add r4, r4, r5 ;ADD

movi [fp + 36], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 24] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 32] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _diskRead
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

movi r4, [fp + 36] ;GET
addi r5, r0, 26 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 36] ;GET
addi r6, r0, 27 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 8 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 40], r4 ;SET

movi r4, [fp + 36] ;GET
addi r5, r0, 28 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 36] ;GET
addi r6, r0, 29 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 8 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi r5, [fp + 36] ;GET
addi r6, r0, 30 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 16 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi r5, [fp + 36] ;GET
addi r6, r0, 31 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 24 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 44], r4 ;SET

addi r4, r0, 0 ;GET
movi [fp + 48], r4 ;SET

111_start:
movi r4, [fp + 48] ;GET
addi r5, r0, 256 ;GET
sub r1, r4, r5
jc 111_true
jz 111_false
addi r4, r0, 1
jmp 111_end
111_true:
addi r4, r0, 0
jmp 111_end
111_end:
movi r5, [fp + 0] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 10 ;GET
add r5, r5, r6 ;ADD

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 0 ;GET
sub r1, r6, r5
jz 112_true
addi r5, r0, 1
jmp 112_end
112_true:
addi r5, r0, 0
jmp 112_end
112_end:
and r4, r4, r5 ;LOGICAL_AND

sub r4, r4, r0
jz 111_false
movi r4, [fp + 48] ;GET
addi r5, r0, 16 ;GET
add r4, r4, r5 ;ADD

movi [fp + 48], r4 ;SET

jmp 111_start
111_false:

movi r4, [fp + 48] ;GET
addi r5, r0, 256 ;GET
sub r1, r4, r5
jz 113_true
addi r4, r0, 0
jmp 113_end
113_true:
addi r4, r0, 1
jmp 113_end
113_end:
sub r4, r4, r0
jz 113_false
addi r3, r0, 256 ;GET
add r1, r0, r3
addi sp, sp, 52
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

113_false:

movi r4, [fp + 44] ;GET
addi r5, r0, 255 ;GET
and r4, r4, r5 ;BITWISE_AND

movi r5, [fp + 0] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 0 ;GET
add r5, r5, r6 ;ADD

mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 44] ;GET
addi r5, r0, 8 ;GET
sr r4, r4, r5 ;RIGHT_SHIFT

addi r5, r0, 255 ;GET
and r4, r4, r5 ;BITWISE_AND

movi r5, [fp + 0] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 1 ;GET
add r5, r5, r6 ;ADD

mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 44] ;GET
addi r5, r0, 16 ;GET
sr r4, r4, r5 ;RIGHT_SHIFT

addi r5, r0, 255 ;GET
and r4, r4, r5 ;BITWISE_AND

movi r5, [fp + 0] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 2 ;GET
add r5, r5, r6 ;ADD

mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 44] ;GET
addi r5, r0, 24 ;GET
sr r4, r4, r5 ;RIGHT_SHIFT

addi r5, r0, 255 ;GET
and r4, r4, r5 ;BITWISE_AND

movi r5, [fp + 0] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 3 ;GET
add r5, r5, r6 ;ADD

mvbi [r5 + 0], r4 ;SET

addi r4, r0, 0 ;GET
movi r5, [fp + 0] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 4 ;GET
add r5, r5, r6 ;ADD

mvbi [r5 + 0], r4 ;SET

addi r4, r0, 0 ;GET
movi r5, [fp + 0] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 5 ;GET
add r5, r5, r6 ;ADD

mvbi [r5 + 0], r4 ;SET

addi r4, r0, 0 ;GET
movi r5, [fp + 0] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 6 ;GET
add r5, r5, r6 ;ADD

mvbi [r5 + 0], r4 ;SET

addi r4, r0, 0 ;GET
movi r5, [fp + 0] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 7 ;GET
add r5, r5, r6 ;ADD

mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 40] ;GET
addi r5, r0, 255 ;GET
and r4, r4, r5 ;BITWISE_AND

movi r5, [fp + 0] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 8 ;GET
add r5, r5, r6 ;ADD

mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 40] ;GET
addi r5, r0, 8 ;GET
sr r4, r4, r5 ;RIGHT_SHIFT

addi r5, r0, 255 ;GET
and r4, r4, r5 ;BITWISE_AND

movi r5, [fp + 0] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 9 ;GET
add r5, r5, r6 ;ADD

mvbi [r5 + 0], r4 ;SET

addi r4, r0, 1 ;GET
movi r5, [fp + 0] ;GET
movi r6, [fp + 48] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 10 ;GET
add r5, r5, r6 ;ADD

mvbi [r5 + 0], r4 ;SET

movi r4, [fp + 48] ;GET
add r1, r0, r4
addi sp, sp, 52
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

addi sp, sp, 60
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_closeFile:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getFileInstanceTable
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

movi r3, [fp + 16] ;GET
addi r4, r0, 240 ;GET
sub r1, r4, r3
jc 114_true
jz 114_false
addi r3, r0, 1
jmp 114_end
114_true:
addi r3, r0, 0
jmp 114_end
114_end:
sub r3, r3, r0
jz 114_false
addi r3, r0, 1 ;GET
add r1, r0, r3
addi sp, sp, 8
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

114_false:


;for_init
addi r3, r0, 0 ;GET
movi [fp + 4], r3 ;SET
115_start:

;for_condition
movi r3, [fp + 4] ;GET
addi r4, r0, 16 ;GET
sub r1, r3, r4
jc 115_true
jz 115_false
addi r3, r0, 1
jmp 115_end
115_true:
addi r3, r0, 0
jmp 115_end
115_end:
sub r1, r1, r0
jz 115_false

;for_body
addi r4, r0, 0 ;GET
movi r5, [fp + 0] ;GET
movi r6, [fp + 16] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

movi r6, [fp + 4] ;GET
add r5, r5, r6 ;ADD

mvbi [r5 + 0], r4 ;SET


;for_iter
movi r4, [fp + 4] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET
jmp 115_start
115_false:

addi r4, r0, 0 ;GET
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

_isFileOpen:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getFileInstanceTable
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

movi r3, [fp + 0] ;GET
movi r4, [fp + 12] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

addi r4, r0, 10 ;GET
add r3, r3, r4 ;ADD

mvbi r3, [r3 + 0] ;GET
add r1, r0, r3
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

_checkFileHandleValid:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
movi r3, [fp + 16] ;GET
addi r4, r0, 240 ;GET
sub r1, r4, r3
jc 116_true
jz 116_false
addi r3, r0, 1
jmp 116_end
116_true:
addi r3, r0, 0
jmp 116_end
116_end:
sub r3, r3, r0
jz 116_false
addi r3, r0, string_40
lui r3, _string_hi_adrs ;GET_32
movi [fp + 0], r3 ;SET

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
jal _exit
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

116_false:

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 16] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _isFileOpen
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
addi r4, r0, 0 ;GET
sub r1, r3, r4
jz 117_true
addi r3, r0, 0
jmp 117_end
117_true:
addi r3, r0, 1
jmp 117_end
117_end:
sub r3, r3, r0
jz 117_false
addi r3, r0, string_41
lui r3, _string_hi_adrs ;GET_32
movi [fp + 4], r3 ;SET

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

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _exit
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

117_false:

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getFileSeek:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 16] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _checkFileHandleValid
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getFileInstanceTable
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 4], r3 ;SET

addi r4, r0, 0 ;GET
movi r4, [fp + 0] ;GET
movi r5, [fp + 16] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

addi r5, r0, 4 ;GET
add r4, r4, r5 ;ADD

mvbi r4, [r4 + 0] ;GET
movi [fp + 4], r4 ;SET

movi r4, [fp + 4] ;GET
movi r5, [fp + 0] ;GET
movi r6, [fp + 16] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 5 ;GET
add r5, r5, r6 ;ADD

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 8 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET

movi r4, [fp + 4] ;GET
movi r5, [fp + 0] ;GET
movi r6, [fp + 16] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 6 ;GET
add r5, r5, r6 ;ADD

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 16 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET

movi r4, [fp + 4] ;GET
movi r5, [fp + 0] ;GET
movi r6, [fp + 16] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 7 ;GET
add r5, r5, r6 ;ADD

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 24 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET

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

_setFileSeek:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getCurrentFileCluster:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 16] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _checkFileHandleValid
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getFileInstanceTable
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 4], r3 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 8 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 0] ;GET
addi r6, r0, 9 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 8 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET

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

_setCurrentFileCluster:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_getFileHandleSize:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 16] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _checkFileHandleValid
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getFileInstanceTable
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 4], r3 ;SET

movi r4, [fp + 0] ;GET
addi r5, r0, 0 ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 0] ;GET
addi r6, r0, 1 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 8 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi r5, [fp + 0] ;GET
addi r6, r0, 2 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 16 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi r5, [fp + 0] ;GET
addi r6, r0, 3 ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 24 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET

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

_setFileHandleSize:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_readFile:
subi sp, sp, 60
movi [sp + 56], fp
movi [sp + 52], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 68] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _checkFileHandleValid
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 68] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _getFileSeek
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 68] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _getCurrentFileCluster
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 4], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 68] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _getFileHandleSize
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 8], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getDiskBufferBase
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 12], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _getMountValues
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 16], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 16] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _getFATStart
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 20], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 16] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _getDataStart
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 24], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 16] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _getSectorsPerCluster
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 28], r3 ;SET

movi r3, [fp + 20] ;GET
movi [fp + 32], r3 ;SET

movi r3, [fp + 24] ;GET
movi r4, [fp + 4] ;GET
addi r5, r0, 2 ;GET
sub r4, r4, r5 ;SUB

addi r5, r0, 6 ;GET
sl r4, r4, r5 ;LEFT_SHIFT

add r3, r3, r4 ;ADD

movi [fp + 36], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 40], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 44], r3 ;SET

movi r3, [fp + 0] ;GET
movi r4, [fp + 64] ;GET
add r3, r3, r4 ;ADD

movi r4, [fp + 8] ;GET
addi r5, r0, 1 ;GET
sub r4, r4, r5 ;SUB

sub r1, r4, r3
jc 118_true
jz 118_false
addi r3, r0, 1
jmp 118_end
118_true:
addi r3, r0, 0
jmp 118_end
118_end:
sub r3, r3, r0
jz 118_false
movi r4, [fp + 8] ;GET
movi r5, [fp + 0] ;GET
sub r4, r4, r5 ;SUB

movi [fp + 64], r4 ;SET

118_false:

119_start:
movi r4, [fp + 40] ;GET
movi r5, [fp + 64] ;GET
sub r1, r4, r5
jc 119_true
jz 119_false
addi r4, r0, 1
jmp 119_end
119_true:
addi r4, r0, 0
jmp 119_end
119_end:
sub r4, r4, r0
jz 119_false
movi r3, [fp + 64] ;GET
movi r4, [fp + 40] ;GET
sub r3, r3, r4 ;SUB

addi r4, r0, 512 ;GET
sub r1, r3, r4
jc 120_true
jz 120_false
addi r3, r0, 1
jmp 120_end
120_true:
addi r3, r0, 0
jmp 120_end
120_end:
sub r3, r3, r0
jz 120_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 36] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r3, [fp + 12] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _diskRead
addi sp, sp, 8
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET


;for_init
addi r3, r0, 0 ;GET
movi [fp + 48], r3 ;SET
121_start:

;for_condition
movi r3, [fp + 48] ;GET
movi r4, [fp + 64] ;GET
movi r5, [fp + 40] ;GET
sub r4, r4, r5 ;SUB

sub r1, r3, r4
jc 121_true
jz 121_false
addi r3, r0, 1
jmp 121_end
121_true:
addi r3, r0, 0
jmp 121_end
121_end:
sub r1, r1, r0
jz 121_false

;for_body
movi r4, [fp + 12] ;GET
movi r5, [fp + 48] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 60] ;GET
movi r6, [fp + 40] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

movi r6, [fp + 48] ;GET
add r5, r5, r6 ;ADD

mvbi [r5 + 0], r4 ;SET


;for_iter
movi r4, [fp + 48] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 48], r4 ;SET
jmp 121_start
121_false:

movi r4, [fp + 40] ;GET
addi r5, r0, 512 ;GET
add r4, r4, r5 ;ADD

movi [fp + 40], r4 ;SET

addi r4, r0, 0 ;GET
add r1, r0, r4
addi sp, sp, 52
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

120_false:

movi r5, [fp + 64] ;GET
movi r6, [fp + 40] ;GET
sub r5, r5, r6 ;SUB

addi r6, r0, 511 ;GET
sub r1, r6, r5
jc 122_true
jz 122_false
addi r5, r0, 1
jmp 122_end
122_true:
addi r5, r0, 0
jmp 122_end
122_end:
sub r5, r5, r0
jz 122_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 36] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r3, [fp + 60] ;GET
movi r4, [fp + 40] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _diskRead
addi sp, sp, 8
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

movi r4, [fp + 40] ;GET
addi r5, r0, 512 ;GET
add r4, r4, r5 ;ADD

movi [fp + 40], r4 ;SET

movi r4, [fp + 44] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 44], r4 ;SET

movi r4, [fp + 36] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 36], r4 ;SET

122_false:

movi r4, [fp + 44] ;GET
movi r5, [fp + 28] ;GET
sub r1, r5, r4
jc 123_true
jz 123_false
addi r4, r0, 1
jmp 123_end
123_true:
addi r4, r0, 0
jmp 123_end
123_end:
sub r4, r4, r0
jz 123_false
addi r4, r0, 0 ;GET
movi [fp + 44], r4 ;SET

movi r4, [fp + 4] ;GET
addi r5, r0, 0 ;GET_32
lui r5, 1 ;GET_32
sub r1, r4, r5
jz 124_true
addi r4, r0, 0
jmp 124_end
124_true:
addi r4, r0, 1
jmp 124_end
124_end:
sub r4, r4, r0
jz 124_false
addi r3, r0, 0 ;GET
add r1, r0, r3
addi sp, sp, 52
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

124_false:

movi r4, [fp + 20] ;GET
movi r5, [fp + 4] ;GET
addi r6, r0, 8 ;GET
sr r5, r5, r6 ;RIGHT_SHIFT

add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

movi [fp + 32], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 32] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 60] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _diskRead
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

movi r4, [fp + 60] ;GET
movi r5, [fp + 4] ;GET
addi r6, r0, 1 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

addi r6, r0, 511 ;GET
and r5, r5, r6 ;BITWISE_AND

add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
movi r5, [fp + 60] ;GET
movi r6, [fp + 4] ;GET
addi r7, r0, 1 ;GET
sl r6, r6, r7 ;LEFT_SHIFT

addi r7, r0, 511 ;GET
and r6, r6, r7 ;BITWISE_AND

add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

addi r6, r0, 1 ;GET
add r5, r5, r6 ;ADD

mvbi r5, [r5 + 0] ;GET
addi r6, r0, 8 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 4], r4 ;SET

movi r4, [fp + 24] ;GET
movi r5, [fp + 4] ;GET
addi r6, r0, 2 ;GET
sub r5, r5, r6 ;SUB

addi r6, r0, 6 ;GET
sl r5, r5, r6 ;LEFT_SHIFT

add r4, r4, r5 ;ADD

movi [fp + 36], r4 ;SET

addi r4, r0, 0 ;GET
add r1, r0, r4
addi sp, sp, 52
movi ra, [sp + 0]
addi sp, sp, 4
movi fp, [sp + 0]
addi sp, sp, 4
jr ra

123_false:

jmp 119_start
119_false:

addi sp, sp, 60
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_writeFile:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_open_command:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 12] ;GET
movi r4, [fp + 16] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _openFile
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 0] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _print_hex
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _cr
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_close_command:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 12] ;GET
movi r4, [fp + 16] ;GET
add r2, r0, r4
add r3, r3, r2 ;ADD_POINTER

movi [sp + 0], r3 ;SET
;CALL_PARAM_END
jal _get_int
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 0] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _closeFile
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

addi sp, sp, 12
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_filerd_command:
subi sp, sp, 20
movi [sp + 16], fp
movi [sp + 12], ra
add fp, r0, sp
subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 24] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 20] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 24], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 20] ;GET
movi r5, [fp + 24] ;GET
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
movi [fp + 0], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 24] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 20] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_non_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 24], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 24] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 20] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 24], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 20] ;GET
movi r5, [fp + 24] ;GET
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
movi [fp + 4], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 24] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 20] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_non_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 24], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 24] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 20] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 24], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 20] ;GET
movi r5, [fp + 24] ;GET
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

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 8] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 4] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 0] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _readFile
addi sp, sp, 12
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi sp, sp, 20
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_filewr_command:
subi sp, sp, 8
movi [sp + 4], fp
movi [sp + 0], ra
add fp, r0, sp
addi sp, sp, 8
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_runfile_command:
subi sp, sp, 16
movi [sp + 12], fp
movi [sp + 8], ra
add fp, r0, sp
subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 20] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 16] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 20], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 16] ;GET
movi r5, [fp + 20] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

movi [sp + 0], r4 ;SET
;CALL_PARAM_END
jal _openFile
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 0], r4 ;SET

addi r4, r0, 0 ;GET_32
lui r4, 2 ;GET_32
movi [fp + 4], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 0] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
addi r4, r0, 34464 ;GET_32
lui r4, 1 ;GET_32
movi [sp + 0], r4 ;SET
;CALL_PARAM_END
subi sp, sp, 4
movi r4, [fp + 4] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _readFile
addi sp, sp, 12
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r1, r0, 0

lui r1, 2

jr r1

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_skip_space:
subi sp, sp, 12
movi [sp + 8], fp
movi [sp + 4], ra
add fp, r0, sp
movi r3, [fp + 16] ;GET
movi [fp + 0], r3 ;SET

125_start:
movi r3, [fp + 0] ;GET
addi r4, r0, 256 ;GET
sub r1, r3, r4
jc 125_true
jz 125_false
addi r3, r0, 1
jmp 125_end
125_true:
addi r3, r0, 0
jmp 125_end
125_end:
movi r4, [fp + 12] ;GET
movi r5, [fp + 0] ;GET
add r2, r0, r5
add r4, r4, r2 ;ADD_POINTER

mvbi r4, [r4 + 0] ;GET
addi r5, r0, 32 ;GET
sub r1, r4, r5
jz 126_true
addi r4, r0, 0
jmp 126_end
126_true:
addi r4, r0, 1
jmp 126_end
126_end:
and r3, r3, r4 ;LOGICAL_AND

sub r3, r3, r0
jz 125_false
movi r4, [fp + 0] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 0], r4 ;SET

jmp 125_start
125_false:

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
127_start:

;for_condition
movi r3, [fp + 4] ;GET
addi r4, r0, 1024 ;GET
sub r1, r3, r4
jc 127_true
jz 127_false
addi r3, r0, 1
jmp 127_end
127_true:
addi r3, r0, 0
jmp 127_end
127_end:
sub r1, r1, r0
jz 127_false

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
jmp 127_start
127_false:

addi sp, sp, 16
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_shell:
subi sp, sp, 108
movi [sp + 104], fp
movi [sp + 100], ra
add fp, r0, sp
addi r3, r0, string_45
lui r3, _string_hi_adrs ;GET_32
movi [fp + 0], r3 ;SET

addi r3, r0, string_46
lui r3, _string_hi_adrs ;GET_32
movi [fp + 4], r3 ;SET

addi r3, r0, string_47
lui r3, _string_hi_adrs ;GET_32
movi [fp + 8], r3 ;SET

addi r3, r0, string_48
lui r3, _string_hi_adrs ;GET_32
movi [fp + 12], r3 ;SET

addi r3, r0, string_49
lui r3, _string_hi_adrs ;GET_32
movi [fp + 16], r3 ;SET

addi r3, r0, string_50
lui r3, _string_hi_adrs ;GET_32
movi [fp + 20], r3 ;SET

addi r3, r0, string_51
lui r3, _string_hi_adrs ;GET_32
movi [fp + 24], r3 ;SET

addi r3, r0, string_52
lui r3, _string_hi_adrs ;GET_32
movi [fp + 28], r3 ;SET

addi r3, r0, string_53
lui r3, _string_hi_adrs ;GET_32
movi [fp + 32], r3 ;SET

addi r3, r0, string_54
lui r3, _string_hi_adrs ;GET_32
movi [fp + 36], r3 ;SET

addi r3, r0, string_55
lui r3, _string_hi_adrs ;GET_32
movi [fp + 40], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 44], r3 ;SET

addi r3, r0, string_56
lui r3, _string_hi_adrs ;GET_32
movi [fp + 48], r3 ;SET

addi r3, r0, string_57
lui r3, _string_hi_adrs ;GET_32
movi [fp + 52], r3 ;SET

addi r3, r0, 6784 ;GET_32
lui r3, 6 ;GET_32
movi [fp + 56], r3 ;SET

addi r3, r0, string_58
lui r3, _string_hi_adrs ;GET_32
movi [fp + 60], r3 ;SET

addi r3, r0, 32 ;GET
mvbi [fp + 64], r3 ;SET

addi r3, r0, 8 ;GET
mvbi [fp + 68], r3 ;SET

addi r3, r0, 256 ;GET
movi [fp + 72], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 76], r3 ;SET

addi r3, r0, 1 ;GET
movi [fp + 80], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 56] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _reset_shell
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

128_start:
movi r3, [fp + 80] ;GET
addi r4, r0, 1 ;GET
sub r1, r3, r4
jz 128_true
addi r3, r0, 0
jmp 128_end
128_true:
addi r3, r0, 1
jmp 128_end
128_end:
sub r3, r3, r0
jz 128_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _get_char
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET
mvbi [fp + 84], r3 ;SET

mvbi r3, [fp + 84] ;/GET
addi r4, r0, 31 ;GET
sub r1, r4, r3
jc 129_true
jz 129_false
addi r3, r0, 1
jmp 129_end
129_true:
addi r3, r0, 0
jmp 129_end
129_end:
sub r3, r3, r0
jz 129_false
mvbi r4, [fp + 84] ;/GET
movi r5, [fp + 56] ;GET
movi r6, [fp + 76] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 84] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _print_char
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

movi r4, [fp + 76] ;GET
addi r5, r0, 1 ;GET
add r4, r4, r5 ;ADD

movi [fp + 76], r4 ;SET

129_false:

movi r4, [fp + 76] ;GET
addi r5, r0, 255 ;GET
sub r1, r5, r4
jc 130_true
jz 130_false
addi r4, r0, 1
jmp 130_end
130_true:
addi r4, r0, 0
jmp 130_end
130_end:
sub r4, r4, r0
jz 130_false
addi r4, r0, 0 ;GET
movi [fp + 76], r4 ;SET

130_false:

mvbi r4, [fp + 84] ;/GET
addi r5, r0, 8 ;GET
sub r1, r4, r5
jz 131_true
addi r4, r0, 0
jmp 131_end
131_true:
addi r4, r0, 1
jmp 131_end
131_end:
sub r4, r4, r0
jz 131_false
movi r3, [fp + 76] ;GET
addi r4, r0, 0 ;GET
sub r1, r4, r3
jc 132_true
jz 132_false
addi r3, r0, 1
jmp 132_end
132_true:
addi r3, r0, 0
jmp 132_end
132_end:
sub r3, r3, r0
jz 132_false
movi r4, [fp + 76] ;GET
addi r5, r0, 1 ;GET
sub r4, r4, r5 ;SUB

movi [fp + 76], r4 ;SET

addi r4, r0, 0 ;GET
movi r5, [fp + 56] ;GET
movi r6, [fp + 76] ;GET
add r2, r0, r6
add r5, r5, r2 ;ADD_POINTER

mvbi [r5 + 0], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 68] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _print_char
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 64] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _print_char
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
mvbi r4, [fp + 68] ;GET_MEMORY
mvbi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _print_char
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

132_false:

131_false:

mvbi r4, [fp + 84] ;/GET
addi r5, r0, 13 ;GET
sub r1, r4, r5
jz 133_true
addi r4, r0, 0
jmp 133_end
133_true:
addi r4, r0, 1
jmp 133_end
133_end:
sub r4, r4, r0
jz 133_false
addi r3, r0, 0 ;GET
movi [fp + 88], r3 ;SET

addi r3, r0, 0 ;GET
movi [fp + 92], r3 ;SET

addi r4, r0, 6784 ;GET_32
lui r4, 6 ;GET_32
movi [fp + 56], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 60] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

movi r4, [fp + 76] ;GET
addi r5, r0, 0 ;GET
sub r1, r5, r4
jc 134_true
jz 134_false
addi r4, r0, 1
jmp 134_end
134_true:
addi r4, r0, 0
jmp 134_end
134_end:
sub r4, r4, r0
jz 134_false
subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 0] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 88], r4 ;SET

movi r4, [fp + 88] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 135_true
addi r4, r0, 0
jmp 135_end
135_true:
addi r4, r0, 1
jmp 135_end
135_end:
sub r4, r4, r0
jz 135_false
addi r4, r0, 4 ;GET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _dump_command
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 92], r4 ;SET

135_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 4] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 88], r4 ;SET

movi r4, [fp + 88] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 136_true
addi r4, r0, 0
jmp 136_end
136_true:
addi r4, r0, 1
jmp 136_end
136_end:
sub r4, r4, r0
jz 136_false
addi r4, r0, 5 ;GET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _write_command
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 92], r4 ;SET

136_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 8] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 88], r4 ;SET

movi r4, [fp + 88] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 137_true
addi r4, r0, 0
jmp 137_end
137_true:
addi r4, r0, 1
jmp 137_end
137_end:
sub r4, r4, r0
jz 137_false
addi r4, r0, 3 ;GET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _run_command
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 92], r4 ;SET

137_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 12] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 88], r4 ;SET

movi r4, [fp + 88] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 138_true
addi r4, r0, 0
jmp 138_end
138_true:
addi r4, r0, 1
jmp 138_end
138_end:
sub r4, r4, r0
jz 138_false
addi r4, r0, 3 ;GET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _mount_command
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 92], r4 ;SET

138_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 16] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 88], r4 ;SET

movi r4, [fp + 88] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 139_true
addi r4, r0, 0
jmp 139_end
139_true:
addi r4, r0, 1
jmp 139_end
139_end:
sub r4, r4, r0
jz 139_false
addi r4, r0, 3 ;GET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
jal _dir_command
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 92], r4 ;SET

139_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 20] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 88], r4 ;SET

movi r4, [fp + 88] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 140_true
addi r4, r0, 0
jmp 140_end
140_true:
addi r4, r0, 1
jmp 140_end
140_end:
sub r4, r4, r0
jz 140_false
addi r4, r0, 4 ;GET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _open_command
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 92], r4 ;SET

140_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 24] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 88], r4 ;SET

movi r4, [fp + 88] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 141_true
addi r4, r0, 0
jmp 141_end
141_true:
addi r4, r0, 1
jmp 141_end
141_end:
sub r4, r4, r0
jz 141_false
addi r4, r0, 5 ;GET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _close_command
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 92], r4 ;SET

141_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 28] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 88], r4 ;SET

movi r4, [fp + 88] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 142_true
addi r4, r0, 0
jmp 142_end
142_true:
addi r4, r0, 1
jmp 142_end
142_end:
sub r4, r4, r0
jz 142_false
addi r4, r0, 6 ;GET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _filerd_command
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 92], r4 ;SET

142_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 32] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 88], r4 ;SET

movi r4, [fp + 88] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 143_true
addi r4, r0, 0
jmp 143_end
143_true:
addi r4, r0, 1
jmp 143_end
143_end:
sub r4, r4, r0
jz 143_false
addi r4, r0, 6 ;GET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _filewr_command
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 92], r4 ;SET

143_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 36] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 88], r4 ;SET

movi r4, [fp + 88] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 144_true
addi r4, r0, 0
jmp 144_end
144_true:
addi r4, r0, 1
jmp 144_end
144_end:
sub r4, r4, r0
jz 144_false
addi r4, r0, 6 ;GET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _searchfile_command
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 92], r4 ;SET

144_false:

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 40] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _compare_string
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 88], r4 ;SET

movi r4, [fp + 88] ;GET
addi r5, r0, 1 ;GET
sub r1, r4, r5
jz 145_true
addi r4, r0, 0
jmp 145_end
145_true:
addi r4, r0, 1
jmp 145_end
145_end:
sub r4, r4, r0
jz 145_false
addi r4, r0, 2 ;GET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _skip_space
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 76] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _runfile_command
addi sp, sp, 8
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi r4, r0, 1 ;GET
movi [fp + 92], r4 ;SET

145_false:

movi r4, [fp + 92] ;GET
addi r5, r0, 0 ;GET
sub r1, r4, r5
jz 146_true
addi r4, r0, 0
jmp 146_end
146_true:
addi r4, r0, 1
jmp 146_end
146_end:
sub r4, r4, r0
jz 146_false
subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r3, [fp + 52] ;GET_MEMORY
movi [sp + 0], r3 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

146_false:

134_false:

addi r4, r0, 0 ;GET
movi [fp + 76], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 56] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _reset_shell
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

133_false:

jmp 128_start
128_false:

addi r4, r0, string_59
lui r4, _string_hi_adrs ;GET_32
movi [fp + 96], r4 ;SET

subi sp, sp, 8
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
movi [sp + 4], r4 ;REGISTER_SAVE_PUSH
subi sp, sp, 4
movi r4, [fp + 96] ;GET_MEMORY
movi [sp + 0], r4 ;SET
;CALL_PARAM_END_A
jal _printString
addi sp, sp, 4
movi r4, [sp + 4] ;REGISTER_SAVE_POP
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 8
add r4, r0, r1 ;RETURN_SET

addi sp, sp, 108
movi ra, [sp + 65528]
movi fp, [sp + 65532]
jr ra

_main:
subi sp, sp, 4
add fp, r0, sp
addi sys, r0, _system_call

addi r3, r0, string_61
lui r3, _string_hi_adrs ;GET_32
movi [fp + 0], r3 ;SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _cls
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
jal _reset
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

subi sp, sp, 4
movi [sp + 0], r3 ;REGISTER_SAVE_PUSH
jal _shell
movi r3, [sp + 0] ;REGISTER_SAVE_POP
addi sp, sp, 4
add r3, r0, r1 ;RETURN_SET

halt

.word syscall_execute_sfunc = 0
.word syscall_execute_sarg0 = 0
.word syscall_execute_sarg1 = 0
.word syscall_execute_sarg2 = 0
.word syscall_execute_sarg3 = 0
.word syscall_execute_return_value = 0
.asciiz string_7 = "0123456789       :;<=>?"
.asciiz string_8 = "[2J"
.asciiz string_9 = "[?25h"
.asciiz string_10 = ">"
.asciiz string_11 = "\n"
.asciiz string_12 = " "
.asciiz string_13 = "shell_buf_offset: "
.asciiz string_14 = "\n"
.asciiz string_15 = "0123456789       :;<=>?"
.word system_call_func_number = 0
.word system_call_arg0 = 0
.word system_call_arg1 = 0
.word system_call_arg2 = 0
.word system_call_arg3 = 0
.word system_call_return_value = 0
.asciiz string_27 = "Disk not mounted!\n"
.asciiz string_28 = "Invalid FAT16 filesystem\n"
.asciiz string_29 = "FAT offset: "
.asciiz string_30 = "Root offset: "
.asciiz string_31 = "Data offset: "
.asciiz string_32 = "Sectors per cluster: "
.asciiz string_33 = "Disk test\n"
.asciiz string_34 = "Disk not mounted!\n"
.asciiz string_35 = "Volume name: "
.asciiz string_36 = " file(s)\n"
.asciiz string_37 = "        "
.asciiz string_38 = "   "
.asciiz string_39 = "           "
.asciiz string_40 = "Invalid filehandle\n"
.asciiz string_41 = "File not open!\n"
.asciiz string_45 = "dump"
.asciiz string_46 = "write"
.asciiz string_47 = "run"
.asciiz string_48 = "mount"
.asciiz string_49 = "dir"
.asciiz string_50 = "open"
.asciiz string_51 = "close"
.asciiz string_52 = "filerd"
.asciiz string_53 = "filewr"
.asciiz string_54 = "search"
.asciiz string_55 = "./"
.asciiz string_56 = "Typed string is: "
.asciiz string_57 = "Invalid command\n"
.asciiz string_58 = "\n"
.asciiz string_59 = "end\n"
.asciiz string_61 = "\nZaC-3 OS\n"
halt
