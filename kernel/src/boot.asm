format ELF executable 3 at 0x100000
entry _start32
use32


include "macro.inc"

; multiboot headers must be at the beginning of the binary
; so include these files separately from the others
segment readable ; rodata
    include "boot/multiboot1.inc"
    include "boot/multiboot2.inc"

segment readable executable ; text

; ------------------------------

_start32:
    cli
    cld

    mov esp, stack_top

    cmp eax, 0x36D76289
    jnz _bad_multiboot

    mov [multiboot_info], ebx

    ; jmp avoids carrying a 32-bit return
    ; address into long mode,
    ; if we are using x64 kernel
    jmp _gdt_init

_after_gdt:
match =X86_64, ARCH {
    ; if we are using x64 kernel
    ; then gdt does long jump
    ; so now kernel is x64 bit
    use64

    ; also stack using another
    ; register in 64 bit
    mov rsp, stack_top
}

match =DEBUG, BIN_TYPE { call _serial_init }
    serial msg_debug_gdt

    ; clear general-purpose registers before continuing
    ; so I know they all start at zero
    ;
    ; this is optional, just a known starting state
    ;
    ; save any bootloader values we still need into
    ; variables defined in bss.inc before overwriting
    ; the registers that contain them
    xor eax, eax
    xor ebx, ebx
    xor ecx, ecx
    xor edx, edx
    xor esi, esi
    xor edi, edi
    xor ebp, ebp

match =X86_64, ARCH {
    xor r8d, r8d        ; i want to use these
    xor r9d, r9d        ; bad boys right here
    xor r10d, r10d      ; for x64 kernel work
    xor r11d, r11d
    xor r12d, r12d
    xor r13d, r13d
    xor r14d, r14d
    xor r15d, r15d
}

    serial msg_debug_regclean

    call _tss_init
    serial msg_debug_tss

    call _main

    serial msg_debug_halt

    .hltloop:
        hlt
        jmp .hltloop

include "include.inc"

