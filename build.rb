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

$BUILD_TARGET = ARGV.find { |arg| arg =~ /^target=(.*)/i }
if $BUILD_TARGET
    $BUILD_TARGET = $1.downcase

    unless %w[build package testiso testelf clear].include?($BUILD_TARGET)
        puts("[WARN] Unknown target '#{$BUILD_TARGET}', using default: package")
        $BUILD_TARGET = "package"
    end
else
    $BUILD_TARGET = "package"
end

$BUILD_ARCH = ARGV.find { |arg| arg =~ /^arch=(.*)/i }
if $BUILD_ARCH
    $BUILD_ARCH = $1.downcase

    unless %w[x86 x86_64].include?($BUILD_ARCH)
        puts("[WARN] Unknown architecture '#{$BUILD_ARCH}', using default: x86_64")
        $BUILD_ARCH = "x86_64"
    end
else
    $BUILD_ARCH = "x86_64"
end
    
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
        
end