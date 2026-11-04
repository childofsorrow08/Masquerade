function build_kernel()
    local output
    local build_dir

    if arch == "X86" and type == "DEBUG" then
        build_dir = kernel_root .. "/build/x86bin-debug"
        output = project.modules.kernel.x86_debug_bin
    end

    if arch == "X86_64" and type == "DEBUG" then
        build_dir = kernel_root .. "/build/x86_64bin-debug"
        output = project.modules.kernel.x86_64_debug_bin
    end

    if arch == "X86" and type == "RELEASE" then
        build_dir = kernel_root .. "/build/x86bin-release"
        output = project.modules.kernel.x86_release_bin
    end

    if arch == "X86_64" and type == "RELEASE" then
        build_dir = kernel_root .. "/build/x86_64bin-release"
        output = project.modules.kernel.x86_64_release_bin
    end

    mkdir(build_dir)

    local src_file

    if arch == "X86" then src_file = kernel_root .. "/src/main_86.asm" end
    if arch == "X86_64" then src_file = kernel_root .. "/src/main_64.asm" end

    assemble(src_file, output, "")
end
