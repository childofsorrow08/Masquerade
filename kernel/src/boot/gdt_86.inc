match =1, TEXT {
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
            ret
}

match =1, DATA {
    align 8
    gdt_start:
        dq 0x0000000000000000   ; Null Descriptor      | 0x00
        dq 0x00CF9A000000FFFF   ; Kernel Code Segment  | 0x08
        dq 0x00CF92000000FFFF   ; Kernel Data Segment  | 0x10
        dq 0x00CFFA000000FFFF   ; User Code Segment    | 0x18
        dq 0x00CFF2000000FFFF   ; User Data Segment    | 0x20

    _x86_gdt_tss:
        dq 0x0000890000000067   ; TSS                  | 0x28
    gdt_end:

    gdtr:
        dw gdt_end - gdt_start - 1
        dd gdt_start
}
