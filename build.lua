-- file call args
script_path = arg[0]
built_target = arg[1]
binary_arch = arg[2]
binary_type = arg[3]

-- various paths
project_root = script_path:match("^(.*)[/\\]") or "."
kernel_root = project_root .. "/kernel"

conf_dir = project_root .. "/conf"

-- all modules and tools declared here
dofile(conf_dir .. "/project.lua")
dofile(conf_dir .. "/tools.lua")

-- need to set default values for args if they are not provided
if built_target ~= "TARGET=BUILD" then built_target = "TARGET=PACKAGE" end
if binary_type ~= "BIN_TYPE=RELEASE" then binary_type = "BIN_TYPE=DEBUG" end
if binary_arch ~= "ARCH=X86_64" then binary_arch = "ARCH=X86" end

if os.getenv("OS") == "Windows_NT" then current_os = "Windows_NT" end
current_os = (io.popen("uname -s 2>/dev/null"):read("*l") == "Linux" and "Linux" or current_os)
if not current_os then error("[ERROR] Unsupported operating system") end
current_os = current_os:lower()

-- deleting the prefix from the args to get the actual values
-- because i want clean debug output :)
target = built_target:match("TARGET=(.*)")
type = binary_type:match("BIN_TYPE=(.*)")
arch = binary_arch:match("ARCH=(.*)")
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

dofile(conf_dir .. "/func/assemble.lua")
dofile(conf_dir .. "/func/mkdir.lua")

dofile(project.modules.kernel.build)

dofile(conf_dir .. "/targets/build.lua")
dofile(conf_dir .. "/targets/package.lua")

if target == "BUILD" then build() end
if target == "PACKAGE" then package() end
