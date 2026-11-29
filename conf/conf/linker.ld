ENTRY(_start32)

SECTIONS
{
    . = 1M;

    .multiboot : { *(.multiboot*) }
    .text : { *(.text*) }
    .rodata : { *(.rodata*) }
    .data : { *(.data*) }
    .bss : { *(COMMON) *(.bss*) }
}