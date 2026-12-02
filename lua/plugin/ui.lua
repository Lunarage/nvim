return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope-fzf-writer.nvim",
      "LinArcX/telescope-command-palette.nvim",
    },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>" },
      { "<leader>fg", "<cmd>Telescope live_grep glob_pattern=!node_modules/**/*<cr>" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>" },
      { "<leader>fr", "<cmd>Telescope lsp_references<cr>" },
      { "<leader>pp", "<cmd>Telescope command_palette<cr>" },
      { "gd", "<cmd>Telescope lsp_implementations<cr>" },
      { "gD", "<cmd>Telescope lsp_definitions<cr>" },
      { "z=", "<cmd>Telescope spell_suggest<cr>" },
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        extensions = {
          command_palette = {
            {
              "LSP",
              { "References (<leader>fr)", "Telescope lsp_references" },
              { "Implementations (gd)", "Telescope lsp_implementations" },
              { "Definitions (gD)", "Telescope lsp_definitions" },
              { "Hover doc (gh)", ":Lspsaga hover_doc" },
              { "Code action", ":Lspsaga code_action" },
              { "Rename (F2)", ":Lspsaga rename" },
              { "Finder (<leader>lf)", ":Lspsaga finder" },
              { "Outline", ":Lspsaga outline" },
              { "Incoming calls", ":Lspsaga incoming_calls" },
              { "Outgoing calls", ":Lspsaga outgoing_calls" },
            },
            {
              "Git",
              { "Stage hunk (<leader>hs)", ":Gitsigns stage_hunk" },
              { "Reset hunk (<leader>hr)", ":Gitsigns reset_hunk" },
              { "Preview hunk (<leader>hp)", ":Gitsigns preview_hunk" },
              { "Blame line (<leader>hb)", ":Gitsigns blame_line" },
              { "Toggle line blame (<leader>tb)", ":Gitsigns toggle_current_line_blame" },
              { "Toggle deleted (<leader>td)", ":Gitsigns toggle_deleted" },
              { "Toggle word diff (<leader>tw)", ":Gitsigns toggle_word_diff" },
              { "Diff this (<leader>hd)", ":Gitsigns diffthis" },
              { "Neogit status", ":Neogit" },
              { "Fugitive status", ":Git" },
              { "Fugitive blame", ":Git blame" },
              { "Fugitive log", ":Git log --oneline" },
            },
            {
              "Testing",
              { "Run nearest test (<leader>tt)", ":lua require('neotest').run.run()" },
              { "Run file tests", ":lua require('neotest').run.run(vim.fn.expand('%'))" },
              { "Debug test (F5)", ":lua require('neotest').run.run({strategy = 'dap'})" },
              { "Test summary", ":lua require('neotest').summary.toggle()" },
              { "Test output panel", ":lua require('neotest').output_panel.toggle()" },
              { "Stop test", ":lua require('neotest').run.stop()" },
            },
            {
              "Diagnostics",
              { "Trouble diagnostics (<leader>xX)", ":Trouble diagnostics toggle" },
              { "Buffer diagnostics (<leader>xx)", ":Trouble diagnostics toggle filter.buf=0" },
              { "Quickfix list (<leader>xQ)", ":Trouble qflist toggle" },
              { "Location list (<leader>xL)", ":Trouble loclist toggle" },
            },
            {
              "Tree",
              { "Toggle NvimTree (<leader>n)", ":NvimTreeToggle" },
              { "Find file in tree (<leader>N)", ":NvimTreeFindFile" },
              { "Collapse tree", ":NvimTreeCollapse" },
              { "Refresh tree", ":NvimTreeRefresh" },
            },
            {
              "Format",
              { "Format buffer (<leader>f)", ":lua vim.lsp.buf.format()" },
              { "Text case (ga)", ":TextCaseOpenTelescope", 1 },
              { "Generate docs (DoGe)", ":DogeGenerate" },
            },
            {
              "File",
              { "entire selection (C-a)", ':call feedkeys("GVgg")' },
              { "save current file (C-s)", ":w" },
              { "save all files (C-A-s)", ":wa" },
              { "quit (C-q)", ":qa" },
              {
                "file browser (C-i)",
                ":lua require'telescope'.extensions.file_browser.file_browser()",
                1,
              },
              { "search word (A-w)", ":lua require('telescope.builtin').live_grep()", 1 },
              { "git files (A-f)", ":lua require('telescope.builtin').git_files()", 1 },
              { "files (C-f)", ":lua require('telescope.builtin').find_files()", 1 },
            },
            {
              "Help",
              { "tips", ":help tips" },
              { "cheatsheet", ":help index" },
              { "tutorial", ":help tutor" },
              { "summary", ":help summary" },
              { "quick reference", ":help quickref" },
              { "search help(F1)", ":lua require('telescope.builtin').help_tags()", 1 },
            },
            {
              "Vim",
              { "reload vimrc", ":source $MYVIMRC" },
              { "check health", ":checkhealth" },
              { "jumps (Alt-j)", ":lua require('telescope.builtin').jumplist()" },
              { "commands", ":lua require('telescope.builtin').commands()" },
              { "command history", ":lua require('telescope.builtin').command_history()" },
              { "registers (A-e)", ":lua require('telescope.builtin').registers()" },
              { "colorscheme", ":lua require('telescope.builtin').colorscheme()", 1 },
              { "vim options", ":lua require('telescope.builtin').vim_options()" },
              { "keymaps", ":lua require('telescope.builtin').keymaps()" },
              { "buffers", ":Telescope buffers" },
              { "search history (C-h)", ":lua require('telescope.builtin').search_history()" },
              { "paste mode", ":set paste!" },
              { "cursor line", ":set cursorline!" },
              { "cursor column", ":set cursorcolumn!" },
              { "spell checker", ":set spell!" },
              { "relative number", ":set relativenumber!" },
              { "search highlighting (F12)", ":set hlsearch!" },
            },
          },
        },
      })
      telescope.load_extension("command_palette")
    end,
  },
  -- {
  --   "aznhe21/actions-preview.nvim",
  --   dependencies = { "nvim-telescope/telescope.nvim" },
  --   config = function()
  --     vim.keymap.set({ "n" }, "L", require("actions-preview").code_actions)
  --   end,
  -- },
  {
    "folke/snacks.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      local Snacks = require("snacks")

      -- Utility
      vim.keymap.set("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "Delete buffer" })
      vim.keymap.set("n", "<leader>z", function() Snacks.zen() end, { desc = "Zen mode" })
      vim.keymap.set("n", "<leader>h", function() Snacks.notifier.show_history() end, { desc = "Notification history" })
    end,
  },
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup({
        signs = {
          add = { text = "┃" },
          change = { text = "┋" },
          delete = { text = "▁" },
          topdelete = { text = "▔" },
          changedelete = { text = "~" },
          untracked = { text = "┆" },
        },
        signs_staged = {
          add = { text = "┃" },
          change = { text = "┋" },
          delete = { text = "▁" },
          topdelete = { text = "▔" },
          changedelete = { text = "~" },
          untracked = { text = "┆" },
        },
        on_attach = function(bufnr)
          local gitsigns = require("gitsigns")

          local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
          end

          -- Navigation
          map("n", "]c", function()
            if vim.wo.diff then
              vim.cmd.normal({ "]c", bang = true })
            else
              gitsigns.nav_hunk("next")
            end
          end)

          map("n", "[c", function()
            if vim.wo.diff then
              vim.cmd.normal({ "[c", bang = true })
            else
              gitsigns.nav_hunk("prev")
            end
          end)

          -- Actions
          map("n", "<leader>hs", gitsigns.stage_hunk)
          map("n", "<leader>hr", gitsigns.reset_hunk)
          map("v", "<leader>hs", function()
            gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
          end)
          map("v", "<leader>hr", function()
            gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
          end)
          map("n", "<leader>hS", gitsigns.stage_buffer)
          map("n", "<leader>hu", gitsigns.undo_stage_hunk)
          map("n", "<leader>hR", gitsigns.reset_buffer)
          map("n", "<leader>hp", gitsigns.preview_hunk)
          map("n", "<leader>hb", function()
            gitsigns.blame_line({ full = true })
          end)
          map("n", "<leader>tb", gitsigns.toggle_current_line_blame)
          map("n", "<leader>hd", gitsigns.diffthis)
          map("n", "<leader>hD", function()
            gitsigns.diffthis("~")
          end)
          map("n", "<leader>td", gitsigns.toggle_deleted)
          map("n", "<leader>tw", gitsigns.toggle_word_diff)
          map("n", "<Down>", gitsigns.next_hunk)
          map("n", "<Up>", gitsigns.prev_hunk)

          -- Text object
          map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>")
        end,
      })
    end,
  },
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim", -- required
      -- "sindrets/diffview.nvim",        -- optional - Diff integration
      "nvim-telescope/telescope.nvim",
    },
    config = true,
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons", "catppuccin/nvim", "SmiteshP/nvim-navic" },
    config = function()
      local navic = require("nvim-navic")
      local icon_filename = require("lualine.components.filename"):extend()
      icon_filename.apply_icon = require("lualine.components.filetype").apply_icon
      icon_filename.icon_hl_cache = {}

      require("lualine").setup({
        options = {
          theme = "catppuccin-nvim",
          icons_enabled = true,
          disabled_filetypes = {
            "NvimTree",
            "trouble",
            "neotest-summary",
            "neotest-output-panel",
            "sagaoutline",
            "",
          },
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch" },
          lualine_c = { "diagnostics" },
          lualine_x = { "encoding", "fileformat", "filetype" },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
        winbar = {
          lualine_c = {
            { icon_filename, colored = true },
            {
              function()
                return navic.get_location()
              end,
              cond = function()
                return navic.is_available()
              end,
            },
          },
        },
      })
    end,
  },
  {
    "akinsho/bufferline.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons", "catppuccin/nvim", "levouh/tint.nvim" },
    config = function()
      local bufferline = require("bufferline")

      bufferline.setup({
        options = {
          mode = "buffers", -- set to "tabs" to only show tabpages instead
          style_preset = bufferline.style_preset.no_italic,
          themable = true,
          numbers = "none",
          indicator = {
            style = "underline",
          },
          diagnostics = "nvim_lsp",
          offsets = {
            {
              filetype = "NvimTree",
              text = "NvimTree",
              text_align = "left",
              separator = true,
            },
          },
          color_icons = true,
          separator_style = "slant",
          diagnostics_indicator = function(_, level)
            local icon = level:match("error") and " "
              or level:match("warning") and " "
              or level:match("info") and " "
              or level:match("hint") and " "
              or " "
            return " " .. icon
          end,
          custom_filter = function(buf_number)
            -- Exclude terminal buffers
            if vim.bo[buf_number].buftype == "terminal" then
              return false
            end
            return true
          end,
        },
        highlights = require("catppuccin.special.bufferline").get_theme()
      })
    end,
  },
  {
    "norcalli/nvim-colorizer.lua",
    config = function()
      require("colorizer").setup({
        "*",
        css = { names = true },
        html = { names = true },
      }, {
        RGB = true,
        RRGGBB = true,
        names = false,
        RRGGBBAA = true,
        rgb_fn = true,
        hsl_fn = true,
        css = true,
        css_fn = true,
      })
    end,
  },
  {
    "nvim-zh/colorful-winsep.nvim",
    config = true,
    event = { "WinLeave" },
  },
}
