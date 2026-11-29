format ELF
use32

; --------------------- ;
;       MULTIBOOT1      ;
; --------------------- ;
section '.multiboot1' align 4

MB1_MAGIC = 0x1BADB002
MB1_FLAGS = 0x00000003

header1_start:
    dd MB1_MAGIC
    dd MB1_FLAGS
    dd -(MB1_MAGIC + MB1_FLAGS)
header1_end:

; --------------------- ;
;       MULTIBOOT2      ;
; --------------------- ;
section '.multiboot2' align 8

MB2_MAGIC = 0xE85250D6

MB2_TYPE = 0
MB2_FLAGS = 0
MB2_SIZE = 8

header2_start:
    dd MB2_MAGIC
    dd 0
    dd header2_end - header2_start
    dd -(MB2_MAGIC + 0 + (header2_end - header2_start))

    dw MB2_TYPE
    dw MB2_FLAGS
    dd MB2_SIZE

header2_end: