format ELF executable 3 at 0x100000
entry _start32
use32

include "macro/macro.inc"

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

    call gdt_init
    call paging_init

match =X86_64, ARCH {
    ; jmp helps avoid 32 bit return adress in stack
    ; in case we using x64 arch
    jmp lmode_init

    use64

_start64:
    mov rsp, stack_top
}

    call _serial_init
    serial msg_debug_gdt

    .cycle:
        hlt
        jmp .cycle

include "include.inc"
