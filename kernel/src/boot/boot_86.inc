_start32:
    cli

    mov esp, stack_top

    call _main
