class TARGET
    public

    def self.package()
        isodir = $PATHS[:project][:isodir]
        iso = $PATHS[:project][:iso]

        bootdir = File.join(isodir, "boot")
        grubdir = File.join(bootdir, "grub")

        kernel = $PATHS[:modules][:kernel][:abinary]
        kernel_iso = File.join(bootdir, "kernel.elf")

        grub_cfg = $PATHS[:config_files][:grub][:grub_cfg]
        grub_cfg_iso = File.join(grubdir, "grub.cfg")

        font = $PATHS[:assets][:fonts][:OxProto]
        font_iso = File.join(grubdir, "fonts", "0xProto.pf2")

        grub_changed = !FUNC.check_timestamp(grub_cfg)
        font_changed = !FUNC.check_timestamp(font)

        status = TARGET.build()

        kernel_changed = false
        if status[0] == 1 then
            return status[0]
        elsif status[0] == 0 then
            kernel_changed = true
        end

        if !kernel_changed && !grub_changed && !font_changed && File.file?(iso)
            puts("[INFO] All files for packaging are up to date")
            puts("[INFO] Skipping packaging")
            return 0
        end

        FileUtils.rm_rf(isodir)
        FileUtils.mkdir_p(grubdir)

        if kernel_changed || !File.file?(kernel_iso)
            FileUtils.cp(kernel, kernel_iso)
            puts("[INFO] Copied #{kernel} to #{kernel_iso}")
        end

        if grub_changed || !File.file?(grub_cfg_iso)
            FileUtils.cp(grub_cfg, grub_cfg_iso)
            puts("[INFO] Copied #{grub_cfg} to #{grub_cfg_iso}")
        end

        if font_changed || !File.file?(font_iso)
            FileUtils.mkdir_p(File.dirname(font_iso))
            system($TOOLS[:grub][:mkfont], "-s", "16", "-o", font_iso, font)
            puts("[INFO] Generated GRUB font: #{font_iso}")
        end

        FileUtils.mkdir_p(File.dirname(iso))
        system($TOOLS[:grub][:mkrescue], "-o", iso, isodir)
        puts("[INFO] ISO image generated: #{iso}")

        if grub_changed
            FUNC.create_timestamp(grub_cfg)
        end

        if font_changed
            FUNC.create_timestamp(font)
        end

        return 0
    end
end
