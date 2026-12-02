-- local Utils = require('../../utils')

vim.bo.textwidth = 72
vim.wo.colorcolumn = "+0"

vim.opt_local.spell = true

vim.treesitter.start()
vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.wo[0][0].foldmethod = 'expr'
