# Zsh (`zsh/.zshrc`)

Configuração completa e otimizada do **Zsh**, projetada para abrir instantaneamente, com visual **Tokyo Night**, **Vi-Mode Híbrido** e autocompletar avançado com **FZF-Tab**.

---

## Principais Recursos do `.zshrc`

### 1. Variáveis de Ambiente, PATH e Startup Rápido
- Define `nvim` como `EDITOR` e `VISUAL` padrão e `KEYTIMEOUT=1` (10ms) para transição instantânea entre modos do Vi.
- Configura o **Linuxbrew** (`/home/linuxbrew/.linuxbrew`) diretamente via variáveis estáticas em vez de rodar `eval "$(brew shellenv)"`, economizando dezenas de milissegundos na abertura do shell.
- Usa `typeset -U path PATH` para garantir que não existam diretórios duplicados no `PATH` (incluindo `~/.local/bin`, `~/.local/share/bob/nvim-bin`, `~/go/bin`, `~/.cargo/bin` e `~/anaconda3/bin`).

### 2. Lazy-Load do Conda / Mamba
- O script de inicialização padrão do Anaconda costuma deixar o terminal lento ao abrir.
- Aqui, `conda` e `mamba` são definidos como funções leves (*wrappers*): apenas na primeira vez que você digita `conda ...` na sessão, a função `_lazy_conda_init` carrega o ambiente real do Conda e executa seu comando.

### 3. Histórico Inteligente e Navegação
- Histórico de 50.000 linhas (`~/.zsh_history`) compartilhado em tempo real entre todas as abas do Tmux (`SHARE_HISTORY`), ignorando comandos duplicados ou iniciados com espaço (`HIST_IGNORE_SPACE`).
- `AUTO_CD` e `AUTO_PUSHD`: digitar apenas o nome de uma pasta entra nela automaticamente e empilha o diretório anterior.

### 4. Gerenciador Próprio de Plugins (Zero Overhead)
Sem depender de frameworks pesados como Oh-My-Zsh, a função `_ensure_zsh_plugin` clona automaticamente os plugins em `~/.local/share/zsh/plugins` caso ainda não existam:
- **`zsh-users/zsh-completions`**: Completações extras para dezenas de ferramentas CLI.
- **`Aloxaf/fzf-tab`**: Substitui o menu de `<Tab>` padrão por um popup interativo do FZF nas cores Tokyo Night, com **preview de diretórios (`ls -la`)** ao usar `cd`/`z` e **preview das primeiras 100 linhas do arquivo** ao usar `nvim`, `cat`, `less`, `head` ou `tail`.
- **`marlonrichert/zsh-autocomplete`**: Alternativa opcional de menu dropdown em tempo real; você pode alternar entre o modo padrão (`fzf-tab`) e o modo live a qualquer momento com os comandos `autocomplete-live` e `autocomplete-fzf`.
- **`zsh-users/zsh-autosuggestions`**: Sugere comandos em cinza escuro (`#565f89`) com base no seu histórico enquanto você digita.
- **`zdharma-continuum/fast-syntax-highlighting`**: Colore comandos válidos, flags e caminhos em tempo real.
- **`zsh-users/zsh-history-substring-search`**: Permite digitar parte de um comando e apertar `↑`/`↓` (ou `k`/`j` no modo Normal) para filtrar apenas entradas do histórico que contêm aquele trecho.

### 5. Vi-Mode Híbrido
- Habilita `bindkey -v` alterando o formato do cursor automaticamente: **barra fina (`|`)** no modo Insert e **bloco cheio (`█`)** no modo Normal.
- Pressionar `v` no modo Normal (ou `Ctrl+X Ctrl+E` no modo Insert) abre o comando atual dentro do **Neovim** para edição completa (`edit-command-line`).
- **Por que Híbrido?** Mesmo estando em Vi-Mode, todos os atalhos clássicos de terminal Emacs/Readline continuam funcionando no modo Insert (`Ctrl+A` início da linha, `Ctrl+E` fim da linha, `Ctrl+W` apaga palavra, `Ctrl+U` apaga linha, `Ctrl+L` limpa a tela).

### 6. Prompt Tokyo Night de 1 Linha e Aliases
- **Esquerda (`PROMPT`)**: Mostra o ambiente Python/Conda ativo em verde, os últimos 2 níveis do diretório atual em azul (`#7aa2f7`), a branch do Git em roxo (`#bb9af7`) com `*` amarelo se houver arquivos modificados, e o símbolo `❯` (ciano se o último comando deu certo, vermelho se falhou, ou `❮` roxo no modo Normal).
- **Direita (`RPROMPT`)**: Mede o tempo de execução de cada comando via `zsh/datetime` e exibe o tempo decorrido (ex: `󱎫 4s`) apenas se o comando demorar 2 segundos ou mais.
- **Aliases principais**: `v` (`nvim`), `lg` (`lazygit`), `ff` (`fastfetch`), `c` (`clear`), `reload` (recarrega o `.zshrc`), atalhos de Git (`gs`, `ga`, `gc`, `gp`, `gl`, `gd`, `glog`) e a função `mkcd <pasta>` (cria a pasta e já entra nela).
- **Auto-Fastfetch**: Ao abrir o primeiro terminal com espaço suficiente (`>= 80x18`), executa automaticamente o `fastfetch` uma única vez por sessão.
