require "rbconfig"

$current_os = case RbConfig::CONFIG["host_os"]
    when /mswin|mingw/ then "windows_nt"
    when /linux/ then "linux"
    else abort "[ERROR] Unsupported operating system"
end

require_relative "project.rb"
require_relative "tools.rb"

puts "[INFO] Current target: #{$build_target}"
puts "[INFO] Current binary type: #{$build_type}"
puts "[INFO] Current binary architecture: #{$build_arch}"
puts "[INFO] Current OS: #{$current_os}"

$build_metadata = {
    build_time: Time.now.strftime("%Y-%m-%d %H:%M:%S"),
    assembler: "Fasm #{$tools[:fasm][:version]}",
    ruby: "Ruby #{RUBY_VERSION}",
    kernel_ver: "Kernel version: #{$project[:modules][:kernel][:version]}",
    arch: $build_arch,
}
