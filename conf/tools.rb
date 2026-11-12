$tools = {
    fasm: {
        src_path: $paths[:tools][:fasm_source],
        version: "1.73.35",
        binaries: $paths[:tools][:fasm],
    },
    ruby: {
        version: RUBY_VERSION,
        binary: RbConfig.ruby,
    },
}
