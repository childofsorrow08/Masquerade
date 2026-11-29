class INCLUDES
    public
    def self.include_project_configs()
        cpaths = conf_paths()

        cpaths[:conf].each_value do |file|
            puts("[INFO] Including: #{file}")
            require_relative file
        end
    end

    private
    def self.conf_paths() {
        conf: {
            target_build: "target/build.rb",

            func_compile: "func/compile.rb",
            func_timestamp: "func/timestamp.rb",

            module_kernel: "../kernel/build.rb",
        }
    } end

    private_class_method :conf_paths
end