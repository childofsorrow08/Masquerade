local function run_qemu(boot_option, image)
    local executable = "qemu-system-x86_64"

    write_file(paths.qemu_log, "")
    write_file(paths.serial_log, "")

    local command = command_line(executable, {
        boot_option, image,
        "-serial", "file:" .. paths.serial_log,
        "-d", "int,cpu_reset,guest_errors",
        "-D", paths.qemu_log,
        "-no-reboot", "-no-shutdown",
    })
    print("[INFO] Starting QEMU: " .. command)
    run_command(command)
end

function test_iso()
    package_iso()
    run_qemu("-cdrom", paths.iso.image)
end

function test_elf()
    build()
    run_qemu("-kernel", paths.kernel_bin)
end
