# Outras Ferramentas: Helix, Zellij & GNOME (`helix/`, `zellij-layouts/`, `gnome/`)

Documentação dos arquivos de configuração complementares presentes no repositório.

---

## 1. Helix Editor (`helix/.config/helix/config.toml`)

Configuração minimalista para o editor modal de terminal **Helix**:
- **`theme = "base16_transparent"`**: Usa as cores ANSI do próprio terminal mantendo o fundo transparente.
- **Atalho no modo Insert**: Mapeia `"C-c" = "normal_mode"` para permitir voltar ao modo Normal com `Ctrl+c`.

---

## 2. Layout do Zellij para LeetCode (`zellij-layouts/leet_code.kdl`)

Arquivo de layout em formato **KDL** para o multiplexador de terminal **Zellij**, desenhado para sessões de prática de algoritmos:
- Abre uma aba chamada `leetcode` diretamente no diretório `~/Projects/leet-code/`.
- Cria um painel base chamado **`Runner`** (para compilar e testar as soluções) acompanhado da barra de status compacta `zellij:status-bar` (1 linha de altura).
- Abre automaticamente o **Neovim (`nvim .`)** em um **painel flutuante em tela cheia (`100% x 100%`)** já focado, permitindo alternar rapidamente entre o editor flutuante e o terminal `Runner` logo atrás.

---

## 3. Configurações do Desktop GNOME (`gnome/.gnome.conf`)

Arquivo de backup exportado pelo `dconf` (pode ser restaurado em uma instalação Linux com GNOME via `dconf load / < ~/.gnome.conf`):

### Aparência e Periféricos
- **Tema**: Modo escuro (`prefer-dark`) com tema GTK e ícones `Yaru-red-dark` e cor de destaque vermelha (`accent-color='red'`).
- **Teclado**: Delay curto de repetição (`delay=277`, `repeat-interval=6`), NumLock ativado e layout `us`.
- **Mouse e Touchpad**: Perfil de aceleração plano (`accel-profile='flat'`, sem aceleração artificial) e rolagem com dois dedos ativada no touchpad.
- **Energia**: Perfil de energia selecionado em `performance`.

### Principais Atalhos de Janela (`[org/gnome/desktop/wm/keybindings]`)
- `Super + q`: Fechar janela atual.
- `Super + m`: Maximizar / restaurar janela.
- `Super + b`: Abrir navegador web padrão.
- `Super + 1..4`: Ir para o Workspace 1 a 4.
- `Shift + Super + 1..4`: Mover janela atual para o Workspace 1 a 4.
- `Ctrl + Super + h / l`: Alternar para o Workspace à esquerda / direita.
- `Shift + Super + h / l`: Mover janela para o monitor à esquerda / direita.
- `Ctrl + Super + c`: Atalho do seletor de cores na tela (extensão `color-picker`).

### Extensões do GNOME Shell Configuradas
- `ubuntu-dock` / `dash-to-dock`: Dock posicionada na parte inferior (`BOTTOM`), ocultação inteligente (`dock-fixed=false`), opacidade `0.80` e ícones de `48px`.
- `tiling-assistant`: Ladrilhamento de janelas com `Super + Setas` e `Super + Teclado Numérico (KP_1..KP_9)`.
- `color-picker@tuberry`, `ding@rastersoft.com` e `run-or-raise@edvard.cz`.
