check_multiboot:
    cmp eax, 0x36D76289
    jnz .bad_multiboot
    ret

    .bad_multiboot:
    ; don't know under what circumstances this might happen,
    ; but if there's just some junk in place of the magic number,
    ; we simply do nothing
    cmp eax, 0x2BADB002
    jnz .hltloop

    ; bootloader leaves junk on the screen
    ; and I hate it
    call vga_clear

    mov esi, msg_err_mb1
    call vga_print

    .hltloop:
        hlt
        jmp .hltloop
