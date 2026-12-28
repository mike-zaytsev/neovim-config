-- mini.pick provides the picker engine and, after setup, also registers
-- itself as the vim.ui.select implementation (used by SelectTheme, cmake
-- variant prompts, and everything else going through vim.ui.select)
require("mini.pick").setup()
require("mini.files").setup()
