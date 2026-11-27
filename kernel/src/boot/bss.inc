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

align 8
framebuffer_data:
    .address    dq 0
    .width      dd 0
    .height     dd 0
    .pitch      dd 0
    .bpp        dd 0

    .red_pos    dd 0
    .green_pos  dd 0
    .blue_pos   dd 0

align 4096
page_directory:
    rb 4096

align 4096
page_table:
    rb 4096

align 4096
pml4_table:
    rb 4096

align 4096
pdpt_table:
    rb 4096

align 4096
pd_table:
    rb 4096
