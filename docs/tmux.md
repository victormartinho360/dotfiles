# Tmux (`tmux/.tmux.conf` & `tmux/.local/bin/tmux-palette`)

Configuração moderna do **Tmux** estilizada em **Tokyo Night**, com foco em ergonomia de teclado, integração transparente com o Neovim, menus interativos estilo **Which-Key** nativos e popups **FZF**.

---

## Estrutura de Arquivos

```text
tmux/
├── .tmux.conf                  # Configuração principal do Tmux
└── .local/
    └── bin/
        └── tmux-palette        # Script auxiliar para popups FZF e terminal flutuante
```

---

## 1. Explicação do `.tmux.conf`

### Performance e Terminal
- **True Color & Undercurls**: Habilita `tmux-256color`, `RGB`, `extkeys` e sequências `Smulx`/`Setulc` para que sublinhados ondulados de erros do LSP no Neovim apareçam perfeitamente com cores reais.
- **Zero Delay**: `escape-time 0` elimina atrasos ao pressionar `<Esc>` no Neovim.
- **Indexação em 1**: Janelas e painéis começam no número `1` (`base-index 1`), facilitando o uso do atalho `Alt + 1..9`.
- **Troca Rápida de Tabs**: **`Alt + h`** e **`Alt + l`** alternam diretamente para a janela (tab) anterior e próxima sem precisar de prefixo.

### Sistema de Leader Key & Menu Which-Key Instantâneo
- O prefixo tradicional interno é `Ctrl+a`, mas você **não precisa apertar prefixo antes**: pressionar **`Ctrl+Space`** ou **`Ctrl+'`** em qualquer lugar abre instantaneamente o menu flutuante **Which-Key** nativo do Tmux (`wk-main`), construído com `display-menu` e `command-alias`:
  - `v` / `s`: Divide o painel verticalmente / horizontalmente mantendo o diretório atual.
  - `z`: Zoom no painel atual.
  - `f` (ou direto **`Alt+f`**): Abre ou esconde o **Terminal Flutuante (Scratchpad)**.
  - Submenus dedicados: `p` (Painéis), `w` (Janelas), `r` (Redimensionamento repetível com `h/j/k/l`), `S` (Sessões & Resurrect) e `P` (Plugins TPM).
  - `o`, `:`, `Space`: Abrem os popups interativos em FZF gerenciados pelo script `tmux-palette`.

### Integração Vim <-> Tmux e Clipboard WSL2
- **`Ctrl + h/j/k/l`**: Detecta se o painel ativo está rodando `nvim`/`vim`/`fzf`; se estiver, repassa a tecla para o editor, caso contrário troca de painel no Tmux.
- **Modo de Cópia Vi (`[`)**: Usa `v` para iniciar seleção, `Ctrl+v` para seleção em bloco retangular e `y` / `Enter` / arraste do mouse para copiar diretamente para a área de transferência do Windows via `clip.exe`.

### Visual Tokyo Night & Persistência (TPM)
- Barra de status posicionada embaixo (`#16161e`), exibindo o nome da sessão e badges dinâmicos quando em modo `COPY`, `ZOOM` ou `SYNC` (digitação sincronizada).
- Plugins gerenciados via **TPM**: `tmux-sensible`, `vim-tmux-navigator`, `tmux-resurrect`, `tmux-continuum` (salva automaticamente a sessão a cada 15 minutos e restaura ao iniciar) e `tmux-sessionx`.

---

## 2. Explicação do Script `tmux/.local/bin/tmux-palette`

Script em Bash que cria uma experiência de IDE dentro do Tmux usando `display-popup` + `fzf` com paleta Tokyo Night:

1. **`tmux-palette --float` (`Alt+f` ou `Leader -> f`)**:
   - Cria e gerencia uma sessão oculta chamada `_popup` (com barra de status desligada).
   - Se você estiver fora do popup, abre uma janela flutuante de 85% da tela conectada a `_popup`; se já estiver dentro dela, faz `detach` escondendo-a sem perder os processos abertos.
2. **`tmux-palette --sessions` (`Leader -> o`)**:
   - Lista todas as sessões ativas (ocultando `_popup`) no FZF com **preview ao vivo** do conteúdo do painel (`tmux capture-pane -ep`).
   - Permite trocar de sessão com `Enter` ou matar uma sessão diretamente da lista com `Ctrl+x` sem sair do popup.
3. **`tmux-palette --kill-session` (`Leader -> S -> x`)**:
   - Permite marcar múltiplas sessões com `Tab` e encerrá-las de uma só vez.
4. **`tmux-palette --windows` (`Leader -> w -> f`)**:
   - Busca fuzzy entre todas as janelas de todas as sessões abertas, com preview em tempo real.
5. **`tmux-palette --cmd` (`Leader -> :`)**:
   - Substitui o prompt `:` tradicional por uma caixa flutuante que lista todos os comandos do Tmux (`tmux list-commands`), permitindo autocompletar com `Tab` e executar com `Enter`.
6. **`tmux-palette --actions` (`Leader -> Space`)**:
   - Paleta de comandos estilo VS Code / Cursor listando as ações mais comuns (splits, zoom, sync panes, renomear janela/sessão, salvar/restaurar Resurrect, recarregar config) com seus respectivos atalhos.
