-- CP437 indices, including the VGA control-character pictures.
local cp437 = {
    0x0000, 0x263A, 0x263B, 0x2665, 0x2666, 0x2663, 0x2660, 0x2022,
    0x25D8, 0x25CB, 0x25D9, 0x2642, 0x2640, 0x266A, 0x266B, 0x263C,
    0x25BA, 0x25C4, 0x2195, 0x203C, 0x00B6, 0x00A7, 0x25AC, 0x21A8,
    0x2191, 0x2193, 0x2192, 0x2190, 0x221F, 0x2194, 0x25B2, 0x25BC,
}
for code = 32, 126 do cp437[code + 1] = code end
cp437[128] = 0x2302
local extended = {
    0x00C7, 0x00FC, 0x00E9, 0x00E2, 0x00E4, 0x00E0, 0x00E5, 0x00E7,
    0x00EA, 0x00EB, 0x00E8, 0x00EF, 0x00EE, 0x00EC, 0x00C4, 0x00C5,
    0x00C9, 0x00E6, 0x00C6, 0x00F4, 0x00F6, 0x00F2, 0x00FB, 0x00F9,
    0x00FF, 0x00D6, 0x00DC, 0x00A2, 0x00A3, 0x00A5, 0x20A7, 0x0192,
    0x00E1, 0x00ED, 0x00F3, 0x00FA, 0x00F1, 0x00D1, 0x00AA, 0x00BA,
    0x00BF, 0x2310, 0x00AC, 0x00BD, 0x00BC, 0x00A1, 0x00AB, 0x00BB,
    0x2591, 0x2592, 0x2593, 0x2502, 0x2524, 0x2561, 0x2562, 0x2556,
    0x2555, 0x2563, 0x2551, 0x2557, 0x255D, 0x255C, 0x255B, 0x2510,
    0x2514, 0x2534, 0x252C, 0x251C, 0x2500, 0x253C, 0x255E, 0x255F,
    0x255A, 0x2554, 0x2569, 0x2566, 0x2560, 0x2550, 0x256C, 0x2567,
    0x2568, 0x2564, 0x2565, 0x2559, 0x2558, 0x2552, 0x2553, 0x256B,
    0x256A, 0x2518, 0x250C, 0x2588, 0x2584, 0x258C, 0x2590, 0x2580,
    0x03B1, 0x00DF, 0x0393, 0x03C0, 0x03A3, 0x03C3, 0x00B5, 0x03C4,
    0x03A6, 0x0398, 0x03A9, 0x03B4, 0x221E, 0x03C6, 0x03B5, 0x2229,
    0x2261, 0x00B1, 0x2265, 0x2264, 0x2320, 0x2321, 0x00F7, 0x2248,
    0x00B0, 0x2219, 0x00B7, 0x221A, 0x207F, 0x00B2, 0x25A0, 0x00A0,
}
for i, code in ipairs(extended) do cp437[128 + i] = code end

local function compile_font(source, name)
    local file = assert(io.open(source, "rb"))
    local data = assert(file:read("*a"))
    file:close()

    -- OpenType offsets are zero-based and integers are big-endian.
    local function uint(offset, size)
        assert(offset >= 0 and offset + size <= #data, "Truncated font: " .. source)
        local value = 0
        for i = 1, size do value = value * 256 + data:byte(offset + i) end
        return value
    end
    local function u16(offset) return uint(offset, 2) end
    local function u32(offset) return uint(offset, 4) end
    local tables = {}
    for i = 0, u16(4) - 1 do
        local offset = 12 + i * 16
        tables[data:sub(offset + 1, offset + 4)] = u32(offset + 8)
    end
    local eblc = assert(tables.EBLC, "Missing EBLC: " .. source)
    local ebdt = assert(tables.EBDT, "Missing EBDT: " .. source)
    local cmap = assert(tables.cmap, "Missing cmap: " .. source)
    local mapping
    for i = 0, u16(cmap + 2) - 1 do
        local record = cmap + 4 + i * 8
        local offset = cmap + u32(record + 4)
        if (u16(record) == 0 or (u16(record) == 3 and u16(record + 2) == 1))
            and u16(offset) == 4 then mapping = offset end
    end
    assert(mapping, "Expected Unicode cmap format 4: " .. source)
    local segments = u16(mapping + 6) / 2
    local function glyph_index(code)
        for i = 0, segments - 1 do
            local ending = mapping + 14 + i * 2
            local start = ending + segments * 2 + 2
            if code >= u16(start) and code <= u16(ending) then
                local delta = u16(start + segments * 2)
                local range = start + segments * 4
                if u16(range) == 0 then return (code + delta) % 65536 end
                local glyph = u16(range + u16(range) + (code - u16(start)) * 2)
                return glyph == 0 and 0 or (glyph + delta) % 65536
            end
        end
        return 0
    end

    assert(u32(eblc + 4) == 1, "Expected one bitmap strike: " .. source)
    local strike = eblc + 8
    assert(uint(strike + 46, 1) == 1, "Expected monochrome font: " .. source)
    local entries = eblc + u32(strike)
    local bitmap, width, height, glyph_size
    -- The bundled OTB fonts use constant-size, bit-aligned bitmaps (2/5).
    for i = 0, u32(strike + 8) - 1 do
        local entry = entries + i * 8
        local sub = entries + u32(entry + 4)
        if u16(sub) == 2 and u16(sub + 2) == 5 then
            assert(not bitmap, "Multiple bitmap ranges: " .. source)
            height, width = uint(sub + 12, 1), uint(sub + 13, 1)
            glyph_size = u32(sub + 8)
            assert(width % 8 == 0 and glyph_size == width / 8 * height,
                "Expected byte-aligned fixed-size glyphs: " .. source)
            bitmap = { first = u16(entry), last = u16(entry + 2), offset = ebdt + u32(sub + 4) }
        end
    end
    assert(bitmap, "Unsupported bitmap format: " .. source)
    local prefix = "FONT_" .. name:upper()
    local lines = {
        "; Generated from " .. source:match("[^/\\]+$") .. "; CP437, rows top to bottom, MSB first.",
        prefix .. "_WIDTH = " .. width,
        prefix .. "_HEIGHT = " .. height,
        prefix .. "_GLYPH_COUNT = 256",
        prefix .. "_GLYPH_SIZE = " .. glyph_size,
        "", "align 16", "font_" .. name .. ":",
    }
    for _, code in ipairs(cp437) do
        local glyph = glyph_index(code)
        local bytes = {}
        for i = 0, glyph_size - 1 do
            local value = 0
            if glyph >= bitmap.first and glyph <= bitmap.last then
                value = uint(bitmap.offset + (glyph - bitmap.first) * glyph_size + i, 1)
            end
            bytes[#bytes + 1] = string.format("0x%02X", value)
        end
        lines[#lines + 1] = "    db " .. table.concat(bytes, ", ")
    end
    write_file(paths.kernel.fonts .. "/" .. name .. ".inc", table.concat(lines, "\n") .. "\n")
    print("[INFO] Font compiled: " .. name .. " (" .. width .. "x" .. height .. ")")
end

function compile_fonts()
    mkdir(paths.kernel.fonts)
    local command
    if current_os == "windows_nt" then
        command = "dir /b /a-d " .. shell_quote(paths.assets.fonts .. "\\*.otb")
    else
        command = "find " .. shell_quote(paths.assets.fonts) .. " -maxdepth 1 -type f -name '*.otb'"
    end
    local pipe = assert(io.popen(command))
    local sources = {}
    for source in pipe:lines() do
        if current_os == "windows_nt" then source = paths.assets.fonts .. "\\" .. source end
        sources[#sources + 1] = source
    end
    local ok = pipe:close()
    assert(ok, "Could not list fonts: " .. paths.assets.fonts)
    assert(#sources > 0, "No OTB fonts found: " .. paths.assets.fonts)
    table.sort(sources)
    local names = {}
    for _, source in ipairs(sources) do
        local name = source:match("([^/\\]+)%.otb$"):gsub("[^%w_]", "_")
        assert(not names[name], "Duplicate font name: " .. name)
        names[name] = true
        compile_font(source, name)
    end
end
