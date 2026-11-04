format ELF64 executable 3
entry _start32
segment readable executable

; ------------------------------

use32

include "boot/boot_64.inc"

_main:

    hltloop:            ; ------------------ ;
        hlt             ; Unused safety loop ;
        jmp hltloop     ; ------------------ ;
