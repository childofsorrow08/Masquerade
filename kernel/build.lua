function build_kernel()
    local variant = paths.kernel.variants[arch][build_type]
    local output = variant.binary
    mkdir(variant.build_dir)
    local src_file = paths.kernel.sources[arch]

    local ok = assemble(src_file, output, "")
    if ok == 1 then return 1 end

    -- FASM strips the section table to minimize size
    -- but GRUB will reject the ELF if it is missing
    -- so we just need to trick him by making a dummy
    print("[INFO] Adding fake section table to kernel.elf")
    local file = assert(io.open(output, "rb"))
    local data = file:read("*a")
    file:close()

    local padding = (4 - #data % 4) % 4
    local section_offset = #data + padding

    local offset_bytes = string.char(
        section_offset % 256,
        math.floor(section_offset / 256) % 256,
        math.floor(section_offset / 65536) % 256,
        math.floor(section_offset / 16777216) % 256
    )

    local data = data:sub(1, 32) .. offset_bytes .. data:sub(37, 48) .. "\1\0" .. data:sub(51)
        .. string.rep("\0", padding + 40)

    file = assert(io.open(output, "wb"))
    file:write(data)
    file:close()

    print("[INFO] Kernel assembled and ready: ".. output)

    return output
end
