-- ==============================================================================
-- LSP E AUTOCOMPLETE LEVES (Mason + Native vim.lsp + Blink.cmp)
-- ==============================================================================

return {
  -- ----------------------------------------------------------------------------
  -- 1. Autocomplete Ultra-Rápido em Rust (blink.cmp)
  -- ----------------------------------------------------------------------------
  {
    "saghen/blink.cmp",
    event = "InsertEnter",
    version = "*",
    dependencies = {
      "rafamadriz/friendly-snippets",
    },
    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
      keymap = {
        preset = "default",
        ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-e>"] = { "hide", "fallback" },
        ["<CR>"] = { "accept", "fallback" },
        ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        ["<C-j>"] = { "select_next", "fallback" },
        ["<C-k>"] = { "select_prev", "fallback" },
        ["<C-b>"] = { "scroll_documentation_up", "fallback" },
        ["<C-f>"] = { "scroll_documentation_down", "fallback" },
      },
      appearance = {
        nerd_font_variant = "mono",
      },
      completion = {
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 200,
          window = { border = "rounded" },
        },
        menu = {
          border = "rounded",
        },
      },
      signature = {
        enabled = true,
        window = { border = "rounded" },
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
    },
  },

  -- ----------------------------------------------------------------------------
  -- 2. LSP (Mason + Mason-LSPConfig + Native Neovim 0.11/0.12 LSP)
  -- ----------------------------------------------------------------------------
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      { "williamboman/mason.nvim", opts = { ui = { border = "rounded" } } },
      "williamboman/mason-lspconfig.nvim",
      "saghen/blink.cmp",
    },
    config = function()
      -- Visual limpo para diagnósticos
      vim.diagnostic.config({
        underline = true,
        update_in_insert = false,
        virtual_text = {
          spacing = 4,
          source = "if_many",
          prefix = "●",
        },
        severity_sort = true,
        float = {
          border = "rounded",
          source = "always",
        },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.HINT] = " ",
            [vim.diagnostic.severity.INFO] = " ",
          },
        },
      })

      -- Atalhos do LSP ativados apenas quando há um servidor conectado ao buffer
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
        callback = function(event)
          local map = function(keys, func, desc, mode)
            mode = mode or "n"
            vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
          end

          map("gd", vim.lsp.buf.definition, "Ir para definição")
          map("gD", vim.lsp.buf.declaration, "Ir para declaração")
          map("gr", "<cmd>Telescope lsp_references<cr>", "Ver referências")
          map("gi", vim.lsp.buf.implementation, "Ir para implementação")
          map("gy", vim.lsp.buf.type_definition, "Ir para definição de tipo")
          map("K", vim.lsp.buf.hover, "Documentação (Hover)")
          map("gK", vim.lsp.buf.signature_help, "Assinatura da função")
          map("<leader>ca", vim.lsp.buf.code_action, "Ações de código (Code Action)", { "n", "v" })
          map("<leader>cr", vim.lsp.buf.rename, "Renomear símbolo")
          map("<leader>cs", "<cmd>Telescope lsp_document_symbols<cr>", "Símbolos do arquivo")
        end,
      })

      -- Capacidades de autocomplete do blink.cmp compartilhadas com todos os servidores LSP
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      vim.lsp.config("*", {
        capabilities = capabilities,
      })

      -- Configuração especial para Lua reconhecer a variável global `vim` sem avisos falsos
      vim.lsp.config("lua_ls", {
        capabilities = capabilities,
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            workspace = {
              checkThirdParty = false,
              library = { vim.env.VIMRUNTIME },
            },
            telemetry = { enable = false },
          },
        },
      })

      -- Servidores LSP principais instalados/gerenciados via Mason
      require("mason").setup({
        ui = { border = "rounded" },
      })

      require("mason-lspconfig").setup({
        ensure_installed = {
          "pyright",       -- Python (tipagem e definição)
          "ruff",          -- Python (linting e formatação ultrarrápida)
          "lua_ls",        -- Lua / Neovim
          "ts_ls",         -- TypeScript / JavaScript
          "html",          -- HTML
          "cssls",         -- CSS
          "jsonls",        -- JSON
          "bashls",        -- Bash / Zsh
          "gopls",         -- Go
        },
        automatic_enable = true,
      })
    end,
  },
}
