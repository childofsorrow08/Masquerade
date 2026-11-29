format ELF
use32

section '.text' executable
    public _start32

    extrn stack_top
    extrn _main

_start32:
    cli

    mov esp, stack_top

    jmp _main

    .cycle:
        hlt
        jmp .cycle