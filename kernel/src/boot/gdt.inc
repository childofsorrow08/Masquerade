match =X86, ARCH {
    match =1, TEXT \{
        _gdt_init:
            lgdt [gdtr]

            mov ax, 0x10
            mov ds, ax
            mov es, ax
            mov fs, ax
            mov gs, ax
            mov ss, ax

            jmp 0x08:.reload_cs

        .reload_cs:
            jmp _after_gdt
    \}

    match =1, DATA \{
        align 8
        gdt_start:
            dq 0x0000000000000000
            dq 0x00CF9A000000FFFF
            dq 0x00CF92000000FFFF
            dq 0x00CFFA000000FFFF
            dq 0x00CFF2000000FFFF

        _x86_gdt_tss:
            dq 0x0000890000000067
        gdt_end:

        gdtr:
            dw gdt_end - gdt_start - 1
            dd gdt_start
    \}
}
