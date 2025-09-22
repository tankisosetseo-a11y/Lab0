# Lobola price program in RARS
# Input: integer price
# Output: message depending on value

.data
prompt:      .string "Enter lobola price: "
msg_low:     .string "not enough for bohali\n"
msg_mid:     .string "small herd\n"
msg_high:    .string "wealthy cattle owner\n"

.text
.globl main
main:
    # Print prompt
    la a0, prompt
    li a7, 4       # syscall: print string
    ecall

    # Read integer
    li a7, 5       # syscall: read int
    ecall
    mv t0, a0      # store input in t0

    # Compare t0 with 10 and 20
    li t1, 10
    blt t0, t1, low        # if t0 < 10 ? low

    li t2, 20
    ble t0, t2, mid        # if t0 <= 20 ? mid

    # if t0 > 20 ? high
high:
    la a0, msg_high
    li a7, 4
    ecall
    j exit

mid:
    la a0, msg_mid
    li a7, 4
    ecall
    j exit

low:
    la a0, msg_low
    li a7, 4
    ecall
    j exit

exit:
    li a7, 10      # syscall: exit
    ecall
