-- lua/keybinds.lua
local utils = require("utils")

local nnoremap = utils.nnoremap
local nmap = utils.nmap
local tnoremap = utils.tnoremap
-- local vnoremap = Utils.vnoremap
-- local xnoremap = Utils.xnoremap
-- local inoremap = Utils.inoremap

nnoremap("<Up>", "<NOP>")
nnoremap("<Down>", "<NOP>")
nnoremap("<Left>", "<NOP>")
nnoremap("<Right>", "<NOP>")

nnoremap("<C-j>", "<C-w>j")
nnoremap("<C-k>", "<C-w>k")
nnoremap("<C-h>", "<C-w>h")
nnoremap("<C-l>", "<C-w>l")

nnoremap("j", "gj")
nnoremap("k", "gk")

nnoremap("<Left>", ":bprev<CR>")
nnoremap("<Right>", ":bnext<CR>")

nnoremap("<C-Space>", "za")

nmap("<C-h>", "<cmd>TmuxNavigateLeft<cr>")
nmap("<C-j>", "<cmd>TmuxNavigateDown<cr>")
nmap("<C-k>", "<cmd>TmuxNavigateUp<cr>")
nmap("<C-l>", "<cmd>TmuxNavigateRight<cr>")
nnoremap("<C-\\>", "<cmd>TmuxNavigatePrevious<cr>")

tnoremap("<C-h>", "<cmd>TmuxNavigateLeft<cr>")
tnoremap("<C-j>", "<cmd>TmuxNavigateDown<cr>")
tnoremap("<C-k>", "<cmd>TmuxNavigateUp<cr>")
tnoremap("<C-l>", "<cmd>TmuxNavigateRight<cr>")

nnoremap("<leader>f", "<cmd>lua vim.lsp.buf.format()<cr>")
nnoremap("<leader>bd", ":bp|bd #<CR>")

tnoremap("<Esc>", "<C-\\><C-n>")

nnoremap("gD", "<cmd>lua vim.lsp.buf.declaration()<CR>")
nnoremap("gd", "<cmd>lua vim.lsp.buf.definition()<CR>")

-- Quick actions
nnoremap("<leader>w", ":w<CR>")
nnoremap("<leader>q", ":q<CR>")
nnoremap("<Esc><Esc>", ":nohlsearch<CR>")

-- Buffer management
nnoremap("<Tab>", ":bnext<CR>")
nnoremap("<S-Tab>", ":bprev<CR>")
nnoremap("<leader>bo", ":%bd|e#|bd#<CR>")

-- Window splits
nnoremap("<leader>sv", ":vsplit<CR>")
nnoremap("<leader>sh", ":split<CR>")
nnoremap("<leader>se", "<C-w>=")
nnoremap("<leader>sx", ":close<CR>")

-- Diagnostics
nnoremap("]d", vim.diagnostic.goto_next)
nnoremap("[d", vim.diagnostic.goto_prev)
nnoremap("<leader>e", vim.diagnostic.open_float)

-- Move lines
nnoremap("<leader>j", ":m .+1<CR>==")
nnoremap("<leader>k", ":m .-2<CR>==")
vim.keymap.set("v", "<leader>j", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "<leader>k", ":m '<-2<CR>gv=gv")

-- Center after movement
nnoremap("n", "nzzzv")
nnoremap("N", "Nzzzv")
nnoremap("<C-d>", "<C-d>zz")
nnoremap("<C-u>", "<C-u>zz")

-- UFO folds
vim.keymap.set("n", "zR", function() require("ufo").openAllFolds() end)
vim.keymap.set("n", "zM", function() require("ufo").closeAllFolds() end)
vim.keymap.set("n", "zK", function() require("ufo").peekFoldedLinesUnderCursor() end, { desc = "Peek fold" })

-- Terminal
nnoremap("<leader>T", ":terminal<CR>")

-- Workaround for VSCode stupidity
if vim.env.TERM_PROGRAM == "vscode" then
  local shifted_digits = {
    ["<S-1>"] = '!',
    ["<S-2>"] = '@',
    ["<S-3>"] = '#',
    ["<S-4>"] = '$',
    ["<S-5>"] = '%',
    ["<S-6>"] = '&',
    ["<S-7>"] = '/',
    ["<S-8>"] = '(',
    ["<S-9>"] = ')',
    ["<S-0>"] = '=',
  }

  for lhs, rhs in pairs(shifted_digits) do
    vim.keymap.set({ "n", "x", "i" }, lhs, rhs, {
      noremap = true,
      silent = true,
    })

    vim.keymap.set("c", lhs, function()
      return rhs
    end, {
      expr = true,
      noremap = true,
    })
  end
end
