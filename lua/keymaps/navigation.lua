return {
    {
        -- double escape to exit terminal insert
        -- overrides the terminal-mode default (where only <C-\><C-n> exits
        -- terminal mode); buffers without an LSP are unaffected
        mode = "t",
        keys = "<esc><esc>",
        command = [[<C-\><C-n>]],
    },
}
