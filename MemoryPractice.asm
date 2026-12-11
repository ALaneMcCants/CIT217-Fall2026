# MemoryPractice.asm
# Alex LaneMcCants
.data
.align 2
score:       .word 10
bonus:       .word 7
resultLabel: .asciiz "Updated score: "
newline:     .asciiz "\n"
.text
.globl main
main:
    la $t0, score       # $t0 holds the address of score (0x10010000)
    lw $t1, 0($t0)      # load the value of score (offset 0) from memory into $t1
    lw $t3, 4($t0)      # load bonus: it's the next word after score, and each word is 4 bytes, so offset 4
    add $t1, $t1, $t3   # $t1 = score + bonus (changes only the register, not memory)
    sw $t1, 0($t0)      # store $t1 back into score in memory; this is what changes memory
    lw $t2, 0($t0)      # reload score from memory to confirm the store worked
    la $a0, resultLabel
    li $v0, 4
    syscall
    move $a0, $t2       # $a0 = the reloaded score, to print
    li $v0, 1
    syscall
    la $a0, newline
    li $v0, 4
    syscall
    li $v0, 10
    syscall


