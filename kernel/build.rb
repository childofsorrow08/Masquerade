class KERNEL
    public

    def self.build()
        srcpath = File.join($ROOT, "kernel/src")
        objpath = File.join($ROOT, "build/kernel")
        objects = []

        asmsrc = get_asm_sources(srcpath)
        csrc = get_c_sources(srcpath)

        asmsrc.each do |file|
            relative = file.delete_prefix(srcpath + File::SEPARATOR)
            output = File.join(objpath, relative.sub(/\.asm$/, ".o"))

            FileUtils.mkdir_p(File.dirname(output))

            flags = []

            return false unless FUNC.fassembly(file, output, flags)

            objects << output
        end

        csrc.each do |file|
            relative = file.delete_prefix(srcpath + File::SEPARATOR)
            output = File.join(objpath, relative.sub(/\.c$/, ".o"))

            FileUtils.mkdir_p(File.dirname(output))

            flags = [
                "-ffreestanding",
                "-fno-stack-protector",
                "-m32"
            ]

            return false unless FUNC.ccompile(file, output, flags)

            objects << output
        end
        
        flags = [
            "-m32",
            "-nostdlib",
            "-no-pie",
            "-Wl,--build-id=none"
        ]
        
        puts("[INFO] Linking kernel...")

        linkpath = File.join($ROOT, "build/kernel.elf")
        FUNC.link(objects, linkpath, flags)
    end

    private

    def self.get_asm_sources(path)
        files = Dir.glob(File.join(path, "**", "*.asm"))
        return files
    end

    def self.get_c_sources(path)
        files = Dir.glob(File.join(path, "**", "*.c"))
        return files
    end

    private_class_method :get_asm_sources
    private_class_method :get_c_sources
end