function package()
    build()

    local build_dir = project_root .. "/build"
    local variant = arch:lower() .. "-" .. type:lower()
    local iso_dir = build_dir .. "/iso/" .. variant
    local iso_file = build_dir .. "/masquerade-" .. variant .. ".iso"

    mkdir(iso_dir .. "/boot/grub")
    copy_file(build_dir .. "/kernel.elf", iso_dir .. "/boot/kernel.elf")
    copy_file(conf_dir .. "/grub/grub.cfg", iso_dir .. "/boot/grub/grub.cfg")

    print("[INFO] Creating ISO image: " .. iso_file)
    run_command("grub-mkrescue -o " .. shell_quote(iso_file) .. " " .. shell_quote(iso_dir))
    print("[INFO] ISO created at: " .. iso_file)

    return 0;
end
