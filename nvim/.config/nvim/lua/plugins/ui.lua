-- ==============================================================================
-- INTERFACE MINIMALISTA (Lualine + Which-Key + Ícones)
-- ==============================================================================

return {
  -- Ícones para árvore de arquivos, statusline e telescope
  {
    "nvim-tree/nvim-web-devicons",
    lazy = true,
  },

  -- Barra de status enxuta no rodapé (sem bufferline no topo e sem noice)
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = {
          theme = "tokyonight",
          globalstatus = true,
          icons_enabled = true,
          component_separators = { left = "│", right = "│" },
          section_separators = { left = "", right = "" },
          disabled_filetypes = {
            statusline = { "NvimTree" },
          },
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff" },
          lualine_c = {
            {
              "filename",
              path = 1, -- Mostra caminho relativo enxuto
              symbols = { modified = " ●", readonly = " 󰌾", unnamed = "[Sem nome]" },
            },
          },
          lualine_x = {
            "diagnostics",
            {
              function()
                local clients = vim.lsp.get_clients({ bufnr = 0 })
                if #clients == 0 then
                  return ""
                end
                local names = {}
                for _, client in ipairs(clients) do
                  table.insert(names, client.name)
                end
                return "󰒋 " .. table.concat(names, ",")
              end,
            },
            "filetype",
          },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
      })
    end,
  },

  -- Popup discreto de atalhos ao pressionar Espaço (Leader)
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      delay = 250,
      win = {
        border = "rounded",
      },
      spec = {
        { "<leader>b", group = "Buffers" },
        { "<leader>c", group = "Código / LSP" },
        { "<leader>f", group = "Buscar (Telescope)" },
        { "<leader>s", group = "Splits (Janelas)" },
        { "<leader>u", group = "Opções / Toggles" },
      },
    },
  },
}
