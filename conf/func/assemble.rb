def assemble(source, output, flags = [])
    binaries = $tools[:fasm][:binaries]
    bin = $current_os == "windows_nt" ? binaries[:windows][:x86_64] : binaries[:linux][:x86_64]
    arguments = ["-dARCH=#{$build_arch}", "-dBIN_TYPE=#{$build_type}", source, output] + flags

    puts "[INFO] Assembling: #{([bin] + arguments).inspect}"
    run_command(bin, arguments)
end
