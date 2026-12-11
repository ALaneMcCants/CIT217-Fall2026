# Number Analyzer
# Evaluate user input (integer) for negative, zero, or positive, even or odd
# Display result
# Terminate when 9999 is entered
# 
# Declare vals (need string to ask for input, string for new line, strings to display evaluation result, string for goodbye message)
# 
# while(input!=9999){
#
# get input
#
# if(input==0){
# print ("The integer is 0") }
# else if(input<0){
# print("The integer is negative")}
# else{print("The integer is positive)}}
# 
# if(input is even){
# print("The integer is even")}
# else{print("The integer is odd")}}
# }
#
# print goodbye message when loop exits
#
.data
inputPrompt: .asciiz "Enter an integer (or 9999 to end): "

newline: .asciiz "\n"

intIsZero: .asciiz "The integer is zero"
intIsNegative: .asciiz "The integer is negative"
intIsPositive: .asciiz "The integer is positive"

intIsEven: .asciiz "The integer is even"
intIsOdd: .asciiz "The integer is odd"

goodbye: .asciiz "Thank you for using the program"
.text

start_loop:
# print new line
li $v0, 4  
la $a0, newline
syscall

# input integer prompt
li $v0,4
la $a0,inputPrompt
syscall

# read input 
li $v0, 5
syscall
move $s0, $v0

# check for sentinel value
beq $s0, 9999, end_loop

# print new line
li $v0, 4  
la $a0, newline
syscall

# evaluate sign
bltz $s0, is_negative    # if input < 0, jump to negative
beq  $s0, $zero, is_zero # if input == 0, jump to zero

# otherwise, must be positive
li $v0, 4
la $a0, intIsPositive
syscall

b sign_done # skip sign blocks  

is_negative:
li $v0, 4
la $a0, intIsNegative
syscall

b sign_done # skip sign blocks  

is_zero:
li $v0, 4
la $a0, intIsZero 
syscall # fall through to sign_done

sign_done:
# print two new lines after sign result
li $v0, 4  
la $a0, newline
syscall

li $v0, 4  
la $a0, newline
syscall #fall through to parity evaluation

# evaluate parity (even or odd)
andi $t1, $s0, 1 # extract LSB
beqz $t1, print_even # if LSB is 0, input is even, so branch to print even

# otherwise, it's odd
li $v0, 4
la $a0, intIsOdd
syscall
b parity_done # skip even block

print_even:
li $v0, 4
la $a0, intIsEven
syscall # fall through to parity done

parity_done:
# print new line after parity result
li $v0, 4  
la $a0, newline
syscall

b start_loop # loop again

end_loop:
# print new line before goodbye
li $v0, 4  
la $a0, newline
syscall

# print goodbye message
li $v0,4
la $a0,goodbye
syscall

# exit
li $v0, 10
syscall
