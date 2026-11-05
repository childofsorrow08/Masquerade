function shell_quote(value)

    if current_os == "windows_nt" then
        return '"' .. value:gsub('"', '""') .. '"'
    end

    return "'" .. value:gsub("'", "'\\''") .. "'"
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
