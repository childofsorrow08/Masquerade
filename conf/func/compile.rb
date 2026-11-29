class FUNC
    public

    def self.fassembly(input, output, flags)
        needs_rebuild = check_timestamp(input)

        if needs_rebuild == false
            if File.exist?(output)
                puts("[INFO] Assembly skipped: #{input}")
                return true
            end
        end

        result = system(
            $TOOLS[:fasm],
            *flags,
            input,
            output
        )

        if result == true
            save_timestamp(input)
            puts("[INFO] Assembled: #{input}")
        end

        return result
    end

    def self.ccompile(input, output, flags)
        needs_rebuild = check_timestamp(input)

        if needs_rebuild == false
            if File.exist?(output)
                puts("[INFO] Compilation skipped: #{input}")
                return true
            end
        end

        result = system(
            $TOOLS[:gcc],
            *flags,
            "-c",
            input,
            "-o",
            output
        )

        if result == true
            save_timestamp(input)
            puts("[INFO] Compiled: #{input}")
        end

        return result
    end

    def self.link(input, output, flags)
        needs_rebuild = false

        input.each do |file|
            if check_timestamp(file) == true
                needs_rebuild = true
                break
            end
        end

        if needs_rebuild == false
            if File.exist?(output)
                puts("[INFO] Linking skipped: #{output}")
                return true
            end
        end

        result = system(
            $TOOLS[:gcc],
            *flags,
            *input,
            "-o",
            output,
            "-T",
            $PATHS[:linker_script]
        )

        if result == true
            input.each do |file|
                save_timestamp(file)
            end

            puts("[INFO] Linked: #{output}")
        end

        return result
    end
end