class HELPERS
    def self.include_build_configs
        for file in extract_paths($PATHS[:config_files])
            if file.end_with?(".rb") then
                puts "[INFO] Including: " + file
                require_relative file
            end
        end

        for file in extract_paths($PATHS[:modules])
            if file.end_with?(".rb") then
                puts "[INFO] Including: " + file
                require_relative file
            end
        end
    end

    def self.extract_paths(hash)
        hash.values.flat_map { |v| v.is_a?(Hash) ? extract_paths(v) : v }
    end

    private_class_method :extract_paths
end
