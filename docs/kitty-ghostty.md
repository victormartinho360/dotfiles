# Terminais Alternativos: Kitty & Ghostty (`kitty/` e `ghostty/`)

Além do terminal **Foot**, o repositório contém configurações prontas para os emuladores acelerados por GPU **Kitty** e **Ghostty**.

---

## 1. Kitty (`kitty/.config/kitty/kitty.conf`)

Configurado com o tema **Gruvbox Dark Hard (Ultra-Dark)**:
- **Tipografia**: Fonte `MonoidNerdFontMono` tamanho `14.0`, com detecção automática de variações negrito/itálico.
- **Paleta de Cores**:
  - Fundo quase preto `#080808` e texto creme `#ebdbb2` característico do Gruvbox.
  - Seleção com fundo `#504945` e links em azul `#83a598` com sublinhado ondulado (`url_style curly`).
- **Janela e Comportamento**:
  - Sem barra de título (`hide_window_decorations yes`), padding interno de `15px`, fecha sem pedir confirmação (`confirm_os_window_close 0`) e resolução inicial `1920x1080`.
  - Cursor em formato de barra (`beam`) piscando a cada `0.5s` e sino de áudio desativado (`enable_audio_bell no`).
- **Barra de Abas**:
  - Posicionada na parte inferior (`tab_bar_edge bottom`), estilo `powerline` inclinado (`slanted`), exibida apenas quando há 2 ou mais abas abertas (`tab_bar_min_tabs 2`).

---

## 2. Ghostty (`ghostty/.config/ghostty/config`)

Configuração enxuta para o terminal **Ghostty**:
- **Tema e Transparência**: Usa o tema integrado `Argonaut` com opacidade de fundo `background-opacity = 0.78`.
- **Fonte**: `MonoidNerdFontMono` tamanho `12`.
- **Janela e Cursor**:
  - Abre maximizado (`maximize = true`) e sem decorações de janela (`window-decoration = none`).
  - Cursor em bloco vazado (`cursor-style = block_hollow`).
  - Histórico de rolagem de `10000` linhas (`scrollback-limit = 10000`) e `shell-integration = none` para não interferir no cursor do Zsh/Tmux.
