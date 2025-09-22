.data
prompt: .asciz "Enter a positive integer: "
error:  .asciz "Error: Please enter a non-negative integer.\n"
result: .asciz "The factorial is: "

.text
.globl _start
_start:
    # Print prompt
    la a0, prompt
    li a7, 4
    ecall

    # Read integer input
    li a7, 63
    ecall
    mv t0, a0       # input n

    # If n < 0 ? print error
    blt t0, x0, print_error

    # factorial = 1, counter = 1
    li t1, 1
    li t2, 1

loop:
    bgt t2, t0, done
    mul t1, t1, t2
    addi t2, t2, 1
    j loop

done:
    # Print result label
    la a0, result
    li a7, 4
    ecall

    # Print factorial
    mv a0, t1
    li a7, 1
    ecall
    j exit

print_error:
    la a0, error
    li a7, 4
    ecall

exit:
    li a7, 10
    ecall