# Fastfetch (`fastfetch/.config/fastfetch/`)

Configuração personalizada do **Fastfetch** com temática **Jujutsu Kaisen (Satoru Gojo)** e paleta de cores RGB **Tokyo Night**.

---

## Arquivos

- `config.jsonc`: Definição do layout em caixas Unicode, cores True Color (`38;2;R;G;B`), barras de progresso e módulos do sistema.
- `gojo.png`: Imagem renderizada na lateral esquerda do terminal usando o protocolo gráfico **Sixel** (`width: 24`, mantendo proporção).

---

## Estrutura Visual dos Módulos (`config.jsonc`)

O painel à direita da imagem é desenhado como uma tabela com bordas arredondadas (`╭─┬─╮` / `╰─┴─╯`) dividida em **cabeçalho**, **3 seções principais** e **rodapé**:

1. **Cabeçalho (`◉ 虚式「茈」` - Hollow Purple)**:
   - **Sorcerer (`title`)**: Exibe `usuário@hostname` em ciano e roxo.
   - **Domain (`datetime`)**: Exibe a data e a hora atuais formatadas (`YYYY-MM-DD • HH:MM:SS`).
2. **Seção 1 — `󰈈 SIX EYES // SYSTEM` (Ciano `#7dcfff`)**:
   - **Distro (`os`)**: Nome, versão e arquitetura da distribuição Linux.
   - **Kernel (`kernel`)**: Versão do kernel Linux/WSL2.
   - **Packages (`packages`)**: Total de pacotes instalados.
   - **Uptime (`uptime`)**: Tempo de atividade do sistema.
3. **Seção 2 — `󰆍 LIMITLESS // ENV` (Azul `#7aa2f7`)**:
   - **Shell (`shell`)**: Nome e versão do shell ativo (ex: Zsh).
   - **Terminal (`terminal`)**: Emulador de terminal ou multiplexador em uso.
   - **Font (`terminalfont`)**: Fonte ativa no terminal e seu tamanho.
   - **WM / DE (`wm`)**: Gerenciador de janelas e protocolo gráfico (Wayland/X11/WSLg).
4. **Seção 3 — `󰓅 REVERSAL // HARDWARE` (Vermelho `#f7768e` & Roxo `#bb9af7`)**:
   - **Machine (`host`)**: Modelo da máquina/placa-mãe.
   - **CPU (`cpu`)**: Processador, contagem de threads e frequência máxima.
   - **GPU (`gpu`)**: Placa de vídeo detectada.
   - **Memory (`memory`)**: Uso de RAM com barra de progresso visual (`[━━━━────────]`).
   - **Disk (`disk`)**: Uso da partição raiz `/` com barra de progresso visual.
   - **Local IP (`localip`)**: Endereço IP local compacto.
5. **Rodapé**:
   - Mostra os círculos da paleta de cores Tokyo Night ao lado da frase *"Throughout Heaven and Earth"*.
