ENTRY(_start32)

SECTIONS
{
    . = 1M;

    .multiboot : { *(.multiboot1*) *(.multiboot2*) }
    .text : { *(.text*) }
    .rodata : { *(.rodata*) }
    .data : { *(.data*) }
    .bss : { *(COMMON) *(.bss*) }
}