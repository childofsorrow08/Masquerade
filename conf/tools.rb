def current_tools()
    tools = tools()

    # fasm
    print "[INFO] "
    fasm_path = find_executable('fasm')
    if fasm_path != nil then
        puts "[INFO] FASM path: " + fasm_path
        tools[:fasm][:assembler] = fasm_path
    else
        raise "[ERROR] FASM not found"
    end

    # tools for packaging
    needed = %w[PACKAGE TESTELF TESTISO].include?($BUILD_TARGET)
    if needed == true then
        print "[INFO] "
        grub_mkrescue_path = find_executable('grub-mkrescue')
        if grub_mkrescue_path != nil then
            puts "[INFO] grub-mkrescue path: " + grub_mkrescue_path
            tools[:grub][:mkrescue] = grub_mkrescue_path
        else
            raise "[ERROR] GRUB mkrescue not found"
        end

        print "[INFO] "
        grub_mkfont_path = find_executable('grub-mkfont')
        if grub_mkfont_path != nil then
            puts "[INFO] grub-mkfont path: " + grub_mkfont_path
            tools[:grub][:mkfont] = grub_mkfont_path
        else
            raise "[ERROR] GRUB mkfont not found"
        end

        print "[INFO] "
        xorriso_path = find_executable('xorriso')
        if xorriso_path != nil then
            puts "[INFO] xorriso path: " + xorriso_path
            tools[:grub][:xorriso] = xorriso_path
        else
            raise "[ERROR] xorriso not found"
        end
    end

    # tools for testing
    needed = %w[TESTELF TESTISO].include?($BUILD_TARGET)
    if needed == true then
        qemu_path = find_executable('qemu-system-x86_64')
        if qemu_path != nil then
            puts "[INFO] QEMU path: " + qemu_path
            tools[:testing][:qemu] = qemu_path
        else
            raise "[ERROR] QEMU not found"
        end
    end

    return tools
end

def tools() {
    fasm: {
        assembler: nil
    },

    c: {
        compiler: nil
    },

    grub: {
        mkrescue: nil,
        mkfont: nil,
        xorriso: nil
    },

    testing: {
        qemu: nil
    }
} end
