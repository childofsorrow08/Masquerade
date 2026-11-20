format ELF executable 3 at 0x100000
entry _start32
use32

; multiboot headers must be at the beginning of the binary
; so include these files separately from the others
segment readable ; rodata
    include "boot/multiboot1.inc"
    include "boot/multiboot2.inc"

segment readable executable ; text

_start32:
    cli
    cld

    mov esp, stack_top

    cmp eax, 0x36D76289
    jnz _bad_multiboot

    .cycle:
        hlt
        jmp .cycle

include "include.inc"
