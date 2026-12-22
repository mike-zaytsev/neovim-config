local files = { "autoformat", "cmake", "debug", "menu", "navigation", "toggle" }

for _, filename in ipairs(files) do
    for _, mapping in ipairs(require("keymaps." .. filename)) do
        local mode = mapping.mode or "n"
        local opts = mapping.opts or {}
        vim.keymap.set(mode, mapping.keys, mapping.command, opts)
    end
end
