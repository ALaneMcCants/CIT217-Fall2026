# Alex LaneMcCants
# part b
# Calculate: (4x / 3) * y
# Input: integer values for x and y.

.data

inputX:   .asciiz "Enter an integer for x: "
inputY:   .asciiz "Enter an integer for y: "
displayOutput: .asciiz "The result of (4x / 3) * y = "
.text
.globl main	

main:
# input x prompt
li $v0,4
la $a0,inputX
syscall


# read input x
li $v0, 5
syscall
move $s0, $v0
# input y prompt
li $v0,4
la $a0,inputY
syscall
# read input y
li $v0, 5
syscall
move $s1, $v0
# calculate result
	#multiply before dividing so integer division only drops the remainder once
	#4x
mul $t1,$s0,4
	#4x*y
mul $t1,$t1,$s1
	#divide by 3
div $t1,$t1,3
# display output
	# prints prompt 
li $v0,4
la $a0,displayOutput
syscall
	# prints output 
li $v0, 1
move $a0, $t1
syscall

# exit
li $v0, 10
syscall