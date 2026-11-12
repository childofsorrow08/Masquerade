def run_qemu(boot_option, image)
    write_file($paths[:qemu_log], "")
    write_file($paths[:serial_log], "")

    arguments = [
        boot_option, image,
        "-serial", "file:" + $paths[:serial_log],
        "-d", "int,cpu_reset,guest_errors",
        "-D", $paths[:qemu_log],
        "-no-reboot", "-no-shutdown",
    ]

    puts "[INFO] Starting QEMU: #{arguments.inspect}"
    run_command("qemu-system-x86_64", arguments)
end

def test_iso
    package_iso
    run_qemu("-cdrom", $paths[:iso][:image])
end

def test_elf
    build
    run_qemu("-kernel", $paths[:kernel_bin])
end
