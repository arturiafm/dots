local options = require("mp.options")
 
local opt = {
    enabled = true,
}

options.read_options(opt, "skip")

local function is_op_or_ed(title)
    title = title:lower()
 
    for token in title:gmatch("%w+") do
        local word = token:gsub("%d+$", "")

        if word == "opening" then return true end
        if word == "ending" then return true end
    end

    return false
end
 
local function on_chapter(_, index)
    if not opt.enabled or not index or index < 0 then return end
 
    local chapters = mp.get_property_native("chapter-list")
    local current = chapters and chapters[index + 1]

    if not current or skipped[index] then return end

    if is_op_or_ed(current.title) then
        skipped[index] = true

        mp.commandv("add", "chapter", "1")
        mp.osd_message("skipped " .. current.title)
    end
end
 
mp.register_event("start-file", function() skipped = {} end)
mp.observe_property("chapter", "number", on_chapter)
