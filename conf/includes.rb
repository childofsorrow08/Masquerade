class INCLUDES
    public
    def self.include_project_configs()
        cpaths = conf_paths()

        ctools.each do |file|
            require_relative file
        end
    end

    private
    def self.conf_paths() {

    } end

    private_class_method :conf_paths
end