class TARGET
    public

    def self.build()
        FileUtils.mkdir_p($PATHS[:project][:build])

        puts("[INFO] Building kernel")
        status = KERNEL.build()
        if (status == 0) then
            kernel_build = $PATHS[:modules][:kernel][:binary]
            kernel_output = $PATHS[:modules][:kernel][:abinary]
            FileUtils.mkdir_p(File.dirname(kernel_output))
            FileUtils.cp(kernel_build, kernel_output)
        else
            puts("[WARNING] Kernel building failed")
            puts("[WARNING] Skipping kernel copying")
        end

        return 0
    end
end
