local nix_plugins = require("config.nix_plugins")

for _, dir in ipairs(nix_plugins) do
    vim.opt.rtp:append(dir)
end

local dev_plugins = vim.env.NVIM_PLUGIN_DEV
if dev_plugins and #dev_plugins > 0 then
    for dir in vim.gsplit(dev_plugins, ":", { plain = true }) do
        if #dir > 0 then
            vim.opt.rtp:prepend(dir)
        end
    end
end

vim.cmd("runtime! plugin/**/*.lua plugin/**/*.vim")
