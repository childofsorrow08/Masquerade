function mkdir(path)
    if current_os == "linux" then
        run_command("mkdir -p " .. shell_quote(path))
    elseif current_os == "windows_nt" then
        run_command("if not exist " .. shell_quote(path) .. " mkdir " .. shell_quote(path))
    end
end
