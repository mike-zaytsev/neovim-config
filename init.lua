require("config.lazy")

if vim.env.NVIM_ORIG_XDG_CONFIG_HOME and #vim.env.NVIM_ORIG_XDG_CONFIG_HOME > 0 then
    vim.env.XDG_CONFIG_HOME = vim.env.NVIM_ORIG_XDG_CONFIG_HOME
else
    vim.env.XDG_CONFIG_HOME = nil
end

require("config.themes")
require("keymaps.setup")
require("config.treesitter")
require("config.folding")

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "tex", "markdown" },
    callback = function()
        vim.cmd("set tw=100")
    end,
})
