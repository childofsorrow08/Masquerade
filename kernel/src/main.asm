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

    call _main

    .hltloop:
        hlt
        jmp .hltloop

_main:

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

    include "func/rand.inc"

restore TEXT
segment readable ; rodata
define RODATA 1

    msg_err_mb1:
        db "Multiboot1 detected, please use Multiboot2.", 10
        db "Multiboot1 is outdated and not supported.", 0

    include "resources/font_8x16.inc"

restore RODATA
segment readable writeable ; data / bss
define DATA 1
define BSS 1

    include "boot/gdt.inc"
    include "boot/bss.inc"

restore DATA
restore BSS
