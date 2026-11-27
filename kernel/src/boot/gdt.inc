match =1, DATA {
    NULL_SEL = 0x00
    CODE32_SEL = 0x08
    DATA_SEL = 0x10
    CODE64_SEL = 0x18

    align 8
    gdt_start:
        dq 0x0000000000000000 ; Null descriptor
        dq 0x00CF9A000000FFFF ; 32-bit code segment
        dq 0x00CF92000000FFFF ; Data segment
        dq 0x00AF9A000000FFFF ; 64-bit code segment
    gdt_end:

    gdt_pointer:
        dw gdt_end - gdt_start - 1
        match =X86, ARCH \{ dd gdt_start \}
        match =X86_64, ARCH \{ dq gdt_start \}
}

match =1, TEXT {
    gdt_init:
        lgdt [gdt_pointer]

        mov ax, DATA_SEL
        mov ds, ax
        mov es, ax
        mov fs, ax
        mov gs, ax
        mov ss, ax

        jmp CODE32_SEL:.after_gdt

        .after_gdt:
            ret
}
