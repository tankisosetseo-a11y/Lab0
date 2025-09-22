# Sesotho Days of the Week in RARS
# Input: integer 1–7
# Output: corresponding Sesotho day or error message

.data
prompt:      .string "Enter a day number (1-7): "
newline:     .string "\n"
d1:          .string "Mantaha\n"
d2:          .string "Labobeli\n"
d3:          .string "Laboraro\n"
d4:          .string "Labone\n"
d5:          .string "Labohlano\n"
d6:          .string "Moqebelo\n"
d7:          .string "Sontaha\n"
err:         .string "error, no such day exists\n"

.text
.globl main
main:
    # Print prompt
    la a0, prompt
    li a7, 4          # print string
    ecall

    # Read integer from user
    li a7, 5          # read int
    ecall
    mv t0, a0         # store input in t0

    # Validate input (1 <= t0 <= 7):
    li t1,1
    li t2, 7
    blt t0, t1, print_error  #if t0 < 1 --> error
    bgt t0, t2, print_error  #if t0 > 7 --> error

    # Check cases
    li t1, 1
    beq t0, t1, day1
    li t1, 2
    beq t0, t1, day2
    li t1, 3
    beq t0, t1, day3
    li t1, 4
    beq t0, t1, day4
    li t1, 5
    beq t0, t1, day5
    li t1, 6
    beq t0, t1, day6
    li t1, 7
    beq t0, t1, day7

# === ERROR HANDLER ===
print_error:
    la a0, err
    li a7, 4
    ecall
    j exit

# === DAYS ===
day1:
    la a0, d1
    li a7, 4
    ecall
    j exit

day2:
    la a0, d2
    li a7, 4
    ecall
    j exit

day3:
    la a0, d3
    li a7, 4
    ecall
    j exit

day4:
    la a0, d4
    li a7, 4
    ecall
    j exit

day5:
    la a0, d5
    li a7, 4
    ecall
    j exit

day6:
    la a0, d6
    li a7, 4
    ecall
    j exit

day7:
    la a0, d7
    li a7, 4
    ecall
    j exit

# === EXIT ===
exit:
    li a7, 10     # exit syscall
    ecall
