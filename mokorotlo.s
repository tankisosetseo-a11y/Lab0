# RARS-compatible RISC-V assembly
# Mokorotlo Pyramid

.data
prompt: .asciiz "What size in height should your mokorotlo hat be? "
nl:     .asciiz "\\n"


.text
.globl main

main:
    # Print question
    la a0, prompt
    li a7, 4
    ecall

    # Read height
    li a7, 5
    ecall
    mv s0, a0        # n = height

    li s1, 1         # row = 1
outer:
    bgt s1, s0, done

    # print spaces = (n - row)
    sub t0, s0, s1
space_loop:
    beqz t0, stars
    li a0, 32        # ' '
    li a7, 11
    ecall
    addi t0, t0, -1
    j space_loop

stars:
    # print stars = (2*row - 1)
    slli t1, s1, 1   # 2*row
    addi t1, t1, -1
star_loop:
    beqz t1, newline
    li a0, 42        # '*'
    li a7, 11
    ecall
    addi t1, t1, -1
    j star_loop

newline:
    la a0, nl
    li a7, 4
    ecall

    addi s1, s1, 1
    j outer

done:
    li a7, 10
    ecall
