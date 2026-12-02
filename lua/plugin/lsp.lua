return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "lukas-reineke/lsp-format.nvim",
    },
    config = function()
      local capabilities =
        require("cmp_nvim_lsp").default_capabilities(vim.lsp.protocol.make_client_capabilities())

      local lsp_list = {
        "bashls",
        "clangd",
        "cmake",
        "cssls",
        "dockerls",
        "eslint",
        "golangci_lint_ls",
        "gopls",
        "groovyls",
        "html",
        "jedi_language_server",
        "jsonls",
        "lua_ls",
        "nginx_language_server",
        "tailwindcss",
        "taplo",
        "vimls",
      }
      for _, lsp in pairs(lsp_list) do
        if lsp == "jsonls" then
          capabilities.textDocument.completion.completionItem.snippetSupport = true
          vim.lsp.config[lsp] = {
            capabilities = capabilities,
            settings = nil,
          }
        else
          vim.lsp.config[lsp] = {
            capabilities = capabilities,
            settings = {
              Lua = {
                diagnostics = {
                  globals = { "vim" },
                },
              },
              gopls = {
                gofumpt = true,
              },
            },
          }
        end
      end
    end,
  },
  {
    "SmiteshP/nvim-navic",
    config = function()
      local navic = require("nvim-navic")
      navic.setup({
        icons = {
          File = " ",
          Module = " ",
          Namespace = " ",
          Package = " ",
          Class = " ",
          Method = " ",
          Property = " ",
          Field = " ",
          Constructor = " ",
          Enum = " ",
          Interface = " ",
          Function = " ",
          Variable = " ",
          Constant = " ",
          String = " ",
          Number = " ",
          Boolean = " ",
          Array = " ",
          Object = " ",
          Key = " ",
          Null = " ",
          EnumMember = " ",
          Struct = " ",
          Event = " ",
          Operator = " ",
          TypeParameter = " ",
        },
        lsp = {
          auto_attach = true,
          preference = { "lua_ls", "gopls", "clangd", "jsonls", "cssls", "html" },
        },
        highlight = true,
        separator = "  ",
        depth_limit = 6,
        depth_limit_indicator = "…",
        safe_output = true,
        lazy_update_context = false,
        click = false,
        format_text = function(text)
          return text
        end,
      })
    end,
  },
  {
    "nvimdev/lspsaga.nvim",
    config = function()
      require("lspsaga").setup({
        symbol_in_winbar = {
          enable = false,
        },
        lightbulb = {
          enable = false,
        },
        rename = {
          in_select = false,
        },
      })
      vim.api.nvim_set_keymap("n", "Ã", "<cmd>Lspsaga code_action<cr>", { noremap = true })
      vim.api.nvim_set_keymap("n", "gh", "<cmd>Lspsaga hover_doc<cr>", { noremap = true })
      vim.api.nvim_set_keymap(
        "n",
        "Ø",
        "<cmd>Lspsaga diagnostic_jump_next<cr>",
        { noremap = true }
      )
      vim.api.nvim_set_keymap("n", "<leader>lf", "<cmd>Lspsaga finder<cr>", { noremap = true })
      vim.api.nvim_set_keymap("n", "<F2>", "<cmd>Lspsaga rename<cr>", { noremap = true })
    end,
    dependencies = {
      "nvim-treesitter/nvim-treesitter", -- optional
      "nvim-tree/nvim-web-devicons", -- optional
    },
  },
}
