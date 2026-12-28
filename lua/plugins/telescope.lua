require("telescope").setup({
    extensions = {
        ["ui-select"] = {
            require("telescope.themes").get_dropdown({}),
        },
        file_browser = {
            hidden = true,
        },
    },
    defaults = {
        preview = {
            treesitter = false,
        },
    },
})
require("telescope").load_extension("ui-select")
require("telescope").load_extension("file_browser")
