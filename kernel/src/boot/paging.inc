; The code below also includes page clearing
; here's an example:
;
; mov edi, page_directory
; xor eax, eax
; mov ecx, 1024
; rep stosd
;
; This is most likely just paranoid nonsense
; that shouldn't be here, but it's here anyway
; And I'm in no hurry to clean it up

match =X86, ARCH {

paging_init:
    mov edi, page_directory
    xor eax, eax
    mov ecx, 1024
    rep stosd

    mov edi, page_table
    xor eax, eax
    mov ecx, 1024
    rep stosd

    mov eax, page_table
    or eax, 0x03
    mov [page_directory], eax

    mov edi, page_table
    mov eax, 0x03
    mov ecx, 1024

    .map:
        mov [edi], eax

        add eax, 0x1000
        add edi, 4

        loop .map

        mov eax, page_directory
        mov cr3, eax

        mov eax, cr0
        or eax, (1 shl 31) or (1 shl 16)
        mov cr0, eax

        ret
}

match =X86_64, ARCH {

paging_init:
    mov edi, pml4_table
    xor eax, eax
    mov ecx, 4096 / 4
    rep stosd

    mov edi, pdpt_table
    xor eax, eax
    mov ecx, 4096 / 4
    rep stosd

    mov edi, pd_table
    xor eax, eax
    mov ecx, 4096 / 4
    rep stosd

    mov eax, pdpt_table
    or eax, 0x03
    mov [pml4_table], eax

    mov eax, pd_table
    or eax, 0x03
    mov [pdpt_table], eax

    ; 1 gb with 2 mb pages
    mov edi, pd_table
    mov eax, 0x83
    mov ecx, 512

    .map:
        mov [edi], eax
        add eax, 0x200000
        add edi, 8
        loop .map

    ret
}
