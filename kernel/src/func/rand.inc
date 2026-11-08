; uint32_t _totally_random_number(void);
; https://xkcd.com/221/                     ;   int getRandomNumber() {
_totally_random_number:                     ;       return 4;   // chosen by fair dice roll.
    mov eax, 4                              ;                   // guaranteed to be random.
    ret                                     ;   }

; uint32_t _rand(uint32_t min, uint32_t max);
; getting random number using
; "Fast Random Integer Generation in an Interval",
; Daniel Lemire's algorithm
match =X86, ARCH {
    _rand:
        push ebx
        push esi
        push edi

        mov ebx, [esp + 20]
        sub ebx, [esp + 16]
        inc ebx
        jz .full

        .draw:
            rdrand eax
            jnc .draw
            mul ebx
            mov ecx, edx
            cmp eax, ebx
            jae .result

            mov esi, eax
            mov eax, ebx
            neg eax
            xor edx, edx
            div ebx
            mov edi, edx
            cmp esi, edi
            jae .result

        .retry:
            rdrand eax
            jnc .retry
            mul ebx
            cmp eax, edi
            jb .retry
            mov ecx, edx

        .result:
            mov eax, ecx
            add eax, [esp + 16]
            jmp .done

        .full:
            rdrand eax
            jnc .full

        .done:
            pop edi
            pop esi
            pop ebx
            ret
}

match =X86_64, ARCH {
    _rand:
        mov ecx, esi
        sub ecx, edi
        inc ecx
        jz .full

        .draw:
            rdrand eax
            jnc .draw
            mul ecx
            mov esi, edx
            cmp eax, ecx
            jae .result

            mov r8d, eax
            mov eax, ecx
            neg eax
            xor edx, edx
            div ecx
            mov r9d, edx
            cmp r8d, r9d
            jae .result

        .retry:
            rdrand eax
            jnc .retry
            mul ecx
            cmp eax, r9d
            jb .retry
            mov esi, edx

        .result:
            lea eax, [rsi + rdi]
            ret

        .full:
            rdrand eax
            jnc .full
            ret
}
