class TARGET
    public

    def self.package()
        status = TARGET.build()
        if status != 0 then return status end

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

        FileUtils.rm_rf(isodir)
        FileUtils.mkdir_p(grubdir)

        FileUtils.cp(kernel, kernel_iso)
        puts("[INFO] Copied #{kernel} to #{kernel_iso}")

        FileUtils.cp(grub_cfg, grub_cfg_iso)
        puts("[INFO] Copied #{grub_cfg} to #{grub_cfg_iso}")

        FileUtils.mkdir_p(File.dirname(font_iso))
        system($TOOLS[:grub][:mkfont], "-s", "16", "-o", font_iso, font)
        puts("[INFO] Generated GRUB font: #{font_iso}")

        FileUtils.mkdir_p(File.dirname(iso))
        system($TOOLS[:grub][:mkrescue], "-o", iso, isodir)
        puts("[INFO] ISO image generated: #{iso}")

        return 0
    end
end
