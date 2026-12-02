return {
  {
    "mhartington/formatter.nvim",
    config = function()
      require("formatter").setup({
        filetype = {
          lua = { require("formatter.filetypes.lua").stylua },
          json = { require("formatter.filetypes.json").prettier },
          yaml = { require("formatter.filetypes.yaml").yamlfmt },
          go = { require("formatter.filetypes.go").gofumpt },
        },
      })
    end,
  },
  {
    "johmsalas/text-case.nvim",
    dependencies = { "nvim-telescope/telescope.nvim" },
    config = function()
      require("textcase").setup({})
      require("telescope").load_extension("textcase")
    end,
    keys = {
      "ga",
      { "ga", "<cmd>TextCaseOpenTelescope<CR>", mode = { "n", "x" }, desc = "Telescope" },
    },
    lazy = false,
  },
  -- {
  --   "lukas-reineke/lsp-format.nvim",
  --   config = function()
  --     require("lsp-format").setup({})
  --   end,
  -- },
}
