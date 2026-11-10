format ELF executable 3 at 0x100000
entry _start32
use32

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

match =DEBUG, BIN_TYPE {
    call _serial_init
    mov esi, msg_debug_gdt
    call _serial_write
}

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

match =DEBUG, BIN_TYPE {
    call _serial_init
    mov esi, msg_debug_regclean
    call _serial_write
}

    call _tss_init

match =DEBUG, BIN_TYPE {
    call _serial_init
    mov esi, msg_debug_tss
    call _serial_write
}
    call _main

match =DEBUG, BIN_TYPE {
    mov esi, msg_debug_halt
    call _serial_write
}

    .hltloop:
        hlt
        jmp .hltloop

_main:

match =DEBUG, BIN_TYPE {
    mov esi, msg_debug_main
    call _serial_write
}

    ; todo:
    ; framebuffer
    ; filesystem
    ; root mount
    ; various drivers

    ; todo:
    ; init system call

    ret

; _bad_multiboot label should always
; be compiled under x32 code
match =X86_64, ARCH { use32 }

_bad_multiboot:
    ; don't know under what circumstances this might happen,
    ; but if there's just some junk in place of the magic number,
    ; we simply do nothing
    cmp eax, 0x2BADB002
    jnz .hltloop

    ; bootloader leaves junk on the screen
    ; and I hate it
    mov edi, 0xB8000
    mov eax, 0x07200720
    mov ecx, 80 * 25 / 2
    rep stosd

    mov esi, msg_err_mb1
    mov edi, 0xB8000
    mov ebx, edi
    mov ah, 0x0C

    .print_loop:
        lodsb
        test al, al
        jz .hltloop

        cmp al, 10
        je .newline

        mov [edi], ax
        add edi, 2
        jmp .print_loop

    .newline:
        add ebx, 160
        mov edi, ebx
        jmp .print_loop

    .hltloop:
        hlt
        jmp .hltloop

; -----------------------------
; segment readable executable | text
define TEXT 1

    include "boot/gdt.inc"

match =X86_64, ARCH { use64 }

    include "boot/tss.inc"

    include "func/rand.inc"

match =DEBUG, BIN_TYPE { include "drivers/serial.inc" }

    include "resources/fonts.inc"

restore TEXT
segment readable ; rodata
define RODATA 1

    msg_err_mb1:
        db "Multiboot1 detected, please use Multiboot2.", 10
        db "Multiboot1 is outdated and not supported.", 0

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

    include "resources/fonts/IBM_VGA_8x16.inc"
    include "resources/fonts/PhoenixEGA_8x8.inc"
    include "resources/fonts/PhoenixEGA_8x16.inc"
    include "resources/fonts/PhoenixVGA_8x8.inc"
    include "resources/fonts/PhoenixVGA_8x16.inc"
    include "resources/fonts/Wyse700b_2y_16x16.inc"

restore RODATA
segment readable writeable ; data / bss
define DATA 1
define BSS 1

match =X86_64, ARCH { use32 }
    include "boot/gdt.inc"
    include "boot/bss.inc"

match =X86_64, ARCH { use64 }
    include "boot/tss.inc"

restore DATA
restore BSS
