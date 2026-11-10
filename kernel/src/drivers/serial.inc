match =DEBUG, BIN_TYPE {
    SERIAL_COM1 = 0x3F8
    SERIAL_POLL_LIMIT = 65536

    _serial_init:
        mov dx, SERIAL_COM1 + 1
        xor al, al
        out dx, al

        mov dx, SERIAL_COM1 + 3
        mov al, 0x80
        out dx, al

        mov dx, SERIAL_COM1
        mov al, 1
        out dx, al
        mov dx, SERIAL_COM1 + 1
        xor al, al
        out dx, al

        mov dx, SERIAL_COM1 + 3
        mov al, 0x03
        out dx, al

        mov dx, SERIAL_COM1 + 2
        mov al, 0xC7
        out dx, al

        mov dx, SERIAL_COM1 + 4
        mov al, 0x0B
        out dx, al
        ret

    _serial_putc:
        mov ah, al
        mov dx, SERIAL_COM1 + 5
        mov ecx, SERIAL_POLL_LIMIT

        .wait:
            in al, dx
            test al, 0x20
            jnz .send
            pause
            dec ecx
            jnz .wait
            ret

        .send:
            mov dx, SERIAL_COM1
            mov al, ah
            out dx, al
            ret

    _serial_write:
        .next:
            lodsb
            test al, al
            jz .done
            cmp al, 10
            jne .write
            mov al, 13
            call _serial_putc
            mov al, 10

        .write:
            call _serial_putc
            jmp .next

        .done:
            ret
}
