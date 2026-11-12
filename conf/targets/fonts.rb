# CP437 indices, including the VGA control-character pictures.
CP437 = [
    0x0000, 0x263A, 0x263B, 0x2665, 0x2666, 0x2663, 0x2660, 0x2022,
    0x25D8, 0x25CB, 0x25D9, 0x2642, 0x2640, 0x266A, 0x266B, 0x263C,
    0x25BA, 0x25C4, 0x2195, 0x203C, 0x00B6, 0x00A7, 0x25AC, 0x21A8,
    0x2191, 0x2193, 0x2192, 0x2190, 0x221F, 0x2194, 0x25B2, 0x25BC,
] + (32..126).to_a + [0x2302] + [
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
].freeze

def compile_font(source, name)
    data = File.binread(source)
    uint = lambda do |offset, size|
        raise "Truncated font: #{source}" unless offset >= 0 && offset + size <= data.bytesize
        data.byteslice(offset, size).bytes.reduce(0) { |value, byte| value * 256 + byte }
    end
    u16 = ->(offset) { uint.call(offset, 2) }
    u32 = ->(offset) { uint.call(offset, 4) }
    tables = {}
    u16.call(4).times do |i|
        offset = 12 + i * 16
        tables[data.byteslice(offset, 4)] = u32.call(offset + 8)
    end
    eblc = tables.fetch("EBLC") { raise "Missing EBLC: #{source}" }
    ebdt = tables.fetch("EBDT") { raise "Missing EBDT: #{source}" }
    cmap = tables.fetch("cmap") { raise "Missing cmap: #{source}" }
    mapping = nil
    u16.call(cmap + 2).times do |i|
        record = cmap + 4 + i * 8
        offset = cmap + u32.call(record + 4)
        if (u16.call(record) == 0 || (u16.call(record) == 3 && u16.call(record + 2) == 1)) && u16.call(offset) == 4
            mapping = offset
        end
    end
    raise "Expected Unicode cmap format 4: #{source}" unless mapping
    segments = u16.call(mapping + 6) / 2
    glyph_index = lambda do |code|
        result = 0
        segments.times do |i|
            ending = mapping + 14 + i * 2
            start = ending + segments * 2 + 2
            if code >= u16.call(start) && code <= u16.call(ending)
                delta = u16.call(start + segments * 2)
                range = start + segments * 4
                result = if u16.call(range) == 0
                    (code + delta) % 65536
                else
                    glyph = u16.call(range + u16.call(range) + (code - u16.call(start)) * 2)
                    glyph == 0 ? 0 : (glyph + delta) % 65536
                end
                break
            end
        end
        result
    end

    raise "Expected one bitmap strike: #{source}" unless u32.call(eblc + 4) == 1
    strike = eblc + 8
    raise "Expected monochrome font: #{source}" unless uint.call(strike + 46, 1) == 1
    entries = eblc + u32.call(strike)
    bitmap = width = height = glyph_size = nil
    # The bundled OTB fonts use constant-size, bit-aligned bitmaps (2/5).
    u32.call(strike + 8).times do |i|
        entry = entries + i * 8
        sub = entries + u32.call(entry + 4)
        if u16.call(sub) == 2 && u16.call(sub + 2) == 5
            raise "Multiple bitmap ranges: #{source}" if bitmap
            height, width = uint.call(sub + 12, 1), uint.call(sub + 13, 1)
            glyph_size = u32.call(sub + 8)
            unless width % 8 == 0 && glyph_size == width / 8 * height
                raise "Expected byte-aligned fixed-size glyphs: #{source}"
            end
            bitmap = { first: u16.call(entry), last: u16.call(entry + 2), offset: ebdt + u32.call(sub + 4) }
        end
    end
    raise "Unsupported bitmap format: #{source}" unless bitmap
    prefix = "FONT_" + name.upcase
    lines = [
        "; Generated from #{File.basename(source)}; CP437, rows top to bottom, MSB first.",
        "#{prefix}_WIDTH = #{width}",
        "#{prefix}_HEIGHT = #{height}",
        "#{prefix}_GLYPH_COUNT = 256",
        "#{prefix}_GLYPH_SIZE = #{glyph_size}",
        "", "align 16", "font_#{name}:",
    ]
    CP437.each do |code|
        glyph = glyph_index.call(code)
        bytes = Array.new(glyph_size) do |i|
            value = 0
            if glyph >= bitmap[:first] && glyph <= bitmap[:last]
                value = uint.call(bitmap[:offset] + (glyph - bitmap[:first]) * glyph_size + i, 1)
            end
            format("0x%02X", value)
        end
        lines << "    db " + bytes.join(", ")
    end
    write_file(File.join($paths[:kernel][:fonts], name + ".inc"), lines.join("\n") + "\n")
    puts "[INFO] Font compiled: #{name} (#{width}x#{height})"
end

def compile_fonts
    mkdir($paths[:kernel][:fonts])
    sources = Dir.glob(File.join($paths[:assets][:fonts], "*.otb")).select { |source| File.file?(source) }.sort
    raise "No OTB fonts found: #{$paths[:assets][:fonts]}" if sources.empty?
    names = {}
    sources.each do |source|
        name = File.basename(source, ".otb").gsub(/[^A-Za-z0-9_]/, "_")
        raise "Duplicate font name: #{name}" if names[name]
        names[name] = true
        compile_font(source, name)
    end
end
