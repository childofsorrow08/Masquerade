macro serial message {
    match =X86 =DEBUG, ARCH BIN_TYPE \{
        push esi
        mov esi, message
        call _serial_write
        pop esi
    \}

    match =X86_64 =DEBUG, ARCH BIN_TYPE \{
        push rsi
        mov rsi, message
        call _serial_write
        pop rsi
    \}
}
