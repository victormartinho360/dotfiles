# Shells Alternativos: Bash & Fish (`bash/` e `fish/`)

Além do **Zsh** (shell principal), o repositório mantém configurações para o **Bash** e para o **Fish Shell**.

---

## 1. Bash (`bash/.bashrc`)

Arquivo de configuração padrão do Bash (usado também por scripts interativos ou sessões de fallback):
- Carrega as definições globais de `/etc/bashrc` e scripts modulares de `~/.bashrc.d/*` (se existirem).
- Garante que `~/.local/bin` e `~/bin` estejam no início do `PATH`.
- **SDKMAN**: Inicializa o gerenciador de SDKs Java/Kotlin/Maven em `~/.sdkman/bin/sdkman-init.sh`.
- **Rust / Cargo**: Carrega o ambiente do Rust via `. "$HOME/.cargo/env"`.
- **Android SDK**: Define `ANDROID_HOME=$HOME/Android/Sdk` e adiciona `cmdline-tools/latest/bin`, `platform-tools` e `emulator` ao `PATH`.
- **Google Cloud SDK**: Carrega o `path.bash.inc` e o autocompletar `completion.bash.inc` do `gcloud` caso estejam instalados.

---

## 2. Fish Shell (`fish/.config/fish/`)

Configuração limpa e modularizada do **Fish Shell**, organizada na seguinte estrutura:

```text
fish/.config/fish/
├── config.fish                  # Inicialização principal (Vi-mode + Starship)
├── fish_plugins                 # Lista de plugins do gerenciador Fisher
├── fish_variables               # Variáveis universais e paleta de cores (Gruvbox)
├── completions/
│   └── fisher.fish              # Autocompletar do comando fisher
├── functions/
│   └── fisher.fish              # Implementação do gerenciador de plugins Fisher
└── conf.d/                      # Módulos carregados automaticamente na inicialização
    ├── 01_env.fish              # Variáveis de ambiente (JAVA_HOME, ANDROID_HOME, SDKMAN_DIR)
    ├── 02_path.fish             # Adição segura de diretórios ao PATH via fish_add_path
    ├── abbreviations.fish       # Abreviações que expandem ao digitar (ex: la -> ls -la)
    └── gcloud.fish              # Integração com Google Cloud SDK
```

### Destaques do Fish
- **`config.fish`**: Ativa os atalhos estilo Vim (`fish_vi_key_bindings`) e inicializa o prompt **Starship** (`starship init fish | source`) em sessões interativas.
- **`conf.d/01_env.fish` & `02_path.fish`**: Configuram de forma idempotente (usando `fish_add_path`) os caminhos do `~/.local/bin`, Cargo (`~/.cargo/bin`), Java via **JBang** (`~/.jbang/currentjdk`), **SDKMAN** e **Android SDK**.
- **`fish_plugins`**: Mantém o gerenciador `jorgebucaran/fisher` e o plugin `reitzig/sdkman-for-fish` para suporte ao SDKMAN dentro do Fish.
