class TARGET
    public

    def self.testelf()
        status = KERNEL.build()
        if status != 0 then return status end

        args = [
            "-kernel",
            $PATHS[:modules][:kernel][:binary]
        ]

        puts "[INFO] Starting QEMU"
        status = system($TOOLS[:testing][:qemu], *args)
    end

    def self.testiso()
        status = TARGET.package()
        if status != 0 then return status end

        args = [
            "-cdrom",
            $PATHS[:project][:iso]
        ]

        puts "[INFO] Starting QEMU"
        status = system($TOOLS[:testing][:qemu], *args)
    end
end
