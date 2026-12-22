local binaries = require "config.binary_paths"

return {
    {
        dir = binaries.blink_dir,
        name = "blink.cmp",
        lazy = false,
        config = function()
            require("blink.cmp").setup({
                fuzzy = {
                    implementation = "rust",
                    prebuilt_binaries = { download = false },
                },
                signature = { enabled = true },
                snippets = { preset = "default" },
                keymap = {
                    preset = "default",
                    ["<C-n>"] = { "select_next", "fallback" },
                    ["<C-p>"] = { "select_prev", "fallback" },
                    ["<C-b>"] = { "scroll_documentation_up", "fallback" },
                    ["<C-f>"] = { "scroll_documentation_down", "fallback" },
                    ["<C-Space>"] = { "show", "fallback" },
                    ["<C-e>"] = { "hide", "fallback" },
                    ["<Tab>"] = { "accept", "snippet_forward", "fallback" },
                    ["<S-Tab>"] = { "snippet_backward", "fallback" },
                },
            })
        end,
    },
}
