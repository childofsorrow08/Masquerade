def package_iso
    build
    mkdir($paths[:iso][:grub_dir])
    copy_file($paths[:kernel_bin], $paths[:iso][:kernel])
    copy_file($paths[:iso][:grub_source], $paths[:iso][:grub_config])

    puts "[INFO] Creating ISO image: #{$paths[:iso][:image]}"
    run_command("grub-mkrescue", ["-o", $paths[:iso][:image], $paths[:iso][:root]])
    puts "[INFO] ISO created at: #{$paths[:iso][:image]}"
    0
end
