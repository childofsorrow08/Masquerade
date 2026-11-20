def current_paths(root)
    paths = paths(root)

    case $BUILD_ARCH
        when "X86"
            paths[:modules][:kernel][:binary] =
                File.join(root, "kernel/build/86/kernel.elf")
        when "X86_64"
            paths[:modules][:kernel][:binary] =
                File.join(root, "kernel/build/64/kernel.elf")
    end

    return paths
end

def paths(root) {
    config_files: {
        path: File.join(root, "conf/path.rb"),
        tools: File.join(root, "conf/tools.rb"),

        target: {
            build: File.join(root, "conf/target/build.rb"),
            package: File.join(root, "conf/target/package.rb")
        },

        func: {
            assemble: File.join(root, "conf/func/assemble.rb")
        },

        helpers: {
            extract_paths: File.join(root, "conf/helpers/include.rb")
        },

        assets: {
            gen_fonts: File.join(root, "conf/assets/gen_fonts.rb")
        },

        grub: {
            grub_cfg: File.join(root, "conf/grub/grub.cfg")
        }
    },

    modules: {
        kernel: {
            build_script: File.join(root, "kernel/build.rb"),

            binary: nil,

            assets: {
                fonts: {
                    OxProto: File.join(root, "kernel/assets/OxProto.inc"),
                },
            },
        },

        mqcic: {
            build_script: File.join(root, "mqcic/build.rb"),
        },
    },

    assets: {
        fonts: {
            OxProto: File.join(root, "assets/fonts/0xProto-Regular.otf"),
        }
    }
} end
