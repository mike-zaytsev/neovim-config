local binaries = require "config.binary_paths"

vim.g.rustaceanvim = {
    server = {
        cmd = { binaries.rust_analyzer },
    },
}
