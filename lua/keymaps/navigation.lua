return {
    {
        -- double escape to exit terminal insert
        -- overrides the terminal-mode default (where only <C-\><C-n> exits
        -- terminal mode); buffers without an LSP are unaffected
        mode = "t",
        keys = "<esc><esc>",
        command = [[<C-\><C-n>]],
    },
    {
        -- escape to disable search result highlighting
        -- overrides <esc>'s default normal-mode cancel/beep semantics by always
        -- running :noh, even when no search highlighting or LSP is active
        keys = "<esc>",
        command = ":noh<CR>",
        opts = { silent = true },
    },
    {
        -- overrides built-in gd (go to local declaration / keyword lookup)
        -- becomes a no-op in buffers without an attached LSP, with no fallback
        keys = "gd",
        command = vim.lsp.buf.definition,
    },
    {
        -- overrides built-in gD (go to global declaration / keyword lookup)
        -- becomes a no-op in buffers without an attached LSP, with no fallback
        keys = "gD",
        command = vim.lsp.buf.declaration,
    },
}
