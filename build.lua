-- file call args
script_path = arg[0]

for _, value in ipairs(arg) do
    local target_match = value:match("^TARGET=(.-)$")
    local arch_match   = value:match("^ARCH=(.-)$")
    local type_match   = value:match("^BIN_TYPE=(.-)$")

    if target_match then target = target_match end
    if arch_match   then arch   = arch_match end
    if type_match   then type   = type_match end
end

if target ~= "BUILD" then target = "PACKAGE" end
if type ~= "RELEASE" then type = "DEBUG" end
if arch ~= "X86_64" then arch = "X86" end

-- various paths
project_root = script_path:match("^(.*)[/\\]") or "."
kernel_root = project_root .. "/kernel"

conf_dir = project_root .. "/conf"

-- all modules and tools declared here
dofile(conf_dir .. "/project.lua")
dofile(conf_dir .. "/tools.lua")

if os.getenv("OS") == "Windows_NT" then current_os = "Windows_NT" end
current_os = (io.popen("uname -s 2>/dev/null"):read("*l") == "Linux" and "Linux" or current_os)
if not current_os then error("[ERROR] Unsupported operating system") end
current_os = current_os:lower()

-- some debug printing
print("[INFO] Current target: " .. target)
print("[INFO] Current binary type: " .. type)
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

    arch = barch,
}

dofile(conf_dir .. "/func/files.lua")
dofile(conf_dir .. "/func/assemble.lua")
dofile(conf_dir .. "/func/mkdir.lua")

dofile(project_root .. "/" .. project.modules.kernel.build)

dofile(conf_dir .. "/targets/build.lua")
dofile(conf_dir .. "/targets/package.lua")

if target == "BUILD" then build() end
if target == "PACKAGE" then package() end
