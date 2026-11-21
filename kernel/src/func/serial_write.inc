_serial_init:
    mov dx, 0x3F9
    xor al, al
    out dx, al

    mov dx, 0x3FB
    mov al, 0x80
    out dx, al

    mov dx, 0x3F8
    mov al, 0x03
    out dx, al

    mov dx, 0x3F9
    xor al, al
    out dx, al

    mov dx, 0x3FB
    mov al, 0x03
    out dx, al

    mov dx, 0x3FA
    mov al, 0xC7
    out dx, al

    mov dx, 0x3FC
    mov al, 0x0B
    out dx, al

    ret

_serial_write:
    push eax
    push edx

    .next:
        lodsb
        test al, al
        jz .done

        push eax
        mov dx, 0x3FD

    .wait:
        in al, dx
        test al, 0x20
        jz .wait

        mov dx, 0x3F8
        pop eax
        out dx, al

        jmp .next

    .done:
        pop edx
        pop eax
        ret
