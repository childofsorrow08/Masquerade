function package_iso()
    build()

    mkdir(paths.iso.grub_dir)
    copy_file(paths.kernel_bin, paths.iso.kernel)
    copy_file(paths.iso.grub_source, paths.iso.grub_config)

    print("[INFO] Creating ISO image: " .. paths.iso.image)
    run_command(command_line("grub-mkrescue", {"-o", paths.iso.image, paths.iso.root}))
    print("[INFO] ISO created at: " .. paths.iso.image)

    return 0;
end
