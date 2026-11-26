# Neovim (`nvim/.config/nvim/`)

Configuração minimalista, rápida (~16ms de startup) e modular para o **Neovim 0.12+**, construída em Lua puro usando apenas o gerenciador `lazy.nvim` (sem o peso de distribuições como LazyVim).

---

## Estrutura de Arquivos

```text
nvim/.config/nvim/
├── init.lua                     # Ponto de entrada principal
├── stylua.toml                  # Regras de formatação Lua (2 espaços, largura 120)
└── lua/
    ├── config/
    │   ├── options.lua          # Opções nativas do Neovim e ajuste do PATH (Mason)
    │   ├── keymaps.lua          # Atalhos gerais, buffers, splits e diagnósticos
    │   ├── autocmds.lua         # Autocomandos (yank highlight, cursor restore, indentação)
    │   └── lazy.lua             # Bootstrap e configuração do gerenciador lazy.nvim
    └── plugins/
        ├── colorscheme.lua      # Tema Tokyo Night com fundo sólido Ultra-Dark (#06060a)
        ├── ui.lua               # Lualine (rodapé), Which-Key e ícones
        ├── editor.lua           # Nvim-Tree, Telescope, Mini.pairs e Mini.surround
        ├── treesitter.lua       # Syntax highlighting e indentação via Treesitter
        ├── lsp.lua              # Autocomplete (blink.cmp) + Mason + LSP nativo 0.12
        ├── formatting.lua       # Formatação ao salvar via Conform.nvim
        └── tmux-navigator.lua   # Integração Ctrl+h/j/k/l entre Neovim e Tmux
```

---

## Explicação de Cada Arquivo

### 1. `init.lua`
Carrega na ordem correta os quatro módulos base da pasta `lua/config/`:
1. `config.options` (precisa ser carregado primeiro para definir `vim.g.mapleader = " "`)
2. `config.keymaps`
3. `config.autocmds`
4. `config.lazy`

### 2. `lua/config/options.lua`
Define o comportamento nativo do editor:
- **Leader Key**: `Espaço` (`<Space>`) e Local Leader `\`
- **Integração com Mason**: Adiciona automaticamente `~/.local/share/nvim/mason/bin` ao `vim.env.PATH` para que compiladores e formatadores (`tree-sitter`, `stylua`, `ruff`, `shfmt`, `gofumpt`) funcionem imediatamente.
- **Visual**: Números híbridos (`number` + `relativenumber`), `cursorline`, `signcolumn = "yes"`, `termguicolors = true`, `laststatus = 3` (barra de status única global) e remoção dos `~` no fim do arquivo.
- **Edição e Busca**: Indentação padrão de 2 espaços com `expandtab`, busca `ignorecase` + `smartcase`, preview de substituição em tempo real (`inccommand = "nosplit"`).
- **Sistema**: `clipboard = "unnamedplus"` (integra direto com o clipboard do sistema/WSL2), `undofile = true` (histórico de desfazer persistente entre sessões), sem arquivos `.swp` e `timeoutlen = 300` para resposta rápida do `fd` e do `which-key`.

### 3. `lua/config/keymaps.lua`
Mapeamentos nativos independentes de plugins:
- **Saída rápida**: `fd` sai tanto do modo **Insert** quanto do modo **Terminal** interno.
- **Arquivos**: `<C-s>` ou `<leader>w` para salvar; `<leader>q` para sair da janela atual; `<leader>Q` para fechar tudo.
- **Movimentação**: `<C-d>` / `<C-u>` e `n` / `N` mantêm o cursor centralizado na tela (`zz`); no modo Visual, `J` e `K` movem blocos de linhas para baixo/cima e `<` / `>` indentam sem perder a seleção.
- **Buffers**: `Shift+h` e `Shift+l` alternam entre buffers; `<leader>bd` fecha o buffer atual; `<leader>bo` fecha todos os outros buffers.
- **Splits**: `<leader>sv` (vertical), `<leader>sh` (horizontal), `<leader>se` (igualar tamanhos), `<leader>sx` (fechar) e `Ctrl + Setas` para redimensionar.

### 4. `lua/config/autocmds.lua`
- **`highlight_yank`**: Pisca brevemente o texto copiado com `y`.
- **`restore_cursor`**: Ao abrir um arquivo, volta automaticamente para a linha onde você estava quando o fechou pela última vez.
- **`close_with_q`**: Permite fechar janelas de `help`, `lspinfo`, `man`, `qf` e `checkhealth` apenas pressionando `q`.
- **`resize_splits`**: Rebalanceia os splits quando a janela do terminal é redimensionada.
- **`four_space_indent`**: Ajusta automaticamente a indentação para **4 espaços** em arquivos `python`, `rust`, `go`, `c` e `cpp`.

### 5. `lua/plugins/colorscheme.lua`
Configura o `folke/tokyonight.nvim` (estilo `night`) com **fundo sólido Ultra-Dark `#06060a`** (exatamente a mesma cor de fundo do seu terminal Foot) e `#0c0c12` para painéis laterais, popups flutuantes e statusline.

### 6. `lua/plugins/ui.lua`
- **`nvim-lualine/lualine.nvim`**: Barra de status minimalista no rodapé mostrando modo atual, branch/diff do Git, nome do arquivo com caminho relativo, diagnósticos, nome do servidor LSP conectado e linha/coluna.
- **`folke/which-key.nvim`**: Exibe um menu arredondado quando você pressiona `<Space>`, agrupando os atalhos em `+Buffers`, `+Código / LSP`, `+Buscar (Telescope)`, `+Splits` e `+Opções`.

### 7. `lua/plugins/editor.lua`
- **`nvim-tree/nvim-tree.lua`**: Árvore de arquivos lateral (`<leader>e` abre/fecha, `<leader>E` revela o arquivo atual na árvore) com ícones de status do Git e sincronização de diretório.
- **`nvim-telescope/telescope.nvim`**: Busca rápida de arquivos (`<leader><space>` ou `<leader>ff`), texto com ripgrep (`<leader>/` ou `<leader>fg`), buffers (`<leader>fb`), recentes (`<leader>fr`) e diagnósticos (`<leader>fd`), acelerado pela extensão em C `telescope-fzf-native.nvim`.
- **`echasnovski/mini.pairs` & `mini.surround`**: Fecha parênteses/aspas automaticamente ao digitar e permite adicionar (`sa`), remover (`sd`) ou trocar (`sr`) caracteres ao redor de palavras.

### 8. `lua/plugins/treesitter.lua`
Configura o `nvim-treesitter/nvim-treesitter` usando a API moderna do Neovim 0.12 (`vim.treesitter.start`), garantindo a instalação automática dos parsers de `python`, `lua`, `vim`, `javascript`, `typescript`, `tsx`, `html`, `css`, `json`, `bash`, `yaml`, `toml`, `markdown`, `c`, `cpp`, `rust` e `go`.

### 9. `lua/plugins/lsp.lua`
- **`saghen/blink.cmp`**: Motor de autocomplete ultrarrápido escrito em Rust (`<Tab>`/`<S-Tab>` ou `<C-j>`/`<C-k>` para navegar, `<CR>` para aceitar, `<C-space>` para documentação).
- **`mason.nvim` + `mason-lspconfig.nvim` + `nvim-lspconfig`**: Usa a API nativa `vim.lsp.config` do Neovim 0.12 para conectar automaticamente os servidores `pyright`, `ruff`, `lua_ls`, `ts_ls`, `html`, `cssls`, `jsonls`, `bashls` e `gopls`, configurando atalhos locais ao buffer (`gd`, `gr`, `gi`, `K`, `<leader>ca`, `<leader>cr`, `<leader>cs`).

### 10. `lua/plugins/formatting.lua`
Configura o `stevearc/conform.nvim` para formatar automaticamente ao salvar (com fallback para o LSP), usando `ruff_format`/`black` (Python), `stylua` (Lua), `prettier` (Web/JS/TS/JSON/YAML/Markdown), `shfmt` (Shell), `gofumpt` (Go), `rustfmt` (Rust) e `clang-format` (C/C++). O atalho `<leader>uf` liga ou desliga a formatação automática na hora, e `<leader>cf` formata manualmente.
