segment readable executable ; text
define TEXT 1

match =X86_64, ARCH { use32 }

match =X86_64, ARCH { use64 }

    include "kernel.inc"

restore TEXT
segment readable ; rodata
define RODATA 1

restore RODATA
segment readable writeable ; data / bss
define DATA 1
define BSS 1

match =X86_64, ARCH { use32 }

match =X86_64, ARCH { use64 }

restore DATA
restore BSS
