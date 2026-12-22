return {
    {
        -- overrides built-in normal-mode <C-n> (move cursor down one line,
        -- maintaining column) with the file explorer toggle; no LSP is needed
        keys = "<C-n>",
        command = ":NvimTreeToggle<CR>",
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
