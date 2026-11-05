if package.config:sub(1, 1) == "\\" then
    current_os = "windows_nt"

    -- windows has \, fuck
    windows_paths(paths)
else
    local uname = assert(io.popen("uname -s 2>/dev/null"))
    if uname:read("*l") == "Linux" then current_os = "linux" end
    uname:close()
end

if not current_os then
    error("[ERROR] Unsupported operating system")
end

current_os = current_os:lower()
dofile(paths.config.project)
dofile(paths.config.tools)

-- some debug printing
print("[INFO] Current target: " .. target)
print("[INFO] Current binary type: " .. build_type)
print("[INFO] Current binary architecture: " .. arch)
print("[INFO] Current OS: " .. current_os)

-- now we need to define some build metadata
-- for info/debug output inside OS
build_metadata = {
    build_time = os.date("%Y-%m-%d %H:%M:%S"),

    assembler = ("Fasm " .. tools.fasm.version),
    lua = ("Lua " .. tools.lua.version),
    -- add C compiler when i write one :)

    kernel_ver = ("Kernel version: " .. project.modules.kernel.version),

    arch = arch,
}
