format ELF
use32

section '.bss' writeable

stack_bottom:
    rb 16384
stack_top:

section '.text' executable
    public _start32
    extrn _main

_start32:
    cli

    mov esp, stack_top

    jmp _main

    .cycle:
        hlt
        jmp .cycle