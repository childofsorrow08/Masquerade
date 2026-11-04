format binary       ; Чистий бінарник без заголовків ОС
org 0x100000

; ------------------------------
use32

include "boot/bss_86.inc"

include "boot/boot_86.inc"

_main:

    hltloop:            ; ------------------ ;
        hlt             ; Unused safety loop ;
        jmp hltloop     ; ------------------ ;
