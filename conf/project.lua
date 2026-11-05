project = {
    name = "Masquerade OS",
    version = "0.0.0",

    modules = {
        kernel = {
            path = "kernel",
            build = "kernel/build.lua",
            version = "0.0.0",

            x86_debug_bin = "kernel/build/x86bin-debug/kernel.elf",
            x86_64_debug_bin = "kernel/build/x86_64bin-debug/kernel.elf",

            x86_release_bin = "kernel/build/x86bin-release/kernel.elf",
            x86_64_release_bin = "kernel/build/x86_64bin-release/kernel.elf",
        },
    },
}
