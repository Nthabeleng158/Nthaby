.data
prompt: .asciz "Enter height of hat: "
star:   .asciz "*"
newline:.asciz "\n"

.text
.globl _start
_start:
    # Prompt
    la a0, prompt
    li a7, 4
    ecall

    # Read height
    li a7, 63
    ecall
    mv t0, a0     # height n

    li t1, 1      # row = 1

outer_loop:
    bgt t1, t0, done

    mv t2, t1     # print row stars
inner_loop:
    beqz t2, end_row
    la a0, star
    li a7, 4
    ecall
    addi t2, t2, -1
    j inner_loop

end_row:
    la a0, newline
    li a7, 4
    ecall

    addi t1, t1, 1
    j outer_loop

done:
    li a7, 10
    ecall