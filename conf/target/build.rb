class TARGET
    public

    def self.build()
        returned_status = [0]
        FileUtils.mkdir_p($PATHS[:project][:build])

        puts("[INFO] Building kernel")
        status = KERNEL.build()
        if (status == 0) then
            kernel_build = $PATHS[:modules][:kernel][:binary]
            kernel_output = $PATHS[:modules][:kernel][:abinary]
            FileUtils.mkdir_p(File.dirname(kernel_output))
            FileUtils.cp(kernel_build, kernel_output)
        elsif (status == 2)
            # just doing nothing
            # cuz kernel is up-to-date
            returned_status[0] = 2
        else
            puts("[WARNING] Kernel building failed")
            puts("[WARNING] Skipping kernel copying")
        end

        return returned_status
    end
end
