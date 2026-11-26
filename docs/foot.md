# Foot Terminal (`foot/.config/foot/foot.ini`)

Configuração do **Foot**, um emulador de terminal Wayland extremamente leve e rápido, customizado com a paleta **Tokyo Night Ultra-Dark**.

---

## Detalhes da Configuração (`foot.ini`)

### 1. Tipografia e Janela (`[main]` & `[csd]`)
- **Fonte**: `MonoidNerdFontMono-Regular:size=14` (presente na pasta `fonts/` do repositório).
- **Espaçamento interno**: `pad=15x15` pixels para dar respiro visual ao redor do texto e da barra do Tmux/Neovim.
- **Modo inicial**: `initial-window-mode=maximized` (abre sempre maximizado).
- **Decorações (`[csd]`)**: `preferred=none` oculta a barra de título superior para um visual limpo em tela cheia.

### 2. Cursor (`[cursor]`)
- **Formato**: `style=beam` (barra vertical fina) com `blink=yes` (piscante), combinando com o indicador de modo Insert do Zsh e do Neovim.

### 3. Paleta Tokyo Night Ultra-Dark (`[colors-dark]`)
- **Transparência**: `alpha=0.80` (80% opaco, 20% translúcido).
- **Fundo Ultra-Dark (`#06060a`)**: Substitui o fundo azulado padrão do Tokyo Night por um tom quase preto (`#06060a`), pensado especialmente para telas IPS e sincronizado com o fundo do Neovim.
- **Cores temáticas**:
  - Texto principal (`foreground`): `#c0caf5`
  - Vermelho (*Reversal Red*): `#f7768e`
  - Azul (*Limitless Blue*): `#7aa2f7`
  - Roxo (*Hollow Purple*): `#bb9af7`
  - Ciano (*Six Eyes Cyan*): `#7dcfff`
  - Verde: `#9ece6a` | Amarelo/Laranja: `#e0af68`
  - Seleção de texto: fundo `#283457` com texto `#c0caf5`.
