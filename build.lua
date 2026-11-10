-- file call args
script_path = arg[0]

for _, value in ipairs(arg) do
    local target_match = value:match("^TARGET=(.-)$")
    local arch_match = value:match("^ARCH=(.-)$")
    local type_match = value:match("^BIN_TYPE=(.-)$")

    if target_match then target = target_match:upper() end
    if arch_match then arch = arch_match:upper() end
    if type_match then build_type = type_match:upper() end
end

local function checktarget(target)
    if target == "BUILD" then return true end
    if target == "PACKAGE" then return true end

    if target == "TESTISO" then return true end
    if target == "TESTELF" then return true end

    if target == "FONTS" then return true end
end

local checktarget = checktarget(target)
if checktarget ~= true then target = "PACKAGE" end
if build_type ~= "RELEASE" then build_type = "DEBUG" end
if arch ~= "X86_64" then arch = "X86" end

-- pererequisites --
local root = script_path:match("^(.*)[/\\]") or "."
dofile(root .. "/conf/path.lua")
dofile(paths.config.prerequisites)

-- functions --
dofile(paths.config.files)
dofile(paths.config.assemble)
dofile(paths.config.mkdir)

-- modules --
dofile(paths.kernel.build_script)

-- targets --
dofile(paths.config.build)
dofile(paths.config.package)
dofile(paths.config.fonts)
dofile(paths.config.test)

if target == "FONTS" then compile_fonts() end
if target == "BUILD" then build() end
if target == "PACKAGE" then package_iso() end
if target == "TESTISO" then test_iso() end
if target == "TESTELF" then test_elf() end
-- also add clean target in future
