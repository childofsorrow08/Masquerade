tools = {
    fasm = {
        src_path = "tools/fasm",
        version = "1.73.35",

        binaries = {
            linux = {
                x86 = "tools/fasm-bin/linux-x86",
                x86_64 = "tools/fasm-bin/linux-x86_64",
            },

            windows = {
                x86_64 = "tools/fasm-bin/fasm.exe",
            },
        },
    },

    lua = {
        src_path = "tools/lua",
        version = "5.5.0",

        binaries = {
            linux = {
                x86_64 = {
                    lua = "tools/lua-bin/linux-x86_64/lua",
                    luac = "tools/lua-bin/linux-x86_64/luac",
                },
            },

            windows = {
                x86 = {
                    lua = "tools/lua-bin/windows-x86/lua.exe",
                    luac = "tools/lua-bin/windows-x86/luac.exe",
                },
                x86_64 = {
                    lua = "tools/lua-bin/windows-x86_64/lua.exe",
                    luac = "tools/lua-bin/windows-x86_64/luac.exe",
                },
            },
        },
    },
}
