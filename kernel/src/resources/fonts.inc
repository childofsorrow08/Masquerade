; AL = CP437 index, EAX/RAX = glyph pointer; clobbers EDX/RDX on X86_64.
get_IBM_VGA_8x16_glyph:
    movzx eax, al
    imul eax, FONT_8X16_GLYPH_SIZE

    match =X86, ARCH {
        add eax, font_IBM_VGA_8x16
    }

    match =X86_64, ARCH {
        lea rdx, [font_IBM_VGA_8x16]
        add rax, rdx
    }

    ret

get_PhoenixEGA_8x8_glyph:
    movzx eax, al
    imul eax, FONT_PHOENIXEGA_8X8_GLYPH_SIZE

    match =X86, ARCH {
        add eax, font_PhoenixEGA_8x8
    }

    match =X86_64, ARCH {
        lea rdx, [font_PhoenixEGA_8x8]
        add rax, rdx
    }

    ret

get_PhoenixEGA_8x16_glyph:
    movzx eax, al
    imul eax, FONT_PHOENIXEGA_8X16_GLYPH_SIZE

    match =X86, ARCH {
        add eax, font_PhoenixEGA_8x16
    }

    match =X86_64, ARCH {
        lea rdx, [font_PhoenixEGA_8x16]
        add rax, rdx
    }

    ret

get_PhoenixVGA_8x8_glyph:
    movzx eax, al
    imul eax, FONT_PHOENIXVGA_8X8_GLYPH_SIZE

    match =X86, ARCH {
        add eax, font_PhoenixVGA_8x8
    }

    match =X86_64, ARCH {
        lea rdx, [font_PhoenixVGA_8x8]
        add rax, rdx
    }

    ret

get_PhoenixVGA_8x16_glyph:
    movzx eax, al
    imul eax, FONT_PHOENIXVGA_8X16_GLYPH_SIZE

    match =X86, ARCH {
        add eax, font_PhoenixVGA_8x16
    }

    match =X86_64, ARCH {
        lea rdx, [font_PhoenixVGA_8x16]
        add rax, rdx
    }

    ret

get_Wyse700b_2y_16x16_glyph:
    movzx eax, al
    imul eax, FONT_WYSE700B_2Y_16X16_GLYPH_SIZE

    match =X86, ARCH {
        add eax, font_Wyse700b_2y_16x16
    }

    match =X86_64, ARCH {
        lea rdx, [font_Wyse700b_2y_16x16]
        add rax, rdx
    }

    ret

