vim.cmd("set expandtab")
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")
vim.cmd("set shiftwidth=4")
vim.cmd("set nu")
vim.cmd("set scrolloff=10")
vim.cmd("set mouse=")
vim.cmd("set autoread")
-- use Neovim's native exrc + :trust mechanism for workspace-local
-- .nvim.lua/.exrc files (trust prompted since 0.9) instead of exrc.nvim
vim.o.exrc = true

vim.cmd("set foldmethod=manual")
vim.cmd("set foldcolumn=1")
vim.cmd("set foldlevelstart=99")

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
