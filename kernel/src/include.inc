segment readable executable ; text
define TEXT 1

match =X86_64, ARCH { use32 }

    include "boot/gdt.inc"
    include "boot/paging.inc"

    include "func/vga.inc"
    include "func/serial_write.inc"

    include "err_handle/bad_arch.inc"
    include "err_handle/bad_multiboot.inc"

    include "boot/longmode.inc"

match =X86_64, ARCH { use64 }

    include "kernel.inc"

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
        include "boot/gdt.inc"

restore DATA
restore BSS
