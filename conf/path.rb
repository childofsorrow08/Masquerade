# can't decide whether defining all the paths
# in the project as a single array was
# the best or worst idea ever

def current_paths(root)
    paths = paths(root)

    case $BUILD_ARCH
        when "X86"
            # kernel binary
            paths[:modules][:kernel][:binary] =
                File.join(root, "kernel/build/86/kernel.elf")

            paths[:modules][:kernel][:abinary] =
                File.join(root, "build/86/kernel.elf")

            # iso image and iso image dir
            paths[:project][:iso] =
                File.join(root, "build/86/masquerade.iso")

            paths[:project][:isodir] =
                File.join(root, "build/86/iso")
        when "X86_64"
            # kernel binary
            paths[:modules][:kernel][:binary] =
                File.join(root, "kernel/build/64/kernel.elf")

            paths[:modules][:kernel][:abinary] =
                File.join(root, "build/64/kernel.elf")

            # iso image and iso image dir
            paths[:project][:iso] =
                File.join(root, "build/64/masquerade.iso")

            paths[:project][:isodir] =
                File.join(root, "build/64/iso")
    end

    return paths
end

def paths(root) {
    config_files: {
        path: File.join(root, "conf/path.rb"),
        tools: File.join(root, "conf/tools.rb"),

        target: {
            test: File.join(root, "conf/target/test.rb"),
            build: File.join(root, "conf/target/build.rb"),
            package: File.join(root, "conf/target/package.rb")
        },

        func: {
            assemble: File.join(root, "conf/func/assemble.rb"),
            timestamp: File.join(root, "conf/func/timestamp.rb")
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

    project: {
        build: File.join(root, "build"),

        iso: nil,
        isodir: nil,
    },

    modules: {
        kernel: {
            build_script: File.join(root, "kernel/build.rb"),

            binary: nil,
            abinary: nil,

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
