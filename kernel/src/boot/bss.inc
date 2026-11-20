BASIC_STACK = 8192

match =X86, ARCH {
    align 16
    stack_bottom:
        rb BASIC_STACK
    stack_top:

    align 4
    multiboot_info:
        rb 4
}

match =X86_64, ARCH {
    align 16
    stack_bottom:
        rb BASIC_STACK * 2
    stack_top:

    align 4
    multiboot_info:
        rb 8
}
