# RARS-compatible RISC-V assembly
# Grain -> Makopokopo with float division

.text
.globl main
main:
    # Ask question
    la a0, prompt
    li a7, 4
    ecall

    # Read litres (int)
    li a7, 5
    ecall
    mv t0, a0          # litres

    # Print "X litres -> "
    mv a0, t0
    li a7, 1
    ecall

    la a0, msg
    li a7, 4
    ecall

    # Convert to float and divide
    fcvt.s.w fa0, t0        # float(litres)
    li t1, 20
    fcvt.s.w fa1, t1        # float(20)
    fdiv.s fa0, fa0, fa1    # fa0 = litres / 20.0

    # Print result as float
    li a7, 2
    ecall

    # Print " makopokopo"
    la a0, msg2
    li a7, 4
    ecall

    # Newline
    la a0, nl
    li a7, 4
    ecall

    # Exit
    li a7, 10
    ecall

.data
prompt: .asciiz "How many litres are to be matched? "
msg:    .asciiz " litres -> "
msg2:   .asciiz " makopokopo"
nl:     .asciiz "\\n"

g litres)
    mv   a0, t3
    li   a7, 1
    ecall

    # newline
    la   a0, nl
    li   a7, 4
    ecall

    # exit
    li   a7, 10
    ecall
