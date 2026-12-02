local Utils = require("utils")

local tab_width = 2

vim.opt_local.tabstop = tab_width
vim.opt_local.softtabstop = tab_width
vim.opt_local.shiftwidth = tab_width
vim.opt_local.expandtab = false

vim.opt_local.colorcolumn = "100"

vim.treesitter.start()
vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.wo[0][0].foldmethod = 'expr'

Utils.nnoremap("<leader>f", ":Format<CR>")
