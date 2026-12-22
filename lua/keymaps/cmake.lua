-- Encoded modified function keycodes used below:
--   <F17> = Shift+F5  (build)
--   <F19> = Shift+F7  (not currently mapped here)
--   <F29> = Ctrl+F5   (debug)
-- These mappings depend on the terminal emitting modified-function-key escape
-- sequences (e.g. xterm modifyOtherKeys or images with proper terminfo);
-- plain xterm/gnome-terminal/SSH sessions often do not, so the mapping
-- silently does not exist there. Alternatives are the kitty keyboard protocol
-- or CSI-u encoding in a compatible terminal/Neovim.
return {
    {
        -- ctrl + F5
        keys = "<F29>",
        command = ":CMakeDebug<CR>",
        opts = { silent = true },
    },
    {
        keys = "<F17>",
        command = ":CMakeBuild<CR>",
        opts = { silent = true },
    },
    {
        keys = "<F6>",
        command = ":CMakeRun<CR>",
        opts = { silent = true },
    },
}
