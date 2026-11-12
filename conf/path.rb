def build_paths(root, arch, build_type)
    variant = arch.downcase + "-" + build_type.downcase

    {
        root: root,
        build_dir: root + "/build",
        kernel_bin: root + "/build/kernel.elf",
        qemu_log: root + "/qemu.log",
        serial_log: root + "/serial.log",

        config: {
            prerequisites: root + "/conf/prerequisites.rb",
            project: root + "/conf/project.rb",
            tools: root + "/conf/tools.rb",
            files: root + "/conf/func/files.rb",
            assemble: root + "/conf/func/assemble.rb",
            mkdir: root + "/conf/func/mkdir.rb",
            build: root + "/conf/targets/build.rb",
            package: root + "/conf/targets/package.rb",
            fonts: root + "/conf/targets/fonts.rb",
            test: root + "/conf/targets/test.rb",
        },

        kernel: {
            root: root + "/kernel",
            build_script: root + "/kernel/build.rb",

            source: root + "/kernel/src/boot.asm",
            fonts: root + "/kernel/src/resources/fonts",

            variants: {
                X86: {
                    DEBUG: {
                        build_dir: root + "/kernel/build/x86bin-debug",
                        binary: root + "/kernel/build/x86bin-debug/kernel.elf",
                    },
                    RELEASE: {
                        build_dir: root + "/kernel/build/x86bin-release",
                        binary: root + "/kernel/build/x86bin-release/kernel.elf",
                    },
                },
                X86_64: {
                    DEBUG: {
                        build_dir: root + "/kernel/build/x86_64bin-debug",
                        binary: root + "/kernel/build/x86_64bin-debug/kernel.elf",
                    },
                    RELEASE: {
                        build_dir: root + "/kernel/build/x86_64bin-release",
                        binary: root + "/kernel/build/x86_64bin-release/kernel.elf",
                    },
                },
            },
        },

        assets: {
            fonts: root + "/assets/fonts",
        },

        iso: {
            root: root + "/build/iso/" + variant,
            grub_dir: root + "/build/iso/" + variant + "/boot/grub",
            kernel: root + "/build/iso/" + variant + "/boot/kernel.elf",
            grub_config: root + "/build/iso/" + variant + "/boot/grub/grub.cfg",
            grub_source: root + "/conf/grub/grub.cfg",
            image: root + "/build/masquerade-" + variant + ".iso",
        },

        tools: {
            fasm_source: root + "/tools/fasm",

            fasm: {
                linux: {
                    x86: root + "/tools/fasm-bin/linux-x86",
                    x86_64: root + "/tools/fasm-bin/linux-x86_64",
                },

                windows: {
                    x86_64: root + "/tools/fasm-bin/windows.exe"
                },
            },

        },
    }
end
