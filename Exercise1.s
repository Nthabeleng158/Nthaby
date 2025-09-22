.data
msg: .asciz "Hello World\n"

.text
.globl _start
_start:
    la a0, msg      # Load address of string
    li a7, 4        # System call: print string
    ecall

    li a7, 10       # Exit
    ecall