def build_kernel
    variant = $paths[:kernel][:variants][$build_arch.to_sym][$build_type.to_sym]
    output = variant[:binary]
    mkdir(variant[:build_dir])
    assemble($paths[:kernel][:source], output)

    # FASM strips the section table to minimize size
    # but GRUB will reject the ELF if it is missing
    # so we just need to trick him by making a dummy
    puts "[INFO] Adding fake section table to kernel.elf"

    data = File.binread(output)
    padding = (4 - data.bytesize % 4) % 4
    section_offset = data.bytesize + padding

    data[32, 4] = [section_offset].pack("V")
    data[48, 2] = [1].pack("v")
    data << "\0" * (padding + 40)

    write_file(output, data)

    puts "[INFO] Kernel assembled and ready: #{output}"
    output
end
