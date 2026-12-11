# ProceduresPractice.asm
# Alex LaneMcCants
.data
resultLabel: .asciiz "Result: "
newline:     .asciiz "\n"
.text
.globl main
main:
    li   $a0, 9            # argument: pass the value to triple in $a0
    jal  TripleValue       # call TripleValue; jal saves the return address in $ra
    move $t0, $v0          # copy the returned value out of $v0 before setting up a syscall,
                           # b/c li $v0 below would overwrite it

    la   $a0, resultLabel  # print label
    li   $v0, 4
    syscall

    move $a0, $t0          # $a0 = the saved result, to print
    li   $v0, 1
    syscall

    la   $a0, newline      # print newline
    li   $v0, 4
    syscall

    li   $v0, 10           # exit
    syscall

TripleValue:
    add  $v0, $a0, $a0     # $v0 = 2 × argument ($a0)
    add  $v0, $v0, $a0     # $v0 = 3 × argument; returned value is in $v0
    jr   $ra               # return to the caller (instruction after jal)