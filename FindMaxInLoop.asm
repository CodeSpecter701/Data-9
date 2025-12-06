.data
prompt1: .string "Enter a Number: "
newline: .string "\n"
maxi: .string "Max = "
.text
.globl _start
_start:
li t1, 5
li t2, 0
li t3, 0
li t4, 1
loop:
beq t3, t1, end
la a0, prompt1
li a7, 4
ecall
li a7, 5
ecall
mv t5, a0
add t2, t2, t5
bge t5, t4, max
j skip_update
max:
mv t4, t5
skip_update:
addi t3, t3, 1
j loop
end:
la a0, maxi
li a7, 4
ecall
mv a0, t4
li a7, 1
ecall
la a0, newline
li a7, 4
ecall
li a7, 10
ecall
