VGA_MEMORY = 0xB8000
VGA_WIDTH  = 80
VGA_HEIGHT = 25
VGA_COLOR  = 0x0C

vga_clear:
    push eax
    push ecx
    push edi

    mov edi, VGA_MEMORY
    mov eax, 0x07200720
    mov ecx, VGA_WIDTH * VGA_HEIGHT / 2
    rep stosd

    pop edi
    pop ecx
    pop eax
    ret

vga_print:
    push eax
    push ebx
    push edi

    mov edi, VGA_MEMORY
    mov ebx, edi
    mov ah, VGA_COLOR

    .loop:
        lodsb
        test al, al
        jz .done

        cmp al, 10
        je .newline

        mov [edi], ax
        add edi, 2
        jmp .loop

    .newline:
        add ebx, VGA_WIDTH * 2
        mov edi, ebx
        jmp .loop

    .done:
        pop edi
        pop ebx
        pop eax
        ret
