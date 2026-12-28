-- replaces lazy.nvim: wires nix-provisioned plugins onto the runtimepath and
-- sources their plugin/ scripts, so that setup calls in config/plugins.lua act
-- on fully initialized plugins (mirroring the ordering lazy.nvim used to provide)
local nix_plugins = require("config.nix_plugins")

for _, dir in ipairs(nix_plugins) do
    vim.opt.rtp:append(dir)
end

-- local development checkouts shadowing store-provided plugins:
-- set NVIM_PLUGIN_DEV to a colon-separated list of plugin root directories
local dev_plugins = vim.env.NVIM_PLUGIN_DEV
if dev_plugins and #dev_plugins > 0 then
    for dir in vim.gsplit(dev_plugins, ":", { plain = true }) do
        if #dir > 0 then
            vim.opt.rtp:prepend(dir)
        end
    end
end

vim.cmd("runtime! plugin/**/*.lua plugin/**/*.vim")
