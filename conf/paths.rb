# DO NOT define build system config files here please

class PATHS
    public
    def self.get_current_paths()
        cpaths = paths()

        return cpaths
    end

    private
    def self.paths() {
        linker_script: File.join($ROOT, "conf/conf/linker.ld"),
        grub_cfg: File.join($ROOT, "conf/conf/grub.cfg"),
    } end

    private_class_method :paths
end