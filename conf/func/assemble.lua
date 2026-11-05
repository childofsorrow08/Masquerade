function assemble(source, output, flags)
    local bin

    if current_os == "windows_nt" then
        bin = tools.fasm.binaries.windows.x86_64
    elseif current_os == "linux" then
        bin = tools.fasm.binaries.linux.x86_64
    end

    local fasm_args = {
        shell_quote(project_root .. "/" .. bin),
        shell_quote(source),
        shell_quote(output),
        flags
    }

    local fasm_cmd = table.concat(fasm_args, " ")
    print("[INFO] Assembling: " .. fasm_cmd)
    local ok = os.execute(fasm_cmd)

    if ok ~= true and ok ~= 0 then
        print("[ERROR] Assembly failed: " .. source)
        return 1
    end
end
