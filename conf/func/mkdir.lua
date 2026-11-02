function mkdir(path)
    if current_os == "linux" then
        os.execute('mkdir -p "' .. path .. '"')
    elseif current_os == "windows" then
        os.execute('mkdir "' .. path .. '" 2>nul')
    end
end
