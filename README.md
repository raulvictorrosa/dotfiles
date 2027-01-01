# 🏠 Dotfiles

A comprehensive collection of configuration files for a productive development environment, featuring modern terminal tools, text editors, and window management.

## 🌟 Currently Recommended Setup (macOS)

The following tools are actively used and recommended for the best experience:

- **📝 Editors**: Neovim, Zed, VS Code
- **🪟 Window Management**: Vorssaint, skhd (Aerospace and Borders tracked but currently unused)
- **📊 System Monitoring**: SketchyBar
- **📁 File Navigation**: Yazi
- **🕰️ History**: Atuin
- **🔄 Multiplexer**: herdr (tmux tracked but currently unused)
- **🗂️ Session Management**: herdr-plus/sessionizer/navigator
- **✨ Terminal**: Ghostty
- **🐭 Mouse**: LinearMouse
- **📦 Tools**: Mise, Homebrew
- **🤖 AI**: Claude Code, GitHub Copilot CLI, OpenCode

## ✨ What's Inside

### 🛠️ Core Tools

- **Terminal**: Ghostty (recommended), Kitty, WezTerm configurations; Alacritty (reference only)
- **Shell**: Zsh with Antidote and Starship — a few individual oh-my-zsh plugins (`git`, `vi-mode`, `eza`, `tmux`, `tmuxinator`) loaded standalone, no framework
- **Multiplexer**: tmux with TPM plugin manager, config split under `tmux/.config/tmux/conf.d/` (options/bindings/statusbar/plugins), bindings adapted from [omarchy](https://github.com/basecamp/omarchy)'s tmux.conf — currently unused in favor of herdr, see "Session & Workspace Management" below
- **File Management**: Atuin (history), Yazi (directory navigation)

### 🗂️ Session & Workspace Management

herdr is the tool in use; the tmuxinator config is still tracked but unused:

- **tmuxinator**: one YAML per project in `tmuxinator/.config/tmuxinator/` (via the `omz` plugin: `txs`/`txo`/`txn`/`txl` aliases). Start with `tmuxinator start <name>` or `txs <name>`.
- **herdr**: agent-aware terminal multiplexer, config in `herdr/.config/herdr/`. Four plugins installed:
  - [herdr-plus](https://github.com/cloudmanic/herdr-plus) — the tmuxinator equivalent: one TOML per project in `plugins/config/cloudmanic.herdr-plus/projects/`, plus a quick-actions fuzzy launcher. Bound to `prefix+up` (projects) / `prefix+down` (quick actions) — herdr's own prefix, default `ctrl+b` — or headlessly with `herdr-plus open <name>`.
  - [herdr-sessionizer](https://github.com/andrewchng/herdr-sessionizer) — fzf-style picker over arbitrary project roots / git worktrees, bound to `prefix+f` (`prefix+shift+f` for the worktree picker).
  - [herdr-navigator](https://github.com/thanhdat77/herdr-navigator) — unified fuzzy "jump to anything" (workspaces, agents, projects, sessions, dirs, actions) with a preview toggle, bound to `prefix+t`.
  - [herdr-lazy](https://github.com/natori-hrj/herdr-lazy) — declarative plugin manager for the other three: `plugins/config/herdr-lazy/plugins.list` (tracked) declares the set, `plugins.lock` (tracked) pins commits. Manage pane bound to `prefix+shift+l`. On a new machine: `herdr plugin install natori-hrj/herdr-lazy --yes`, then `herdr-lazy sync` (see that file for the binary-path trick — it isn't on `PATH`).
- **herdr-app** (desktop GUI, separate from the TUI above): only `settings.json` and `themes/` are tracked in `herdr-app/.config/herdr-app/`; the rest of `~/.config/herdr-app` is app-managed and rewritten on start. The theme is `themes/catppuccin-mocha.json`, selected by the `theme` key in `settings.json` — swap that one value if a built-in Catppuccin ships later. If the app rewrites `settings.json` and breaks the symlink, re-stow.

Client-confidential project files (e.g. work projects outside personal ones) are kept on disk inside these same directories — visible via `ls`, but ignored via `.git/info/exclude` (local-only, never committed) instead of the tracked `.gitignore`, so their names never end up in git history.

### 🎨 Development Environment

- **Neovim**: LazyVim-based configuration with LSP support (recommended)
- **VS Code**: Modern editor with extensions (recommended)
- **Vim**: Classic Vim setup with vim-plug (reference)
- **Zed**: Modern code editor configuration (alternative)

### 🪟 Desktop & UI

- **Vorssaint**: Menu bar toolkit (macOS) — app switcher, window snapping/layouts and Dock previews; replaced AltTab and Rectangle
- **SketchyBar**: Custom menu bar with system monitors (macOS)
- **Borders**: Window border customization (macOS) — tracked but currently unused
- **LinearMouse**: Mouse acceleration customization (macOS)
- **Aerospace**: Tiling window manager (macOS) — tracked but currently unused; still in beta and was causing lag, may revisit later
- **Amethyst**: Alternative tiling window manager (macOS - reference only)

👆 _[Quick setup: Jump to installation guide](#installation)_

### 📦 Package Management

- **Homebrew**: Centralized package management via Brewfile (macOS)
- **Mise**: Development tool version management

### 🤖 AI Tools

- **Agent CLIs and apps**: GitHub Copilot CLI and OpenCode come from the Brewfile; Zed's external agents are set up in `zed/.config/zed/settings.json`

### 🔧 Additional Tools

- **Git**: Portable gitconfig with machine-local identity override pattern
- **Lazygit**: Terminal UI for git
- **K9s**: Kubernetes cluster management
- **btop**: System monitor, Catppuccin Mocha theme (official [catppuccin/btop](https://github.com/catppuccin/btop) theme file in `themes/`)
- **Hunk** / **Television**: Diff viewer and fuzzy finder configs
- **Shiki**: Terminal note-taking app, Yazi-inspired three-pane layout, git-backed notebooks
- **SKHD**: Hotkey daemon for app toggles (Chrome, Zed, Ghostty/Neovim, Finder, Spotify, btop) — window snapping is handled separately by Vorssaint, not a tiling window manager
- **Witr**: Traces a running process/port/container/file back to what started it

## 🚀 Quick Start

### Prerequisites

- macOS or Linux (configs support both platforms)
- `curl`; on macOS the installer sets up [Homebrew](https://brew.sh/) when needed, on Linux it uses `pacman`, `apt-get` or `dnf`

### One-line install

```bash
curl -fsSL https://raw.githubusercontent.com/raulvictorrosa/dotfiles/main/install.sh | bash
```

[`install.sh`](install.sh) clones the repo to `~/dotfiles` (override with `DOTFILES_DIR`), installs Git and Stow if missing (with Homebrew on macOS, or `pacman`, `apt-get` or `dnf` on Linux), links the packages and creates `git/.config/git/config.local` from the example. Running it again is safe: an existing clone is reused and **not** pulled. It never replaces config files that already exist on your machine; packages with conflicts are listed at the end so you can move the files and run it again.

The script links **configs**; it does not install the programs that read them. Apart from Git, Stow and Homebrew, software comes only from the Brewfile (`--brew`, macOS). On macOS it also builds `skhd-utils` with `mise run skhd-build`, which needs mise and the Xcode Command Line Tools; without them it prints a warning and carries on.

Only macOS and Linux are supported: on Windows shells such as Git Bash, MSYS2 or Cygwin the script stops before changing anything. WSL identifies itself as Linux, so it is treated as Linux (not tested).

Configs are linked into `$XDG_CONFIG_HOME` when it is set to an absolute path, and into `~/.config` otherwise. Some macOS apps may only read `~/.config`, so keep the default there unless you have checked yours. Unused configs (aerospace, borders, tmux, tmuxinator) are not linked; link one with `stow <name>`.

To also install everything in the Brewfile (macOS; large, includes GUI apps):

```bash
curl -fsSL https://raw.githubusercontent.com/raulvictorrosa/dotfiles/main/install.sh | bash -s -- --brew
```

Piping to a shell runs whatever is on `main` at that moment. To read it first, or to preview what would be linked, use the manual clone:

```bash
git clone https://github.com/raulvictorrosa/dotfiles.git ~/dotfiles
```

```bash
~/dotfiles/install.sh --dry-run
```

`--dry-run` requires Stow to be installed already.

### Manual installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/raulvictorrosa/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   ```

2. **Install packages via Homebrew** (includes Stow)

   ```bash
   brew bundle install --file=brew/Brewfile
   ```

3. **Create symlinks using Stow**

   ```bash
   # Keep these as real directories, so apps don't write runtime files into the repo
   # (this assumes the default ~/.config; install.sh also handles a custom XDG_CONFIG_HOME)
   mkdir -p ~/.config/herdr ~/.config/herdr-app/themes

   stow atuin btop ghostty git herdr herdr-app hunk k9s lazygit mise nvim shiki starship television yazi zed zsh  # macOS and Linux
   stow linearmouse skhd  # macOS only
   mise run skhd-build    # macOS only: compiles the helpers the skhd hotkeys call

   # Git: copy the local identity template, then fill in your name and email
   cp git/.config/git/config.local.example git/.config/git/config.local
   ```

   Avoid `stow */`: it would also link unused configs, and `sketchybar/` is not laid out for Stow yet (its files are not under `.config/sketchybar/`, so they would land directly in `$HOME`).

4. **Restart your shell**

   ```bash
   exec zsh
   ```

## 📁 Directory Structure

```text
├── aerospace/          # Tiling window manager (macOS, tracked but currently unused — beta lag)
├── alacritty/         # GPU-accelerated terminal emulator (uninstalled, kept for reference)
├── amethyst/          # Alternative tiling window manager (macOS - unused, kept for reference)
├── atuin/             # Shell history manager
├── borders/           # Window border customization
├── brew/              # Package management (mainly for macOS)
│   ├── Brewfile       # All installed packages/apps
│   └── README.md      # Package management guide
├── btop/              # System monitor (terminal)
├── git/               # Git config (portable; identity goes in ~/.config/git/config.local)
├── ghostty/           # Terminal emulator
├── herdr/             # Agent-aware multiplexer config + herdr-plus/sessionizer plugin projects
├── herdr-app/         # Herdr desktop app: settings + Catppuccin Mocha theme
├── hunk/              # Diff viewer
├── k9s/               # Kubernetes cluster manager
├── kitty/             # Terminal emulator
├── lazygit/           # Terminal UI for git
├── linearmouse/       # Mouse settings (macOS)
├── mise/              # Development tool version manager
├── nvim/              # Neovim editor configuration
├── shiki/             # Terminal note-taking app (git-backed notebooks)
├── sketchybar/        # Custom menu bar (macOS)
├── skhd/              # Hotkey daemon for app toggles (macOS)
├── starship/          # Prompt config (starship, minimal built-in defaults)
├── television/        # Fuzzy finder
├── tests/             # Shell checks: zsh tests/xdg-linux.test.zsh
├── tmux/              # Terminal multiplexer (tmux.conf sources conf.d/*.conf)
├── tmuxinator/        # Per-project tmux session layouts (YAML)
├── vim/               # Classic Vim configuration
├── wezterm/           # Terminal emulator
├── zed/               # Modern code editor
├── yazi/              # Terminal file manager
├── zsh/               # Zsh shell configuration
└── install.sh         # Bootstrap script: clone + Stow
```

## 🎯 Key Features

### Shell Experience

- **Catppuccin** as the theme (mostly Mocha, with Latte as the light variant in Ghostty, Zed
  and Yazi)
- **Starship** prompt with git integration
- **Antidote** for static, fast plugin management (replacing Zinit)
- **VI mode** enabled in zsh
- **Smart history** with Atuin
- **Directory navigation** with Yazi file manager

### Development Setup

- **Modern text editing** with Neovim + LazyVim
- **Multiple terminal options** (Ghostty, Kitty, WezTerm; Alacritty kept for reference)
- **Window snapping and app switcher** with Vorssaint, app-toggle hotkeys with skhd (macOS) — Aerospace tracked for later, currently unused (beta lag)
- **Kubernetes management** with K9s
- **Version management** with Mise

### System Integration

- **Custom menu bar** with SketchyBar showing system stats (macOS)
- **Window borders** for better visual separation (macOS, currently unused)
- **App-toggle hotkeys** built into skhd (macOS)
- **Cross-platform package management** with Homebrew/system package managers

## ⚙️ Configuration Highlights

### Git Configuration

Portable setup that works across machines with different identities. Config
lives under `$XDG_CONFIG_HOME/git/` (native git XDG fallback — only used
when `~/.gitconfig` doesn't exist, which is why it's important not to
recreate one):

- `git/.config/git/config` — shared settings: Hunk pager in split view (delta still colors
  `git add -p`), default branch, merge strategy
- `git/.config/git/ignore` — global ignores (`.DS_Store`, swap files)
- `~/.config/git/config.local` — machine-specific identity, **not committed**

On a new machine, after `stow git`:

```bash
cp ~/dotfiles/git/.config/git/config.local.example ~/.config/git/config.local
# edit with your name and email
```

The shared config includes `[include] path = config.local`, resolved next to the config file, so git picks up identity automatically.

### Machine-local environment variables

Variables that belong to one machine (work project IDs, local paths, tokens) go in `~/.config/zsh/.zshenv.local`. The tracked `.zshenv` sources it when it exists, and Git ignores it, the same pattern as `config.local` for the Git identity.

### macOS Gotchas

**tmux prefix (`C-Space`) doesn't fire.** macOS reserves `Ctrl+Space` /
`Ctrl+Option+Space` system-wide for switching input sources — it never
reaches the terminal. Disable it in **System Settings → Keyboard →
Keyboard Shortcuts → Input Sources** (uncheck "Select the previous input
source" and "Select next input source"), or from the CLI:

```bash
/usr/libexec/PlistBuddy -c "Set :AppleSymbolicHotKeys:60:enabled false" ~/Library/Preferences/com.apple.symbolichotkeys.plist
/usr/libexec/PlistBuddy -c "Set :AppleSymbolicHotKeys:61:enabled false" ~/Library/Preferences/com.apple.symbolichotkeys.plist
killall SystemUIServer cfprefsd
```

### XDG Base Directory Compliance

Tools already managed by this repo are kept XDG-compliant where the tool
supports it (this is a scoped pass over dotfiles-managed tools, not a
machine-wide reorg):

- **zsh**: `XDG_*` variables already set by the machine are kept; the usual defaults apply otherwise.
- **zsh**: the `XDG_*` variables and the history settings live in
  `zsh/.config/zsh/.zshenv`, sourced by _every_ zsh invocation — not just
  interactive ones, unlike `.zshrc`. Shell history lives at
  `$XDG_STATE_HOME/zsh/history` instead of `~/.zsh_history`.
- **zsh**: `HISTFILE`, `HISTSIZE` and `SAVEHIST` are not exported. When they
  were, a Bash started from zsh used the zsh history file, and could cut it down
  to its own size limit. A command that reads `HISTFILE` from the environment
  needs it passed, for example `HISTFILE="$HISTFILE" atuin import zsh`.
- **git**: config relocated to `$XDG_CONFIG_HOME/git/` (see Git Configuration
  above) instead of `~/.gitconfig`.
- **atuin, mise, lazygit, yazi, nvim, tmux**: already XDG-compliant natively
  (config under `.config/`, data/state/cache under their respective XDG dirs)
  — no changes needed.

#### Moved out of `$HOME` on macOS and Linux

| Old path               | New path                             | Set by                    |
| ---------------------- | ------------------------------------ | ------------------------- |
| `~/.lesshst`           | `$XDG_STATE_HOME/lesshst`            | `LESSHISTFILE`            |
| `~/.node_repl_history` | `$XDG_STATE_HOME/node_repl_history`  | `NODE_REPL_HISTORY`       |
| `~/.npm`               | `$XDG_CACHE_HOME/npm`                | `NPM_CONFIG_CACHE`        |
| `~/.nuget/packages`    | `$XDG_CACHE_HOME/nuget/packages`     | `NUGET_PACKAGES`          |
| `~/.fzf.zsh`           | `$XDG_CONFIG_HOME/fzf/fzf.zsh`       | `source` line in `.zshrc` |
| `~/.ideavimrc`         | `$XDG_CONFIG_HOME/ideavim/ideavimrc` | read natively by IdeaVim  |
| `~/.condarc`           | `$XDG_CONFIG_HOME/conda/.condarc`    | read natively by conda    |

The variables live in `zsh/.config/zsh/.zshenv`, and a value already set is
kept. Apps opened from the Dock may not see them and can create the old cache
folders again.

The installer does not move existing files. To move them, open a new terminal so
the variables are set, then run only the lines for the paths you have. `mv -n`
does not overwrite and may not say so: if the old path is still there
afterwards, the new file already existed, so compare the two.

```bash
mv -n ~/.lesshst "$LESSHISTFILE"
mv -n ~/.node_repl_history "$NODE_REPL_HISTORY"
mkdir -p "$NUGET_PACKAGES" && rmdir "$NUGET_PACKAGES" && mv ~/.nuget/packages "$NUGET_PACKAGES"
mkdir -p "$XDG_CONFIG_HOME/fzf" && mv -n ~/.fzf.zsh "$XDG_CONFIG_HOME/fzf/fzf.zsh"
mkdir -p "$XDG_CONFIG_HOME/ideavim" && mv -n ~/.ideavimrc "$XDG_CONFIG_HOME/ideavim/ideavimrc"
mkdir -p "$XDG_CONFIG_HOME/conda" && mv -n ~/.condarc "$XDG_CONFIG_HOME/conda/.condarc"
```

`~/.npm` is only a cache: npm fills the new folder as needed. Delete the old one
after closing every app that runs something from it. After moving NuGet packages,
run `dotnet restore` in existing projects. `.zshrc` still loads `~/.fzf.zsh`
until the new file exists. On a new Mac, this creates it without editing `.zshrc`:

```bash
"$(brew --prefix)/opt/fzf/install" --xdg --key-bindings --completion --no-update-rc
```

#### More settings on Linux

`zsh/.config/zsh/xdg-linux.zsh` is loaded only on Linux. Many of these folders
hold keys, logins or toolchains, so each setting applies only when the new
location already exists **or** nothing is at the old one. A variable that is
already set is left alone. A new machine therefore uses the XDG paths, and
existing data stays visible. Docker is stricter: while `~/.docker` exists, it
moves only once `$XDG_CONFIG_HOME/docker/config.json` does, because rootless
Docker uses that folder for `daemon.json`.

| Old path            | New path                         | Set by                   |
| ------------------- | -------------------------------- | ------------------------ |
| `~/.cargo`          | `$XDG_DATA_HOME/cargo`           | `CARGO_HOME`             |
| `~/.rustup`         | `$XDG_DATA_HOME/rustup`          | `RUSTUP_HOME`            |
| `~/.gradle`         | `$XDG_DATA_HOME/gradle`          | `GRADLE_USER_HOME`       |
| `~/.dotnet`         | `$XDG_DATA_HOME/dotnet/.dotnet`  | `DOTNET_CLI_HOME`        |
| `~/.sonarlint`      | `$XDG_DATA_HOME/sonarlint`       | `SONARLINT_USER_HOME`    |
| `~/.android`        | `$XDG_DATA_HOME/android`         | `ANDROID_USER_HOME`      |
| `~/.docker`         | `$XDG_CONFIG_HOME/docker`        | `DOCKER_CONFIG`          |
| `~/.kube/config`    | `$XDG_CONFIG_HOME/kube/config`   | `KUBECONFIG`             |
| `~/.kube/cache`     | `$XDG_CACHE_HOME/kube`           | `KUBECACHEDIR`           |
| `~/.azure`          | `$XDG_DATA_HOME/azure`           | `AZURE_CONFIG_DIR`       |
| `~/.azure-devops`   | `$XDG_CACHE_HOME/azure-devops`   | `AZURE_DEVOPS_CACHE_DIR` |
| `~/.gnupg`          | `$XDG_DATA_HOME/gnupg`           | `GNUPGHOME`              |
| `~/.npmrc`          | `$XDG_CONFIG_HOME/npm/npmrc`     | `NPM_CONFIG_USERCONFIG`  |
| `~/.terminfo`       | `$XDG_DATA_HOME/terminfo`        | `TERMINFO`               |
| `~/.python_history` | `$XDG_STATE_HOME/python_history` | `PYTHON_HISTORY` (3.13+) |
| `~/.vim/plugged`    | `$XDG_DATA_HOME/vim/plugged`     | `vimrc`                  |
| `~/.viminfo`        | `$XDG_STATE_HOME/vim/viminfo`    | `vimrc`                  |

When the new Cargo or .NET location is in use, its folder of installed programs
is added to `PATH`. The Vim rows follow the same rule inside `vimrc`; the
installer does not link the `vim` package. To check the rules on any system:

```bash
zsh tests/xdg-linux.test.zsh
```

Things to know:

- Only programs started from zsh are sure to see these variables. Graphical apps
  and systemd services may keep using the old paths. If one creates an old folder
  before the new one exists, new sessions go back to the old path.
- When `gpg` is installed and `~/.gnupg` is absent, zsh creates the new GnuPG
  home with mode `0700`, because `gpg` does not create a custom home. A custom
  home also has its own agent sockets: update anything that points to the default
  ones, such as `SSH_AUTH_SOCK` (see `gpgconf --list-dirs`).
- `adb` 37.0.1 writes its keys to `~/.android` even with `ANDROID_USER_HOME` set.
- Run the rustup installer with `--no-modify-path`, so it does not edit the shell
  startup files tracked here.

To switch a machine that already has data, close the tool, move its files to the
new path and open a new terminal. For .NET, also move `~/.nuget/NuGet` to
`$XDG_DATA_HOME/dotnet/.nuget/NuGet`. Other configs may point to the old path in
full, such as `~/.cargo/bin`; update them too. The history and cache variables in
the first table apply on Linux without this check.

Most paths follow what [xdg-ninja](https://github.com/b3nj5m1n/xdg-ninja) 0.2.0.2
suggests. The differences:

- **kube:** it lists `~/.kube` as unsupported. `KUBECONFIG` and `KUBECACHEDIR`
  move the config and the cache only. `KUBECACHEDIR` is not in the `kubectl`
  reference page; the local `kubectl` uses it as the `--cache-dir` default.
- **Python:** `PYTHON_HISTORY` replaces its startup script.
- **terminfo:** `TERMINFO_DIRS` is not set. With `TERMINFO` alone, Debian still
  finds the system entries. A terminal that sets `TERMINFO` keeps its value.
- **adb:** its suggested alias is not used, because it changes `HOME` for `adb`.
- **npm and NuGet:** the cache is set with a variable instead of `npmrc`, and the
  NuGet folder is named `nuget/packages`.

#### Still outside XDG

A Mac cannot be made fully XDG. XDG is a freedesktop.org convention; native
macOS apps keep their data in `~/Library`, as Apple's guidelines ask.

**The Linux settings are not applied on macOS.** Most of these tools accept the
same variables there. What held them back on the Mac used for this setup:

- **Cargo, rustup:** MCP server configs, mise's Rust links and the Bash startup
  files point to `~/.cargo` in full.
- **GnuPG, kube, Docker, Azure, `.npmrc`:** they can hold keys or logins, or
  belong to container tools. Apps opened from the Dock may not see the variable.
- **.NET:** `DOTNET_CLI_HOME` also moves where `NuGet.Config` is read from, so
  the terminal and Dock apps could end up reading different files.
- **SonarLint:** the VS Code extension uses the folder; it was not tested with
  the variable.
- **Gradle, Android:** not verified. No `gradle` command was found, and `adb`
  keeps its keys in `~/.android` anyway.
- **terminfo, Vim:** nothing but an empty folder in `~/.terminfo`; `~/.vim` and
  `~/.viminfo` stay as they are.

**Not applied on any system:**

- **Bash:** only zsh is configured here. xdg-ninja lists no way to move
  `~/.bashrc`, `~/.bash_profile` and the other Bash startup files.
  `~/.bash_history` and `~/.fzf.bash` can move, but that needs Bash settings,
  which this repository does not manage.
- **`~/.profile`:** other shells can read it too. xdg-ninja advises against
  moving it if you are not sure it is unused.
- **Apple Terminal sessions:** they already follow `ZDOTDIR`.
  `SHELL_SESSIONS_DISABLE=1` only turns the feature off.
- **CUPS** (`~/.cups`): xdg-ninja suggests `$XDG_CONFIG_HOME/cups`, but neither
  the CUPS `client.conf` manual nor its changelog mentions that path.
- **No setting according to xdg-ninja:** `~/.anydesk`, `~/.bun`, `~/.sdirs`,
  `~/.mongodb`, `~/.swiftpm`, `~/.vscode`, `~/.net`,
  `~/.conda/environments.txt` and, on macOS, `~/.trash`.
- **AI tools** (`~/.claude`, `~/.codex` and similar): not covered here.

**Stays in `$HOME`:**

- `~/.zshenv`: it points zsh to `ZDOTDIR` (kept as a Stow link).
- `~/.ssh`: OpenSSH expects it there.
- `~/Library`, `~/.Trash`, `~/.DS_Store`, `~/.CFUserTextEncoding`: managed by
  macOS.

**Possible leftovers:** `~/.zsh_history` and `~/.zsh_sessions` may predate the
current setup; check their content before deleting them.

### SketchyBar Features

- CPU and memory monitoring
- Network usage display
- Battery status
- Calendar integration
- Media controls
- Custom app icons

### Neovim Setup

- LazyVim as the base configuration
- LSP support for multiple languages
- Inlay hints (inline types and parameter names) start hidden; toggle them with `<leader>uh`
- Hybrid (relative) line numbers in the editor and in the Snacks file explorer

### Terminal Features

- Catppuccin in Ghostty (Latte in light mode, Mocha in dark mode)
- JetBrains Mono Nerd Font
- Custom font sizes and settings optimized for each terminal

## 🔄 Maintenance

### Updating Packages

```bash
# Update Homebrew packages
cd ~/dotfiles/brew
brew bundle install --cleanup

# Update Brewfile with new packages
brew bundle dump --force
```

### Sync Configurations

After making changes to any config:

```bash
cd ~/dotfiles
git add <files>  # add files explicitly: this repo is public
git commit -m "Update configurations"
git push
```

## 🤝 Contributing

Feel free to:

- Fork this repository
- Submit pull requests for improvements
- Open issues for bugs or feature requests
- Share your own customizations

## 📝 Notes

- Configurations support both macOS and Linux environments
- Some platform-specific tools (Aerospace, SketchyBar, LinearMouse) are macOS-only
- Font requirements: JetBrains Mono Nerd Font (installed via package manager)
- Vorssaint + skhd currently handle window management on macOS; Aerospace is tracked in the Brewfile/repo but not in use (still in beta, was causing lag)
- **If you do switch to Aerospace**: it disables macOS native word navigation (Option+arrow keys) due to hotkey conflicts

## 📚 Useful Commands

```bash
# Reload zsh configuration
source ~/.zshrc

# Restart Aerospace (macOS window manager, if you're using it instead of Vorssaint)
aerospace reload-config

# Rebuild SketchyBar (macOS)
sketchybar --reload

# View tmux sessions
tmux list-sessions

# Open file with default editor (nvim)
$EDITOR filename

# Stow/unstow configurations
stow zsh nvim tmux  # Link specific configs
stow -D zsh         # Unlink zsh config
```

---

**Happy coding!** 🎉
