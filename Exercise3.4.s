.data
prompt:   .asciz "Enter height of hat: "
space:    .asciz " "
star:     .asciz "*"
newline:  .asciz "\n"

.text
.globl _start
_start:
    # Prompt for input
    la a0, prompt
    li a7, 4
    ecall

    # Read integer input (height)
    li a7, 63
    ecall
    mv s0, a0        # s0 = height

    li s1, 1         # s1 = row = 1

outer_loop:
    bgt s1, s0, done # if row > height ? exit

    # -------- Print spaces --------
    sub t0, s0, s1   # t0 = spaces = height - row
space_loop:
    blez t0, stars_part
    la a0, space     # load " "
    li a7, 4
    ecall
    addi t0, t0, -1
    j space_loop

stars_part:
    # -------- Print stars --------
    slli t1, s1, 1   # t1 = row * 2
    addi t1, t1, -1  # t1 = 2*row - 1
star_loop:
    blez t1, end_row
    la a0, star      # load "*"
    li a7, 4
    ecall
    addi t1, t1, -1
    j star_loop

end_row:
    # print newline
    la a0, newline
    li a7, 4
    ecall

    addi s1, s1, 1   # row++
    j outer_loop

done:
    li a7, 10        # exit
    ecall