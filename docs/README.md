# Documentação Completa dos Dotfiles (`~/dotfiles`)

Este diretório documenta todas as configurações presentes no repositório `~/dotfiles`. A estrutura de pastas do repositório segue o padrão do **GNU Stow** (onde cada subpasta espelha a estrutura a partir do `$HOME`, como `.config/...` ou `.local/...`).

> **Nota sobre pastas de assets (sem necessidade de documentação técnica):**
> - `wallpapers/`: Apenas imagens de papel de parede e avatares.
> - `fonts/`: Arquivos `.ttf` das fontes Nerd Font (`Monoid Nerd Font` e `ZedMono Nerd Font`) instaladas em `~/.local/share/fonts`.
> - `mouse-pointer/`: Tema de cursor X11/Wayland **LyraQ Cursors** instalado em `~/.local/share/icons/custom-cursor`.

---

## Índice de Documentação detalhada por Ferramenta

Cada ferramenta configurada possui seu próprio guia detalhado nesta pasta `docs/`, além do resumo completo abaixo:

1. [**Neovim (`nvim.md`)**](./nvim.md) — Editor principal em Lua puro, tema Tokyo Night Ultra-Dark (`#06060a`), LSP nativo 0.12, `blink.cmp`, `nvim-tree`, `telescope` e `conform.nvim`.
2. [**Tmux (`tmux.md`)**](./tmux.md) — Multiplexador de terminal com tema Tokyo Night, menu **Which-Key** instantâneo (`Ctrl+Space` / `Ctrl+'`), integração Vim-Tmux e script auxiliar `tmux-palette` (FZF + terminal flutuante).
3. [**Zsh (`zsh.md`)**](./zsh.md) — Shell principal com inicialização instantânea (Lazy-load do Conda), Vi-Mode híbrido, `fzf-tab` com preview, `zoxide`, prompt Tokyo Night de 1 linha e auto-execução inteligente do Fastfetch.
4. [**Foot (`foot.md`)**](./foot.md) — Emulador de terminal Wayland principal com paleta Tokyo Night Ultra-Dark (`#06060a`), transparência `0.80` e fonte `MonoidNerdFontMono`.
5. [**Fastfetch (`fastfetch.md`)**](./fastfetch.md) — Painel de informações do sistema no terminal estilizado com tema Jujutsu Kaisen (Satoru Gojo / Six Eyes / Hollow Purple) em cores Tokyo Night e imagem Sixel.
6. [**Shells Alternativos: Bash & Fish (`shells-bash-fish.md`)**](./shells-bash-fish.md) — Configurações do `.bashrc` (SDKMAN, Android SDK, Rust/Cargo, Google Cloud SDK) e do `fish` (Starship prompt, Vi-mode, Fisher e variáveis modulares em `conf.d/`).
7. [**Terminais Alternativos: Kitty & Ghostty (`kitty-ghostty.md`)**](./kitty-ghostty.md) — Configurações do `kitty` (tema Gruvbox Dark Hard `#080808` com barra powerline) e `ghostty` (tema Argonaut com opacidade `0.78`).
8. [**Outras Ferramentas: Helix, Zellij & GNOME (`helix-zellij-gnome.md`)**](./helix-zellij-gnome.md) — Editor `helix`, layout de estudos `zellij` para LeetCode (`leet_code.kdl`) e dump de configurações/atalhos do `gnome` (`.gnome.conf`).

---

## Visão Geral Rápida de Todos os Dotfiles

### 1. `nvim/` (`~/.config/nvim/`)
Configuração enxuta e modular do **Neovim 0.12+** construída do zero (sem LazyVim), usando apenas `lazy.nvim` como gerenciador de plugins:
- **`init.lua`**: Carrega em ordem `config.options`, `config.keymaps`, `config.autocmds` e `config.lazy`.
- **`lua/config/options.lua`**: Define `Space` como `mapleader`, `timeoutlen = 300`, `relativenumber = true`, clipboard integrado ao sistema (`unnamedplus`), undo persistente, adiciona `~/.local/share/nvim/mason/bin` ao `PATH` e desativa o `netrw`.
- **`lua/config/keymaps.lua`**: Mapeia `fd` para sair do modo Insert e Terminal, `<Esc>` para limpar busca, `<S-h>`/`<S-l>` para trocar de buffer, `<leader>sv`/`<leader>sh` para splits e `[d`/`]d` para diagnósticos.
- **`lua/config/autocmds.lua`**: Destaca texto copiado (`TextYankPost`), restaura posição do cursor ao reabrir arquivos, fecha janelas auxiliares com `q` e aplica indentação de 4 espaços para Python, Rust, Go e C/C++.
- **`lua/plugins/`**:
  - `colorscheme.lua`: **Tokyo Night** com fundo sólido Ultra-Dark (`#06060a`).
  - `ui.lua`: Barra de status enxuta (`lualine.nvim`), ícones (`nvim-web-devicons`) e menu de atalhos (`which-key.nvim`).
  - `editor.lua`: Árvore lateral (`nvim-tree.lua` em `<leader>e`), busca fuzzy (`telescope.nvim` em `<leader>ff` e `<leader>fg`), fechamento automático de pares (`mini.pairs`) e surrounds (`mini.surround`).
  - `treesitter.lua`: Syntax highlighting e indentação via `nvim-treesitter` (compatível com a API moderna do Neovim 0.12).
  - `lsp.lua`: Autocomplete em Rust (`blink.cmp`) + servidores LSP via `mason.nvim` e `vim.lsp.config` (`pyright`, `ruff`, `lua_ls`, `ts_ls`, `html`, `cssls`, `jsonls`, `bashls`, `gopls`).
  - `formatting.lua`: Formatação ao salvar com `conform.nvim` (`<leader>cf` manual e `<leader>uf` para ligar/desligar auto-format).
  - `tmux-navigator.lua`: Navegação `Ctrl+h/j/k/l` integrada com o Tmux.

### 2. `tmux/` (`~/.tmux.conf` e `~/.local/bin/tmux-palette`)
- **`.tmux.conf`**:
  - Prefixo interno em `Ctrl+a`, mas com menu **Which-Key instantâneo** aberto diretamente via `Ctrl+Space` ou `Ctrl+'` (sem precisar de prefixo).
  - Troca rápida de janelas com `Alt+1..9` e terminal flutuante persistente com `Alt+f`.
  - Modo de cópia estilo Vim (`v` seleciona, `y` copia para o clipboard do Windows/WSL2 via `clip.exe`).
  - Barra de status inferior minimalista em **Tokyo Night** (`#16161e` / `#7aa2f7`).
  - Persistência automática de sessões via `tmux-resurrect` e `tmux-continuum`.
- **`tmux-palette`**:
  - Script em Bash que alimenta os popups FZF do Tmux: gerenciador de terminal flutuante (`--float`), seletor de sessões com preview (`--sessions`), exterminador de sessões em lote (`--kill-session`), busca global de janelas (`--windows`), prompt de comando `:` com autocomplete (`--cmd`) e paleta de ações rápidas (`--actions`).

### 3. `zsh/` (`~/.zshrc`)
- **Performance**: Inicializa o Linuxbrew sem subprocessos pesados, faz cache diário do `compinit` e aplica **lazy-loading no Conda/Mamba** (só carrega quando o comando `conda` é executado).
- **Plugins auto-instaláveis**: Gerencia automaticamente `zsh-completions`, `fzf-tab`, `zsh-autocomplete`, `zsh-autosuggestions`, `fast-syntax-highlighting` e `zsh-history-substring-search` em `~/.local/share/zsh/plugins`.
- **Vi-Mode Híbrido**: Ativa `bindkey -v` (com mudança de cursor entre bloco e barra e edição do comando no Neovim com `v` ou `Ctrl+X Ctrl+E`), mantendo atalhos clássicos de terminal (`Ctrl+A`, `Ctrl+E`, `Ctrl+W`, `Ctrl+L`) funcionando no modo Insert.
- **Prompt Tokyo Night**: Exibe ambiente virtual/Conda ativo, diretório curto (`%2~`), branch/status sujo do Git e tempo de execução na direita (`RPROMPT`) para comandos que duram 2s ou mais.

### 4. `foot/` (`~/.config/foot/foot.ini`)
- Emulador de terminal Wayland ultrarrápido configurado com fonte `MonoidNerdFontMono-Regular:size=14`, padding `15x15`, sem bordas de janela (`csd = none`), transparência `alpha=0.80` e paleta **Tokyo Night Ultra-Dark** (`background=06060a`).

### 5. `fastfetch/` (`~/.config/fastfetch/config.jsonc`)
- Exibe o logo `gojo.png` via protocolo **Sixel** ao lado de um painel dividido em 3 seções temáticas (*SIX EYES // SYSTEM*, *LIMITLESS // ENV* e *REVERSAL // HARDWARE*), com barras de progresso para RAM e Disco nas cores do Tokyo Night.

### 6. `bash/` (`~/.bashrc`) e `fish/` (`~/.config/fish/`)
- **`bash/.bashrc`**: Configuração padrão de compatibilidade contendo variáveis do `SDKMAN`, `ANDROID_HOME` (emulador e `platform-tools`), ambiente Rust (`~/.cargo/env`) e Google Cloud SDK (`gcloud`).
- **`fish/`**: Configuração modular do Fish Shell com `fish_vi_key_bindings`, prompt `starship`, gerenciador de plugins `fisher` (`sdkman-for-fish`) e scripts separados em `conf.d/` para variáveis de ambiente (`01_env.fish`), `PATH` (`02_path.fish`), abreviações (`abbreviations.fish`) e Google Cloud (`gcloud.fish`).

### 7. `kitty/` (`~/.config/kitty/kitty.conf`) e `ghostty/` (`~/.config/ghostty/config`)
- **`kitty.conf`**: Configurado com o tema **Gruvbox Dark Hard** (`background #080808`), fonte `MonoidNerdFontMono` tamanho 14, barra de abas estilo `powerline` inclinada (`slanted`) na parte inferior e sem decorações de janela.
- **`ghostty/config`**: Configurado com tema `Argonaut`, fonte `MonoidNerdFontMono` tamanho 12, opacidade `0.78`, cursor `block_hollow` e janela maximizada sem bordas (`window-decoration = none`).

### 8. `helix/` (`~/.config/helix/config.toml`), `zellij-layouts/` (`leet_code.kdl`) e `gnome/` (`.gnome.conf`)
- **`helix/config.toml`**: Tema transparente (`base16_transparent`) e atalho `Ctrl+c` para voltar ao modo Normal.
- **`zellij-layouts/leet_code.kdl`**: Layout do multiplexador Zellij voltado para resolução de exercícios no diretório `~/Projects/leet-code/`, abrindo o `nvim .` em painel flutuante em tela cheia sobre um painel `Runner` e barra de status compacta.
- **`gnome/.gnome.conf`**: Backup exportado via `dconf` das preferências do desktop GNOME (tema escuro `Yaru-red-dark`, perfil de energia `performance`, extensões como `dash-to-dock`, `tiling-assistant` e `color-picker`, além de atalhos de janela com a tecla `Super`).
