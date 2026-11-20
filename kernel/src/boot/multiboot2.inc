MB2_HEADER_MAGIC = 0xE85250D6
MB2_ARCHITECTURE = 0
MB2_HEADER_LENGTH = multiboot2_header_end - multiboot2_header_start
MB2_CHECKSUM = -(MB2_HEADER_MAGIC + MB2_ARCHITECTURE + MB2_HEADER_LENGTH)

FB_TAG = 5
FB_FLAG = 0
FB_FLAG_SIZE = muiltiboot2_fb_tag_end - muiltiboot2_fb_tag_start
FB_SCREEN_LENGTH = 800
FB_SCREEN_WIDTH = 600
FB_BPP = 32

align 8
multiboot2_header_start:
    dd MB2_HEADER_MAGIC
    dd MB2_ARCHITECTURE
    dd MB2_HEADER_LENGTH
    dd MB2_CHECKSUM

muiltiboot2_fb_tag_start:

    dw FB_TAG
    dw FB_FLAG
    dd FB_FLAG_SIZE
    dd FB_SCREEN_LENGTH
    dd FB_SCREEN_WIDTH
    dd FB_BPP

muiltiboot2_fb_tag_end:

    align 8
    dw 0
    dw 0
    dd 8
multiboot2_header_end:
