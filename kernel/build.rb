class KERNEL
    public

    def self.build()
        bin = $PATHS[:modules][:kernel][:binary]
        src_file = File.join($ROOT, "kernel/src/boot.asm")

        build_dir = bin.delete_suffix("/kernel.elf")
        FileUtils.mkdir_p(build_dir)

        status = FUNC.fassemble(src_file, bin)
        if (status != 0) then return status end

        # FASM strips the section table to minimize size
        # but GRUB will reject the ELF if it is missing
        # so we just need to trick him by making a dummy
        puts "[INFO] Adding fake section table to kernel.elf"

        data = File.binread(bin)
        padding = (4 - data.bytesize % 4) % 4
        section_offset = data.bytesize + padding

        data[32, 4] = [section_offset].pack("V")
        data[48, 2] = [1].pack("v")
        data << "\0" * (padding + 40)

        File.binwrite(bin, data)

        puts "[INFO] Kernel assembled and ready: #{bin}"
        return status
    end
end
