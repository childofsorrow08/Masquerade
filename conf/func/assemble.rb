class FUNC
    public

    # f because fasm
    def self.fassemble(source, output, flags = [])
        bin = $TOOLS.fasm

        arguments = ["-dARCH=#{$build_arch}",
                "-dBIN_TYPE=#{$build_type}",
                source, output] + flags

        puts "[INFO] Assembling: #{([bin] + arguments).inspect}"
        run_command(bin, arguments)
    end
end
