class TOOLS
    public
    def self.get_current_tools()
        ctools = tools()

        if %w[build package testiso testelf buildkernel].include?($BUILD_TARGET)
            print("[INFO] ")
            # i know that cross compiler gcc would be better
            # but i dont want to add it right now
            ctools[:gcc] = find_executable("gcc")
        end

        if ctools[:gcc] != nil then 
            print("[INFO] GCC path: ")
            puts(ctools[:gcc])
            puts("[INFO] Assuming that binutils present too")
        end

        if %w[build package testiso testelf buildkernel].include?($BUILD_TARGET)
            print("[INFO] ")
            ctools[:fasm] = find_executable("fasm")
        end

        if ctools[:fasm] != nil then 
            print("[INFO] FASM path: ")
            puts(ctools[:fasm])
        end

        return ctools
    end

    private
    def self.tools() {
        gcc: nil,
        fasm: nil
    } end

    private_class_method :tools
end