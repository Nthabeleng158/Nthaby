.data
prompt: .asciz "Enter quantity of grains in litres: "
msg1:   .asciz "Number of 20L containers: "
msg2:   .asciz "Remaining litres: "

.text
.globl _start
_start:
    # Print prompt
    la a0, prompt
    li a7, 4
    ecall

    # Read input (litres)
    li a7, 63
    ecall
    mv t0, a0      # litres

    # Compute containers and remainder
    li t1, 20
    div t2, t0, t1  # containers
    rem t3, t0, t1  # remainder

    # Print containers
    la a0, msg1
    li a7, 4
    ecall

    mv a0, t2
    li a7, 1
    ecall

    # Print remainder
    la a0, msg2
    li a7, 4
    ecall

    mv a0, t3
    li a7, 1
    ecall

    # Exit
    li a7, 10
    ecall