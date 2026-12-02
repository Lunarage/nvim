if IS_WINDOWS then
  vim.cmd("language en_US")
end
local tab_width = 2

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.showmatch = true
vim.opt.ignorecase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

vim.opt.tabstop = tab_width
vim.opt.softtabstop = tab_width
vim.opt.shiftwidth = tab_width
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smarttab = true

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.wildmode = "longest,list,full"
vim.opt.wildmenu = true

vim.opt.foldlevel = 99

vim.opt.wrap = false

vim.opt.clipboard = "unnamedplus"

vim.opt.list = true

vim.opt.autoread = true

vim.opt.updatetime = 500

vim.opt.scrolloff = 20

local space = "·"
vim.opt.listchars:append({
  space = space,
  multispace = space,
  lead = space,
  leadmultispace = space,
  trail = space,
  nbsp = "●︎",
  tab = "▏ ",
  extends = "›",
  precedes = "‹",
})
vim.opt.fillchars:append({
  foldopen = '󰅂',
  foldclose = '󰅀',
})

vim.api.nvim_create_autocmd("TermOpen", {
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
  end,
  desc = "Disable line numbers for terminal"
  }
)
