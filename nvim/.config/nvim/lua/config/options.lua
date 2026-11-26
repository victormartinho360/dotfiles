-- ==============================================================================
-- OPÇÕES NATIVAS DO NEOVIM
-- ==============================================================================

-- Leader Key = Espaço
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Desabilita o netrw nativo logo no início para o nvim-tree assumir sem conflitos
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Garante que os binários instalados pelo Mason (tree-sitter, stylua, ruff, etc.) estejam no PATH
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
if not string.find(vim.env.PATH or "", mason_bin, 1, true) then
  vim.env.PATH = mason_bin .. ":" .. (vim.env.PATH or "")
end

local opt = vim.opt

-- ------------------------------------------------------------------------------
-- Interface e Visual
-- ------------------------------------------------------------------------------
opt.number = true             -- Número da linha atual
opt.relativenumber = true     -- Números relativos para saltos rápidos (ex: 5j, 3k)
opt.cursorline = true         -- Destaca a linha atual
opt.signcolumn = "yes"        -- Coluna de sinais sempre visível (evita que o texto "pule")
opt.termguicolors = true      -- Cores 24-bit reais (True Color)
opt.showmode = false          -- Não mostra "-- INSERT --" duplicado (a lualine já mostra)
opt.laststatus = 3            -- Barra de status global única no rodapé
opt.cmdheight = 1             -- Linha de comando enxuta
opt.pumheight = 10            -- Máximo de itens visíveis no menu de autocomplete
opt.scrolloff = 8             -- Mantém 8 linhas de margem ao rolar verticalmente
opt.sidescrolloff = 8         -- Mantém 8 colunas de margem ao rolar horizontalmente
opt.wrap = false              -- Não quebra linhas longas automaticamente
opt.fillchars = { eob = " " } -- Remove os "~" nas linhas vazias no fim do buffer

-- ------------------------------------------------------------------------------
-- Indentação e Tabulação (Padrão: 2 espaços; 4 para Python/C/Go/Rust via autocmd)
-- ------------------------------------------------------------------------------
opt.expandtab = true          -- Converte tabs em espaços
opt.shiftwidth = 2            -- Tamanho da indentação com >> e <<
opt.tabstop = 2               -- Largura visual de um tab
opt.softtabstop = 2           -- Espaços inseridos ao apertar Tab
opt.smartindent = true        -- Indentação automática inteligente
opt.shiftround = true         -- Arredonda indentação para múltiplos de shiftwidth

-- ------------------------------------------------------------------------------
-- Busca
-- ------------------------------------------------------------------------------
opt.ignorecase = true         -- Ignora maiúsculas/minúsculas na busca...
opt.smartcase = true          -- ...a menos que você digite alguma letra maiúscula
opt.hlsearch = true           -- Destaca os resultados da busca
opt.incsearch = true          -- Mostra o resultado enquanto digita
opt.inccommand = "nosplit"    -- Preview em tempo real ao fazer :%s/foo/bar/g

-- ------------------------------------------------------------------------------
-- Comportamento, Splits e Performance
-- ------------------------------------------------------------------------------
opt.mouse = "a"               -- Suporte completo ao mouse
opt.clipboard = "unnamedplus" -- Integração direta com o clipboard do sistema / WSL2
opt.splitright = true         -- Splits verticais abrem à direita
opt.splitbelow = true         -- Splits horizontais abrem abaixo
opt.timeoutlen = 300          -- Tempo curto para sequências como "fd" e Which-Key (ms)
opt.updatetime = 200          -- Tempo para salvar swap / disparar CursorHold do LSP (ms)
opt.confirm = true            -- Pergunta se quer salvar antes de fechar buffer modificado

-- ------------------------------------------------------------------------------
-- Histórico e Arquivos de Backup
-- ------------------------------------------------------------------------------
opt.undofile = true           -- Histórico de undo persistente mesmo após fechar o Neovim
opt.swapfile = false          -- Sem arquivos .swp sujando o projeto
opt.backup = false            -- Sem arquivos de backup ~
opt.writebackup = false
