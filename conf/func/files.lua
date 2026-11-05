function shell_quote(value)
    if current_os == "windows_nt" then
        return '"' .. value:gsub('"', '""') .. '"'
    end

    return "'" .. value:gsub("'", "'\\''") .. "'"
end

function command_line(executable, arguments, flags)
    local parts = { shell_quote(executable) }

    for _, value in ipairs(arguments) do
        parts[#parts + 1] = shell_quote(value)
    end

    if flags and flags ~= "" then parts[#parts + 1] = flags end

    local command = table.concat(parts, " ")

    if current_os == "windows_nt" then return '"' .. command .. '"' end

    return command
end

function run_command(command)
    local ok = os.execute(command)

    if ok ~= true and ok ~= 0 then
        error("[ERROR] Command failed: " .. command)
    end
end

function write_file(path, data)
    local file = assert(io.open(path, "wb"))
    assert(file:write(data))
    assert(file:close())
end

function copy_file(source, destination)
    local file = assert(io.open(source, "rb"))
    local data = assert(file:read("*a"))
    assert(file:close())
    write_file(destination, data)
end
