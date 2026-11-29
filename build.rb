# --------------------------------------------- #
#                   IMPORTS                     #
# --------------------------------------------- #

require 'mkmf'
MakeMakefile::Logging.instance_variable_set(:@logfile, File::NULL)

require 'fileutils'
require 'json'

# --------------------------------------------- #
#                 ARGS PARSING                  #
# --------------------------------------------- #

$BUILD_TARGET = "package" unless
    ARGV.find { |arg| arg =~ /^target=(.*)/i } && ($BUILD_TARGET = $1.downcase)

$BUILD_ARCH = "x86_64" unless
    ARGV.find { |arg| arg =~ /^arch=(.*)/i } && ($BUILD_ARCH = $1.downcase)

raise "[ERROR] Wrong target: #{$BUILD_TARGET}" unless
    %w[build package testiso testelf clear
        buildkernel].include?($BUILD_TARGET)

raise "[ERROR] Wrong arch: #{$BUILD_ARCH}" unless
    %w[x86 x86_64].include?($BUILD_ARCH)

# --------------------------------------------- #
#          TOOLS AND PATHS MANAGING             #
# --------------------------------------------- #

$ROOT = __dir__

require_relative "conf/paths.rb"
$PATHS = PATHS.get_current_paths()

require_relative "conf/tools.rb"
$TOOLS = TOOLS.get_current_tools()

require_relative "conf/includes.rb"
INCLUDES.include_project_configs()

# --------------------------------------------- #
#                 TARGET CALL                   #
# --------------------------------------------- #

case $BUILD_TARGET
    when "build"
        TARGET.build()
    when "package"
        TARGET.build() # todo: target package
    when "testiso"

    when "testelf"

    when "clear"

    when "buildkernel"
end