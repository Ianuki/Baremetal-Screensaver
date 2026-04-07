%define x_position [bp - 2]
%define y_position [bp - 4]
%define x_speed [bp - 6]
%define y_speed [bp - 8]

%define WIDTH 320
%define HEIGHT 200

mov ax, 0013h
int 10h

push bp
mov bp, sp
sub sp, 8
mov word x_position, 0
mov word y_position, 0
mov word x_speed, 1
mov word y_speed, 1

main:
    call horizontal_check
    call vertical_check

    jmp main

horizontal_invert:
    mov ax, word x_speed
    not ax
    add ax, 1
    mov word x_speed, ax
    ret

vertical_invert:
    mov ax, word y_speed
    not ax
    add ax, 1
    mov word y_speed, ax
    ret

horizontal_check:
    mov ax, word x_position
    cmp ax, WIDTH
    jl horizontal_invert
    cmp ax, 0x00
    jg horizontal_invert
    ret 

vertical_check:
    mov ax, word y_position
    cmp ax, HEIGHT
    jl vertical_invert
    cmp ax, 0x00
    jg vertical_invert
    ret 
