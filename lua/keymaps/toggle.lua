return {
    {
        -- toggles the mini.files floating columns explorer rooted at cwd
        -- (last-used state per cwd); a second press or q closes it. Overrides
        -- built-in normal-mode <C-n> (move cursor down one line, maintaining
        -- column) - consciously shadowed
        keys = "<C-n>",
        command = function()
            if require("mini.files").close() == nil then
                require("mini.files").open()
            end
        end,
        opts = { silent = true },
    },
    {
        -- <leader>h is not a built-in mapping; toggles LSP inlay hints
        -- globally, so it has no visible effect in buffers without an LSP
        keys = "<leader>h",
        command = function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
        end,
    },
    {
        -- overrides built-in K (keyword lookup, e.g. :help in help/man buffers)
        -- becomes a no-op in buffers without an attached LSP, losing that lookup
        keys = "K",
        command = vim.lsp.buf.hover,
    },
}
