$project = {
    name: "Masquerade OS",
    version: "0.0.0",

    modules: {
        kernel: {
            path: $paths[:kernel][:root],
            build: $paths[:kernel][:build_script],
            version: "0.0.0",

            x86_debug_bin: $paths[:kernel][:variants][:X86][:DEBUG][:binary],
            x86_64_debug_bin: $paths[:kernel][:variants][:X86_64][:DEBUG][:binary],
            x86_release_bin: $paths[:kernel][:variants][:X86][:RELEASE][:binary],
            x86_64_release_bin: $paths[:kernel][:variants][:X86_64][:RELEASE][:binary],
        },
    },
}
