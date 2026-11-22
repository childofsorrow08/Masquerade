# ------------------------------- #
#          Prerequisites          #
# ------------------------------- #
require 'fileutils'
require 'pathname'
require 'rbconfig'
require 'mkmf'

# disabling mkmf.log
MakeMakefile::Logging.instance_variable_set(:@logfile, File::NULL)

current_os = case RbConfig::CONFIG['host_os']
                when /mswin|msys|mingw|cygwin|bccwin|wince|emc/
                    "windows"
                when /linux/
                    "linux"
                else
                    raise "[ERROR] Use windows or linux, your os not supported"
                end

# ------------------------------- #
#              ARGS               #
# ------------------------------- #
$BUILD_TARGET = nil
$BUILD_ARCH = nil
$BUILD_TYPE = nil

ARGV.each do |argument|
    key, value = argument.split("=", 2)
    next if value.nil?

    case key
        when "TARGET" then $BUILD_TARGET = value.upcase
        when "ARCH" then $BUILD_ARCH = value.upcase
        when "BIN_TYPE" then $BUILD_TYPE = value.upcase
    end
end

$BUILD_TARGET = "PACKAGE" unless
    %w[BUILD PACKAGE TESTISO TESTELF
    BUILD_MQCIC BUILD_KERNEL].include?($BUILD_TARGET)

$BUILD_ARCH = "X86" unless
    %w[X86 X86_64].include?($BUILD_ARCH)

$BUILD_TYPE = "DEBUG" unless
    %w[DEBUG RELEASE].include?($BUILD_TYPE)

# ------------------------------- #
#          DEBUG PRINTING         #
# ------------------------------- #

puts <<~INFO
    Current OS: #{current_os}
    Build target: #{$BUILD_TARGET}
    Build arch: #{$BUILD_ARCH}
    Build type: #{$BUILD_TYPE}
INFO

# ------------------------------- #
#         CONFIGURATION           #
# ------------------------------- #
require_relative "conf/path.rb"
$PATHS = current_paths(__dir__)

require_relative "conf/helpers/include.rb"
HELPERS.include_build_configs()

$TOOLS = current_tools()

$ROOT = __dir__
# ------------------------------- #
#            BUILDING             #
# ------------------------------- #
case $BUILD_TARGET
    when "BUILD" then TARGET.build()
    when "PACKAGE" then TARGET.package()

    when "TESTISO" then TARGET.testiso()
    when "TESTELF" then TARGET.testelf()

    when "BUILD_KERNEL" then KERNEL.build()
    when "BUILD_MQCIC" then MQCIC.build()
end
