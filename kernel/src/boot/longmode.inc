match =X86_64, ARCH {
    lmode_init:
        mov eax, cr4
        or eax, (1 shl 5)
        mov cr4, eax

        mov ecx, 0xC0000080
        rdmsr
        or eax, (1 shl 8)
        wrmsr

        mov eax, pml4_table
        mov cr3, eax

        mov eax, cr0
        or eax, (1 shl 31)
        mov cr0, eax

        ; CODE64_SEL can be found in boot/gdt.inc
        jmp CODE64_SEL:.lmode

        use64

        .lmode:
            ; DATA_SEL can be found in boot/gdt.inc
            mov ax, DATA_SEL
            mov ds, ax
            mov es, ax
            mov ss, ax

            xor eax, eax
            mov fs, ax
            mov gs, ax

            jmp _start64
}
