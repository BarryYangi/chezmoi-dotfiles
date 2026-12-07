# dotfiles

My personal dotfiles, managed with [chezmoi](https://www.chezmoi.io/).

## Quick Start

Install `chezmoi` using the recommended method for your platform, then initialize this repo and apply only the files you want. This repo does not provide installer scripts — it serves as a clean backup of my personal configuration and a reference for setting up macOS or Linux (e.g. Arch / Omarchy) machines.

```bash
chezmoi init BarryYangi/chezmoi-dotfiles
chezmoi apply
```

Works on both **macOS** and **Linux**.

### Apply Selectively

You can apply only specific configs instead of everything:

```bash
chezmoi apply ~/.config/ghostty  # Ghostty only
chezmoi apply ~/.config/nvim     # Neovim only
chezmoi apply ~/.config/yazi     # Yazi only
chezmoi apply ~/.zshrc           # zsh only
```

## What's Included

- **Shell**: `zsh` (`~/.zshrc`)
- **Terminals**: Ghostty, Kitty, WezTerm
- **Editors**: Neovim (AstroNvim), Zed, VS Code (backup), Cursor (backup)
- **CLI Tools**: Yazi, Zellij, Fastfetch, Btop
- **Dev Extras**: Bun (`~/.bunfig.toml`), Claude Code instructions (`~/.claude/CLAUDE.md`)

> Note: `~/.gitconfig` is intentionally excluded because it contains machine-specific credential helpers and private work-directory `includeIf` rules.

## Config Guide

- **`zsh`** (`~/.zshrc`): Shell aliases, functions, completions, and daily CLI workflow. Optional integrations (`hub`, `eza`, `zoxide`, `diff-so-fancy`, `oh-my-zsh`, `nvm`, `bun`, `lmstudio`) are guarded so missing tools degrade cleanly across macOS and Linux.
- **`nvim`** (`~/.config/nvim`): Editor config based on AstroNvim v7 (requires Neovim `>= 0.12`; `lazy-lock.json` tracked for reproducible plugin versions).
- **`yazi`** (`~/.config/yazi`): File manager config targeting Yazi `26.9.1`, using the standalone Catppuccin Mocha theme, system apps for media/PDF opening, and Neovim for text editing. Preview/extraction helpers: `ffmpeg`, `7zz` (7zip), `pdftoppm` (Poppler), `magick` (ImageMagick), `jq`. Plugins are declared declaratively in `package.toml` (third-party plugin sources are not vendored); run `ya pkg install` after applying.
- **`zellij`** (`~/.config/zellij`): Terminal multiplexer config with Tokyo Night theme and custom/tmux-friendly keybinds.
- **`fastfetch`** (`~/.config/fastfetch`): System info layout with random Kitty-protocol PNG logo and cross-platform OS Age calculation (supports both Linux GNU `stat` and macOS BSD `stat`).
- **`btop`** (`~/.config/btop`): System monitor config (`btop v1.4.8`) with Catppuccin Mocha theme.
- **`ghostty` / `kitty` / `wezterm`**: Terminal emulator configs (install the app manually first, then apply the matching config).
- **`zed` / `VS Code` / `Cursor`**: Editor configs. VS Code and Cursor are maintained as **single-source backups** under `.chezmoitemplates/vscode-settings.json` and `.chezmoitemplates/cursor-settings.json`, rendered automatically to `~/Library/Application Support/...` on macOS and `~/.config/...` on Linux without duplicating files.
- **`.bunfig.toml` & `.claude/CLAUDE.md`**: Bun registry preference and global Claude Code working instructions.

### Dependencies

Install only what is needed for the configs you actually use:

- **Shell**: `zsh`, `oh-my-zsh`, `spaceship-prompt`, `zsh-autosuggestions`, `zsh-syntax-highlighting`, `gh`, `fzf`, `zoxide`, `eza`, `diff-so-fancy` (optional: `hub`)
- **CLI Tools**: `neovim` (`nvim`), `yazi`, `zellij`, `fastfetch`, `btop`, `nvm`, `bun`
- **Yazi Preview Helpers**: `ffmpeg`, `7zz` (7zip), `pdftoppm` (Poppler), `magick` (ImageMagick), `jq`
- **Fonts**: `Maple Mono NF CN`, `Maple Mono NF` (plus `Annotation Mono` / `LXGW WenKai` for Zed/Cursor if desired)
- **Manual GUI Apps**: `ghostty`, `kitty`, `wezterm`, `zed`, `visual-studio-code`, `cursor`

### Recommended Modern CLI Extras

- `bat` for `cat`
- `fd` for `find`
- `rg` for `grep`
- `eza` for `ls`
- `zoxide` for smarter `cd`
- `btop` for `top`
- `jq` for JSON processing
- `tldr` for concise command examples
- `diff-so-fancy` (or `delta`) for cleaner `git diff`
- `lazygit` for a terminal Git UI
- `uv` for modern Python package and project management

## Supported Platforms

- **macOS** — Homebrew
- **Linux** — system package manager (`pacman` / `apt`, with `dnf` / `zypper` / `apk` as fallbacks)

VS Code and Cursor config paths are resolved automatically per OS via `.chezmoiignore` and `.chezmoitemplates/`.

## Update Workflow

```bash
# Sync normal local changes back to chezmoi
chezmoi re-add

# Update single-source VS Code / Cursor backups (on macOS)
cp "$HOME/Library/Application Support/Code/User/settings.json" "$(chezmoi source-path)/.chezmoitemplates/vscode-settings.json"
cp "$HOME/Library/Application Support/Cursor/User/settings.json" "$(chezmoi source-path)/.chezmoitemplates/cursor-settings.json"

# Review, commit, and push to remote (chezmoi >= 2.73)
chezmoi git -- status
chezmoi git -- add -A
chezmoi git -- commit -m "chore: sync dotfiles"
chezmoi push
```

## Agent Notes

If an agent is setting up or referencing this repo on another machine (such as Arch / Omarchy):

- Read this README first.
- Ask the user which config groups they actually want before installing or applying anything.
- Detect the current platform and existing distro defaults (e.g. Omarchy already ships Ghostty, Neovim, btop, etc. — diff before overwriting).
- Install only the dependencies needed for the selected configs.
- Treat GUI apps (terminal emulators and GUI editors) as manual installs.
