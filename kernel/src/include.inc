segment readable executable ; text
define TEXT 1

match =X86_64, ARCH { use32 }

    include "boot/gdt.inc"

    include "func/bad_multiboot.inc"

match =X86_64, ARCH { use64 }

    include "kernel.inc"

    include "func/serial_write.inc"

restore TEXT
segment readable ; rodata
define RODATA 1

    include "msg/serial.inc"
    include "msg/multiboot.inc"

restore RODATA
segment readable writeable ; data / bss
define DATA 1
define BSS 1

        include "boot/bss.inc"

restore DATA
restore BSS
