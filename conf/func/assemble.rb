class FUNC
    public

    # f because fasm
    def self.fassemble(source, output, flags = [])
        bin = $TOOLS[:fasm][:assembler]

        arguments = ["-dARCH=#{$BUILD_ARCH}",
                "-dBIN_TYPE=#{$BUILD_TYPE}",
                source, output] + flags

        puts "[INFO] Assembling: #{([bin] + arguments).inspect}"
        status = system(bin, *arguments) ? 0 : 1
        return status
    end
end
