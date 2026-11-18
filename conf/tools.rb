def current_tools()
    tools = {
        fasm: {
            assembler: nil
        },

        c: {
            compiler: nil
        }
    }

    # ruby
    # ruby_path = find_executable('ruby')
    # if ruby_path == nil then
    #   puts "OH NO!!!! RUBY NOT FOUND!!!"
    #   puts "PLEASE STOP RUNNING THIS!!!"
    #   puts "how do you started this without ruby, anyway?"
    # end

    # fasm
    print "[INFO] "
    fasm_path = find_executable('fasm')
    if fasm_path != nil then
        puts "[INFO] FASM path: " + fasm_path
        tools[:fasm][:assembler] = fasm_path
    else
        raise "[ERROR] FASM not found"
    end

    return tools
end
