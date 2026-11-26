-- ==============================================================================
-- SYNTAX HIGHLIGHTING AVANÇADO (TREESITTER - Compatível com Neovim 0.12)
-- ==============================================================================

return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      local ensure_installed = {
        -- Python
        "python",
        -- Lua / Vim
        "lua",
        "luadoc",
        "vim",
        "vimdoc",
        "query",
        -- Web / TypeScript / JavaScript
        "javascript",
        "typescript",
        "tsx",
        "html",
        "css",
        "json",
        -- Shell & Configs
        "bash",
        "yaml",
        "toml",
        "markdown",
        "markdown_inline",
        -- Sistemas (C / C++ / Rust / Go)
        "c",
        "cpp",
        "rust",
        "go",
        "gomod",
      }

      -- Suporte tanto para a branch 'main' moderna (Neovim 0.12) quanto 'master' legada
      local ok_configs, configs = pcall(require, "nvim-treesitter.configs")
      if ok_configs then
        configs.setup({
          ensure_installed = ensure_installed,
          auto_install = true,
          highlight = { enable = true },
          indent = { enable = true },
        })
        return
      end

      -- API moderna do nvim-treesitter (branch main)
      local ts = require("nvim-treesitter")
      ts.setup({})

      -- Instala apenas parsers que ainda não estão presentes localmente
      local installed = ts.get_installed()
      local missing = vim.tbl_filter(function(lang)
        return not vim.list_contains(installed, lang)
      end, ensure_installed)

      if #missing > 0 then
        ts.install(missing)
      end

      -- Ativa highlight e indentação baseados em Treesitter automaticamente ao abrir arquivos
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("user_treesitter_start", { clear = true }),
        callback = function(ev)
          if pcall(vim.treesitter.start, ev.buf) then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
