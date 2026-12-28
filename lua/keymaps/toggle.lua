return {
    {
        keys = "<C-n>",
        command = function()
            if require("mini.files").close() == nil then
                require("mini.files").open()
            end
        end,
        opts = { silent = true },
    },
    {
        keys = "<leader>h",
        command = function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
        end,
    },
    {
        keys = "<leader>k",
        command = vim.lsp.buf.hover,
    },
}
