-- ==============================================================================
-- NEOVIM CONFIGURATION - Minimalist Tokyo Night Ultra-Dark (#06060a)
-- ==============================================================================

-- 1. Opções nativas e Leader Key (deve vir antes do lazy.nvim)
require("config.options")

-- 2. Atalhos nativos do editor
require("config.keymaps")

-- 3. Autocomandos nativos (highlight on yank, cursor restore, etc.)
require("config.autocmds")

-- 4. Inicialização do gerenciador de plugins (lazy.nvim puro, sem LazyVim)
require("config.lazy")
