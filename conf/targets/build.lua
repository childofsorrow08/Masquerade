function build()
    local build_dir = project_root .. "/build"
    mkdir(build_dir)

    local kernel = build_kernel()
    if kernel == 1 then error("[ERROR] Kernel build failed") end
    copy_file(kernel, build_dir .. "/kernel.elf")
    print("[INFO] Kernel copied to: " .. build_dir .. "/kernel.elf")

    return 0;
end
