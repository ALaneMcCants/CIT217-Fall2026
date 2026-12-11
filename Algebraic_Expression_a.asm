# Alex LaneMcCants
# part a
# Calculate: x^3 + 2x^2 + 3x + 4
# Input: an integer value for x.

.data

input:   .asciiz "Enter an integer for x: "
displayOutput: .asciiz "The result of x^3 + 2x^2 + 3x + 4 is: "
.text
.globl main

main:
# input prompt
li $v0,4
la $a0,input
syscall

# read input
li $v0, 5
syscall
move $s0, $v0

# calculate result
	#x^3
mul $t1,$s0,$s0
mul $t1,$t1,$s0
	#2x^2
mul $t2,$s0,$s0
mul $t2,$t2,2
	#3x
mul $t3,$s0,3
	#x^3 + 2x^2 + 3x + 4
add $t4,$t1,$t2
add $t4,$t4,$t3
add $t4,$t4,4
# display output
	# prints prompt 
li $v0,4
la $a0,displayOutput
syscall
	# prints output 
li $v0, 1
move $a0, $t4
syscall

# exit
li $v0, 10
syscall