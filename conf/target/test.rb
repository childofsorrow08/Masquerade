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

        return status
    end

    def self.testiso()

    end
end
