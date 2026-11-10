local root = script_path:match("^(.*)[/\\]") or "."
local variant = arch:lower() .. "-" .. build_type:lower()

-- worst practice in the world
-- all paths hardcoded inside one file!

paths = {
    root = root,
    build_dir = root .. "/build",
    kernel_bin = root .. "/build/kernel.elf",
    qemu_log = root .. "/qemu.log",
    serial_log = root .. "/serial.log",

    config = {
        prerequisites = root .. "/conf/prerequisites.lua",
        project = root .. "/conf/project.lua",
        tools = root .. "/conf/tools.lua",
        files = root .. "/conf/func/files.lua",
        assemble = root .. "/conf/func/assemble.lua",
        mkdir = root .. "/conf/func/mkdir.lua",
        build = root .. "/conf/targets/build.lua",
        package = root .. "/conf/targets/package.lua",
        fonts = root .. "/conf/targets/fonts.lua",
        test = root .. "/conf/targets/test.lua",
    },

    kernel = {
        root = root .. "/kernel",
        build_script = root .. "/kernel/build.lua",

        source = root .. "/kernel/src/boot.asm",
        fonts = root .. "/kernel/src/resources/fonts",

        variants = {
            X86 = {
                DEBUG = {
                    build_dir = root .. "/kernel/build/x86bin-debug",
                    binary = root .. "/kernel/build/x86bin-debug/kernel.elf",
                },
                RELEASE = {
                    build_dir = root .. "/kernel/build/x86bin-release",
                    binary = root .. "/kernel/build/x86bin-release/kernel.elf",
                },
            },
            X86_64 = {
                DEBUG = {
                    build_dir = root .. "/kernel/build/x86_64bin-debug",
                    binary = root .. "/kernel/build/x86_64bin-debug/kernel.elf",
                },
                RELEASE = {
                    build_dir = root .. "/kernel/build/x86_64bin-release",
                    binary = root .. "/kernel/build/x86_64bin-release/kernel.elf",
                },
            },
        },
    },

    assets = {
        fonts = root .. "/assets/fonts",
    },

    iso = {
        root = root .. "/build/iso/" .. variant,
        grub_dir = root .. "/build/iso/" .. variant .. "/boot/grub",
        kernel = root .. "/build/iso/" .. variant .. "/boot/kernel.elf",
        grub_config = root .. "/build/iso/" .. variant .. "/boot/grub/grub.cfg",
        grub_source = root .. "/conf/grub/grub.cfg",
        image = root .. "/build/masquerade-" .. variant .. ".iso",
    },

    tools = {
        fasm_source = root .. "/tools/fasm",
        lua_source = root .. "/tools/lua",

        fasm = {
            linux = {
                x86 = root .. "/tools/fasm-bin/linux-x86",
                x86_64 = root .. "/tools/fasm-bin/linux-x86_64",
            },

            windows = {
                x86_64 = root .. "/tools/fasm-bin/windows.exe"
            },
        },

        lua = {
            linux = {
                x86_64 = {
                    lua = root .. "/tools/lua-bin/linux/lua55",
                    luac = root .. "/tools/lua-bin/linux/luac55",
                }
            },

            windows = {
                x86 = {
                    lua = root .. "/tools/lua-bin/win32/lua55.exe",
                    luac = root .. "/tools/lua-bin/win32/luac55.exe",
                },

                x86_64 = {
                    lua = root .. "/tools/lua-bin/win64/lua55.exe",
                    luac = root .. "/tools/lua-bin/win64/luac55.exe",
                },
            },
        },
    },
}


-- on windows paths must use backslashes
function windows_paths(entries)
    for key, value in pairs(entries) do
        if type(value) == "table" then
            windows_paths(value)
        else
            entries[key] = value:gsub("/", "\\")
        end
    end
end
