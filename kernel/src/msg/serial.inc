match =DEBUG, BIN_TYPE {
    msg_debug_gdt:
        db "boot: gdt ready", 10, 0

    msg_debug_regclean:
        db "boot: registers cleaned", 10, 0

    msg_debug_tss:
        db "boot: tss ready", 10, 0

    msg_debug_main:
        db "main: entered", 10, 0

    msg_debug_halt:
        db "main: returned, halting", 10, 0
}
