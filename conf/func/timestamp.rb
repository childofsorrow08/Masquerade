class FUNC
    private

    TIMESTAMP_FILE = File.join($ROOT, "build", "timestamp.json")
    private_constant :TIMESTAMP_FILE

    public

    def self.save_timestamp(file_path)
        file_exists = File.exist?(file_path)
        if file_exists == false then return end

        directory = File.dirname(TIMESTAMP_FILE)
        FileUtils.mkdir_p(directory)

        data = {}

        timestamp_exists = File.exist?(TIMESTAMP_FILE)

        if timestamp_exists == true
            content = File.read(TIMESTAMP_FILE)
            data = JSON.parse(content)
        end

        timestamp = File.mtime(file_path).to_i

        data[file_path] = timestamp

        content = JSON.pretty_generate(data)
        File.write(TIMESTAMP_FILE, content)

        return
    end

    # returns true if file needs rebuild.
    # returns false if not
    def self.check_timestamp(file_path)
        timestamp_exists = File.exist?(TIMESTAMP_FILE)
        file_exists = File.exist?(file_path)

        if timestamp_exists == false then return true end
        if file_exists == false then return true end

        content = File.read(TIMESTAMP_FILE)
        data = JSON.parse(content)

        saved_time = data[file_path]

        if saved_time == nil then return true end

        current_time = File.mtime(file_path).to_i

        if saved_time != current_time then return true end

        return false
    end
end