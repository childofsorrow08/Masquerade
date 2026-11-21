class TARGET
    private

    def self.run_qemu(type, *args)
        serial_log = File.join($ROOT, "kernel/serial_#{type}.txt")
        debug_log  = File.join($ROOT, "kernel/log_#{type}.txt")

        FileUtils.mkdir_p(File.dirname(serial_log))

        args += [
            "-serial", "file:#{serial_log}",
            "-D", debug_log,
            "-d", "guest_errors,unimp",
            "-monitor", "none"
        ]

        puts "[INFO] Starting QEMU"
        system($TOOLS[:testing][:qemu], *args)
    end

    private_class_method :run_qemu
    public

    def self.testelf()
        status = KERNEL.build()
        if status != 0 then return status end

        args = [
            "-kernel",
            $PATHS[:modules][:kernel][:binary]
        ]

        run_qemu("elf", *args)
    end

    def self.testiso()
        status = TARGET.package()
        if status != 0 then return status end

        args = [
            "-cdrom",
            $PATHS[:project][:iso]
        ]

        run_qemu("iso", *args)
    end
end
