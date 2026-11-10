function build()
    compile_fonts()
    local build_dir = paths.build_dir
    mkdir(build_dir)

    local kernel = build_kernel()
    if kernel == 1 then error("[ERROR] Kernel build failed") end
    local destination = paths.kernel_bin
    copy_file(kernel, destination)
    print("[INFO] Kernel copied to: " .. destination)

    return 0;
end
