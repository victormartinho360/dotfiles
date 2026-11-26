-- ==============================================================================
-- PRODUTIVIDADE E NAVEGAÇÃO (Nvim-Tree + Telescope + Autopairs + Surround)
-- ==============================================================================

return {
  -- ----------------------------------------------------------------------------
  -- 1. Árvore de Arquivos Lateral (nvim-tree.lua)
  -- ----------------------------------------------------------------------------
  {
    "nvim-tree/nvim-tree.lua",
    cmd = { "NvimTreeToggle", "NvimTreeFindFile", "NvimTreeFocus" },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Explorador de arquivos (Toggle)" },
      { "<leader>E", "<cmd>NvimTreeFindFile<cr>", desc = "Focar arquivo atual na árvore" },
    },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup({
        disable_netrw = true,
        hijack_netrw = true,
        sync_root_with_cwd = true,
        respect_buf_cwd = true,
        update_focused_file = {
          enable = true,
          update_root = false,
        },
        view = {
          width = 32,
          side = "left",
          preserve_window_proportions = true,
        },
        renderer = {
          root_folder_label = ":~:s?$?/..?",
          highlight_git = true,
          indent_markers = { enable = true },
          icons = {
            show = {
              file = true,
              folder = true,
              folder_arrow = true,
              git = true,
            },
          },
        },
        filters = {
          dotfiles = false,
          custom = { "^.git$" },
        },
        git = {
          enable = true,
          ignore = false,
        },
        actions = {
          open_file = {
            quit_on_open = false,
            window_picker = { enable = true },
          },
        },
      })
    end,
  },

  -- ----------------------------------------------------------------------------
  -- 2. Busca Rápida de Arquivos e Texto (Telescope)
  -- ----------------------------------------------------------------------------
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
        cond = function()
          return vim.fn.executable("make") == 1
        end,
      },
    },
    keys = {
      { "<leader><space>", "<cmd>Telescope find_files<cr>", desc = "Buscar arquivos" },
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Buscar arquivos" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Buscar texto (Grep)" },
      { "<leader>/", "<cmd>Telescope live_grep<cr>", desc = "Buscar texto no projeto" },
      { "<leader>fb", "<cmd>Telescope buffers sort_mru=true sort_lastused=true<cr>", desc = "Buscar buffers abertos" },
      { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Arquivos recentes" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Buscar na ajuda" },
      { "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Buscar atalhos de teclado" },
      { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Buscar diagnósticos (LSP)" },
      { "<leader>fw", "<cmd>Telescope grep_string<cr>", desc = "Buscar palavra sob o cursor" },
    },
    config = function()
      local telescope = require("telescope")
      local actions = require("telescope.actions")

      telescope.setup({
        defaults = {
          prompt_prefix = "   ",
          selection_caret = "❯ ",
          path_display = { "truncate" },
          sorting_strategy = "ascending",
          layout_config = {
            horizontal = {
              prompt_position = "top",
              preview_width = 0.55,
            },
            width = 0.88,
            height = 0.80,
          },
          mappings = {
            i = {
              ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous,
              ["<C-q>"] = actions.send_to_qflist + actions.open_qflist,
              ["<Esc>"] = actions.close,
            },
          },
        },
        pickers = {
          find_files = {
            hidden = true,
            find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/*" },
          },
        },
      })

      pcall(telescope.load_extension, "fzf")
    end,
  },

  -- ----------------------------------------------------------------------------
  -- 3. Fechamento Automático de Parênteses / Aspas (mini.pairs)
  -- ----------------------------------------------------------------------------
  {
    "echasnovski/mini.pairs",
    event = "InsertEnter",
    opts = {},
  },

  -- ----------------------------------------------------------------------------
  -- 4. Manipulação Rápida de Aspas/Parênteses ao Redor (mini.surround)
  -- Atalhos: sa (adicionar), sd (deletar), sr (substituir) - ex: saiw"
  -- ----------------------------------------------------------------------------
  {
    "echasnovski/mini.surround",
    keys = {
      { "sa", desc = "Adicionar surround", mode = { "n", "v" } },
      { "sd", desc = "Deletar surround" },
      { "sr", desc = "Substituir surround" },
    },
    opts = {
      mappings = {
        add = "sa",
        delete = "sd",
        replace = "sr",
        find = "sf",
        find_left = "sF",
        highlight = "sh",
        update_n_lines = "sn",
      },
    },
  },
}
