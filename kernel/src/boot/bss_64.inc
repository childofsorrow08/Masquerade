align 16
stack_bottom:
    rb 8192 * 2
stack_top:

align 4
multiboot_info:
    rb 4
