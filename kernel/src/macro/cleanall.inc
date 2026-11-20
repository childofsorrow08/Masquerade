macro cleanall {
    ; clear general-purpose registers before continuing
    ; so I know they all start at zero
    ;
    ; this is optional, just a known starting state
    ;
    ; save any bootloader values we still need into
    ; variables defined in bss.inc before overwriting
    ; the registers that contain them
    xor eax, eax
    xor ebx, ebx
    xor ecx, ecx
    xor edx, edx
    xor esi, esi
    xor edi, edi
    xor ebp, ebp

    match =X86_64, ARCH \{
        xor r8d, r8d        ; i want to use these
        xor r9d, r9d        ; bad boys right here
        xor r10d, r10d      ; for x64 kernel work
        xor r11d, r11d
        xor r12d, r12d
        xor r13d, r13d
        xor r14d, r14d
        xor r15d, r15d
    \}

    serial msg_debug_regclean
}
