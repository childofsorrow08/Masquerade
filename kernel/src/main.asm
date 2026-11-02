;; delete this when preprocessor will work properly
x86 = 1

if defined x86
    format ELF executable 3
end if

if defined x86_64
    format ELF64 executable
end if

entry _start32
segment readable executable

; ------------------------------

use32

if defined x86
    include "boot/boot_86.inc"
end if

if defined x86_64
    include "boot/boot_64.inc"
end if

_main:

    hltloop:            ; ------------------ ;
        hlt             ; Unused safety loop ;
        jmp hltloop     ; ------------------ ;
