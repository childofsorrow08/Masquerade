require "fileutils"

# Pass arguments directly so paths with spaces work on both platforms.
def run_command(executable, arguments = [])
    raise "Command failed: #{([executable] + arguments).inspect}" unless system(executable, *arguments)
end

def write_file(path, data)
    File.binwrite(path, data)
end

def copy_file(source, destination)
    FileUtils.cp(source, destination)
end
