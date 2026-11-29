format ELF
use32

section '.bss' writeable
    public stack_top
    
stack_bottom:
    rb 16384
stack_top: