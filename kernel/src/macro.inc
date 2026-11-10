macro serial message {
    match =X86 =DEBUG, ARCH BIN_TYPE \{
        push esi
        push eax
        push ecx
        push edx

        mov esi, message
        call _serial_write

        pop edx
        pop ecx
        pop eax
        pop esi
    \}

    match =X86_64 =DEBUG, ARCH BIN_TYPE \{
        push rsi
        push rax
        push rcx
        push rdx

        mov rsi, message
        call _serial_write

        pop rdx
        pop rcx
        pop rax
        pop rsi
    \}
}
