segment readable executable ; text
define TEXT 1

match =X86_64, ARCH { use32 }

    include "boot/gdt.inc"
    include "func/bad_multiboot.inc"

match =X86_64, ARCH { use64 }

    include "main.inc"

    include "boot/tss.inc"

    include "func/rand.inc"

    include "drivers/serial.inc"

    include "resources/fonts.inc"

restore TEXT
segment readable ; rodata
define RODATA 1

    include "msg/err_mb.inc"
    include "msg/serial.inc"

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
