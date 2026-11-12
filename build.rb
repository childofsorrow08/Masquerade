# ------------------------------- #
#              ARGS               #
# ------------------------------- #

$build_target = nil
$build_arch = nil
$build_type = nil

ARGV.each do |argument|
    key, value = argument.split("=", 2)
    next if value.nil?

    case key
        when "TARGET"
            $build_target = value.upcase
        when "ARCH"
            $build_arch = value.upcase
        when "BIN_TYPE"
            $build_type = value.upcase
    end
end

$build_target = "PACKAGE" unless
    %w[BUILD PACKAGE TESTISO TESTELF FONTS].include?($build_target)

$build_arch = "X86" unless $build_arch == "X86_64"
$build_type = "DEBUG" unless $build_type == "RELEASE"

# ------------------------------- #
#            INCLUDES             #
# ------------------------------- #
require_relative "conf/path.rb"
$paths = build_paths(__dir__, $build_arch, $build_type)

require_relative "conf/prerequisites.rb"
require_relative "conf/func/files.rb"
require_relative "conf/func/assemble.rb"
require_relative "conf/func/mkdir.rb"

require_relative "kernel/build.rb"

require_relative "conf/targets/build.rb"
require_relative "conf/targets/package.rb"
require_relative "conf/targets/fonts.rb"
require_relative "conf/targets/test.rb"

begin
    case $build_target
        when "FONTS" then compile_fonts
        when "BUILD" then build
        when "PACKAGE" then package_iso
        when "TESTISO" then test_iso
        when "TESTELF" then test_elf
    end
rescue StandardError => error
    warn "[ERROR] #{error.message}"
    exit 1
end
