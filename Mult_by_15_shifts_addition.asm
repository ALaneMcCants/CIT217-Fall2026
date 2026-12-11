# Alex LaneMcCants
# Multiply by 15 using bit shifts and addition, then verify using mult and mflo
# Calculate:
	# integer value multiplied by 15 using bit shifts and addition
	# integer value multiplied by 15 using mult and mflo
# Input: integer value

.data

input:   .asciiz "Enter an integer: "
outputBit: .asciiz "Bit shift/addition multiplication by 15:  "
outputMult: .asciiz "\nMult/mflo multiplication by 15:  "
.text
.globl main	

main:
# input integer prompt
li $v0,4
la $a0,input
syscall


# read input
li $v0, 5
syscall
move $s0, $v0

# calculate bit shift/add multiplication by 15
	# 8(input)
sll $t1, $s0, 3
	# 4(input)
sll $t2, $s0, 2
	# 2(input)
sll $t3, $s0, 1
	# 8(input) + 4(input) + 2(input) + (input)
add $t0, $t1, $t2
add $t0, $t0, $t3
add $t0, $t0, $s0
# calculate mult mflo multiplication by 15
li $t4, 15
mult $s0, $t4
mflo $t5

# display output
	# prints prompt bit
li $v0,4
la $a0,outputBit
syscall
	# prints output bit
li $v0, 1
move $a0, $t0
syscall
	# prints prompt mult
li $v0,4
la $a0,outputMult
syscall
	# prints output mult
li $v0, 1
move $a0, $t5
syscall

# exit
li $v0, 10
syscall