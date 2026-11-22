class FUNC
    public

    def self.create_timestamp(file_path)
        relative = Pathname.new(file_path).relative_path_from(Pathname.new($ROOT))
        timestamp = File.join($ROOT, "build/timestamp", relative.to_s + ".timestamp")

        FileUtils.mkdir_p(File.dirname(timestamp))
        File.write(timestamp, File.mtime(file_path).to_f.to_s)

        return 0
    end

    def self.check_timestamp(file_path)
        relative = Pathname.new(file_path).relative_path_from(Pathname.new($ROOT))
        timestamp = File.join($ROOT, "build/timestamp", relative.to_s + ".timestamp")

        return false unless File.file?(timestamp)

        saved = File.read(timestamp).to_f
        current = File.mtime(file_path).to_f

        return saved == current
    end
end
