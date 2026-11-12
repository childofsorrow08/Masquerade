def build
    compile_fonts
    mkdir($paths[:build_dir])
    kernel = build_kernel
    copy_file(kernel, $paths[:kernel_bin])
    puts "[INFO] Kernel copied to: #{$paths[:kernel_bin]}"
    0
end
