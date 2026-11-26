-- ==============================================================================
-- ATALHOS DE TECLADO (KEYMAPS)
-- ==============================================================================

local map = vim.keymap.set

-- ------------------------------------------------------------------------------
-- 1. Sair do modo Insert e Terminal com "fd"
-- ------------------------------------------------------------------------------
map("i", "fd", "<Esc>", { noremap = true, silent = true, desc = "Sair do Insert mode (fd)" })
map("t", "fd", "<C-\\><C-n>", { noremap = true, silent = true, desc = "Sair do Terminal mode (fd)" })

-- ------------------------------------------------------------------------------
-- 2. Geral e Edição
-- ------------------------------------------------------------------------------
-- Limpar destaque de busca com Esc no modo Normal
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { silent = true, desc = "Limpar destaque de busca" })

-- Salvar e Sair rapidamente
map({ "n", "i", "v", "s" }, "<C-s>", "<cmd>w<cr><esc>", { silent = true, desc = "Salvar arquivo" })
map("n", "<leader>w", "<cmd>w<cr>", { silent = true, desc = "Salvar arquivo" })
map("n", "<leader>q", "<cmd>confirm q<cr>", { silent = true, desc = "Fechar janela / Sair" })
map("n", "<leader>Q", "<cmd>confirm qa<cr>", { silent = true, desc = "Sair de tudo" })

-- Navegação melhorada em linhas com wrap ativado
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- Manter o cursor centralizado ao rolar meia página ou pular entre buscas
map("n", "<C-d>", "<C-d>zz", { silent = true, desc = "Rolar para baixo centralizado" })
map("n", "<C-u>", "<C-u>zz", { silent = true, desc = "Rolar para cima centralizado" })
map("n", "n", "nzzzv", { silent = true, desc = "Próximo resultado centralizado" })
map("n", "N", "Nzzzv", { silent = true, desc = "Resultado anterior centralizado" })

-- Manter a seleção visual ao indentar com < e >
map("v", "<", "<gv", { silent = true, desc = "Indentar para esquerda" })
map("v", ">", ">gv", { silent = true, desc = "Indentar para direita" })

-- Mover linhas selecionadas para cima/baixo no modo Visual com J e K
map("v", "J", ":m '>+1<cr>gv=gv", { silent = true, desc = "Mover seleção para baixo" })
map("v", "K", ":m '<-2<cr>gv=gv", { silent = true, desc = "Mover seleção para cima" })

-- Colar sobre seleção sem perder o texto copiado no registrador
map("x", "<leader>p", [["_dP]], { silent = true, desc = "Colar sem sobrescrever clipboard" })

-- ------------------------------------------------------------------------------
-- 3. Navegação entre Buffers
-- ------------------------------------------------------------------------------
map("n", "<S-h>", "<cmd>bprevious<cr>", { silent = true, desc = "Buffer anterior" })
map("n", "<S-l>", "<cmd>bnext<cr>", { silent = true, desc = "Próximo buffer" })
map("n", "<leader>bb", "<cmd>e #<cr>", { silent = true, desc = "Alternar para último buffer" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { silent = true, desc = "Fechar buffer atual" })
map("n", "<leader>bo", "<cmd>%bdelete|edit #|normal `\"<cr>", { silent = true, desc = "Fechar outros buffers" })

-- ------------------------------------------------------------------------------
-- 4. Gerenciamento de Janelas (Splits)
-- ------------------------------------------------------------------------------
map("n", "<leader>sv", "<cmd>vsplit<cr>", { silent = true, desc = "Dividir verticalmente" })
map("n", "<leader>sh", "<cmd>split<cr>", { silent = true, desc = "Dividir horizontalmente" })
map("n", "<leader>se", "<C-w>=", { silent = true, desc = "Igualar tamanho dos splits" })
map("n", "<leader>sx", "<cmd>close<cr>", { silent = true, desc = "Fechar split atual" })

-- Redimensionar janelas com Ctrl + Setas
map("n", "<C-Up>", "<cmd>resize +2<cr>", { silent = true, desc = "Aumentar altura do split" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { silent = true, desc = "Diminuir altura do split" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { silent = true, desc = "Diminuir largura do split" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { silent = true, desc = "Aumentar largura do split" })

-- ------------------------------------------------------------------------------
-- 5. Diagnósticos (Erros / Warnings)
-- ------------------------------------------------------------------------------
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Mostrar diagnóstico da linha" })
map("n", "[d", function()
  vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Diagnóstico anterior" })
map("n", "]d", function()
  vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Próximo diagnóstico" })
map("n", "<leader>cq", vim.diagnostic.setloclist, { desc = "Lista de diagnósticos do buffer" })

-- ------------------------------------------------------------------------------
-- 6. Atalhos Rápidos de Utilidades
-- ------------------------------------------------------------------------------
map("n", "<leader>l", "<cmd>Lazy<cr>", { silent = true, desc = "Abrir gerenciador Lazy.nvim" })
map("n", "<leader>m", "<cmd>Mason<cr>", { silent = true, desc = "Abrir gerenciador Mason (LSPs)" })
