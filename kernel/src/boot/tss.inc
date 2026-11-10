match =1, BSS {
    align 16
    tss_entry:
        rb 104
}

match =1, TEXT {
    match =X86, ARCH \{
        _tss_init:
            mov edi, tss_entry
            xor eax, eax
            mov ecx, 26
            rep stosd

            ; SS0 = kernel data selector
            mov word [tss_entry + 8], 0x10

            ; ESP0 = kernel stack
            mov eax, stack_top
            mov dword [tss_entry + 4], eax

            ; I/O permission bitmap
            ; offset >= sizeof(TSS) means there is no bitmap
            mov word [tss_entry + 102], 104

            mov eax, tss_entry

            ; base 0..15
            mov word [gdt_tss + 2], ax

            ; base 16..23
            shr eax, 16
            mov byte [gdt_tss + 4], al

            ; base 24..31
            mov byte [gdt_tss + 7], ah

            mov ax, 0x28
            ltr ax

            ret
    \}
}

