class TARGET
    public

    def self.package()
        TARGET.build()

        FileUtils.mkdir_p($PATHS[:project][:isodir])

    end
end
