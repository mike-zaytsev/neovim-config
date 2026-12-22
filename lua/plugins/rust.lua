local binaries = require "config.binary_paths"

vim.g.rustaceanvim = {
    server = {
        cmd = { binaries.rust_analyzer },
    },
}

return {
    {
        "mrcjkb/rustaceanvim",
        ft = "rust",
    },
}
