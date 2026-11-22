class KERNEL
    private

    def self.compile()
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

    def self.update_timestamps()
        Dir.glob(File.join($ROOT, "kernel/src/**/*.{inc,asm}")).each do |file|
            FUNC.create_timestamp(file)
        end
    end

    public

    def self.build()
        files = Dir.glob(File.join($ROOT, "kernel/src/**/*.{inc,asm}"))
        outdated = files.reject { |file| FUNC.check_timestamp(file) }

        bin = $PATHS[:modules][:kernel][:binary]

        if outdated.empty? && File.file?(bin)
            puts "[INFO] All source files are up to date"
            puts "[INFO] Skipping kernel building"
            return 2
        else
            status = compile()
            update_timestamps()
            return status
        end
    end
end
