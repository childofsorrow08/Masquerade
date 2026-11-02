function assemble(source, output, flags)
    local bin

    if current_os == "windows_nt" then
        bin = tools.fasm.binaries.windows[barch]
    elseif current_os == "linux" then
        bin = tools.fasm.binaries.linux.x86_64
    end

      fasm_args = {
        bin,
        source,
        output,
        flags
    }

    fasm_cmd = table.concat(fasm_args, " ")
    print("[INFO] Assembling: " .. fasm_cmd)
    os.execute(fasm_cmd)
end
