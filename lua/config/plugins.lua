-- plugin setup, in dependency order; see plugins_init.lua for how the
-- plugins reach the runtimepath
require("plugins.rust")
require("plugins.blink")
require("plugins.debug")
require("plugins.telescope")
require("plugins.mini")
require("plugins.lualine")
require("plugins.lspconfig")
require("plugins.cmake")
require("plugins.typescript")
