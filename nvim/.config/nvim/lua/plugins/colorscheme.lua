-- ==============================================================================
-- TEMA TOKYO NIGHT - FUNDO SÓLIDO ULTRA-DARK (#06060a igual ao Foot Terminal)
-- ==============================================================================

return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      local bg_ultra_dark = "#06060a"
      local bg_dark = "#0c0c12"
      local bg_highlight = "#16161e"
      local border_color = "#292e42"

      require("tokyonight").setup({
        style = "night",
        transparent = false,
        terminal_colors = true,
        styles = {
          comments = { italic = true },
          keywords = { italic = true },
          functions = {},
          variables = {},
          sidebars = "dark",
          floats = "dark",
        },
        on_colors = function(colors)
          colors.bg = bg_ultra_dark
          colors.bg_dark = bg_dark
          colors.bg_float = bg_dark
          colors.bg_popup = bg_dark
          colors.bg_sidebar = bg_dark
          colors.bg_statusline = bg_dark
          colors.bg_highlight = bg_highlight
          colors.border = border_color
        end,
        on_highlights = function(hl, c)
          hl.Normal = { bg = bg_ultra_dark, fg = c.fg }
          hl.NormalNC = { bg = bg_ultra_dark, fg = c.fg }
          hl.NormalFloat = { bg = bg_dark, fg = c.fg }
          hl.FloatBorder = { bg = bg_dark, fg = c.blue }
          hl.SignColumn = { bg = bg_ultra_dark }
          hl.FoldColumn = { bg = bg_ultra_dark }
          hl.LineNr = { bg = bg_ultra_dark, fg = "#3b4261" }
          hl.CursorLine = { bg = bg_highlight }
          hl.CursorLineNr = { bg = bg_highlight, fg = c.blue, bold = true }
          hl.WinSeparator = { bg = bg_ultra_dark, fg = border_color }
          hl.VertSplit = { bg = bg_ultra_dark, fg = border_color }
          hl.NvimTreeNormal = { bg = bg_dark, fg = c.fg }
          hl.NvimTreeNormalNC = { bg = bg_dark, fg = c.fg }
          hl.NvimTreeWinSeparator = { bg = bg_ultra_dark, fg = border_color }
        end,
      })

      vim.cmd.colorscheme("tokyonight")
    end,
  },
}
