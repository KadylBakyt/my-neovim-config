# Neovim Config (Lazy.nvim + Terminal Tools)

This repository is a cross-platform Neovim setup with:

- [Lazy.nvim](https://github.com/folke/lazy.nvim) plugin manager
- LSP, completion, formatting, Treesitter
- Integrated terminal tools:
	- Claude Code
	- Lazygit
	- Lazydocker
	- tmux pane navigation integration

The config is tuned to feel responsive on macOS and Linux (including tmux workflows).

## Features

- Lazy-loaded plugins via Lazy.nvim
- File explorer with nvim-tree
- Fuzzy search with Telescope
- Floating terminals for Claude Code, Lazygit, Lazydocker
- Seamless navigation between Neovim splits and tmux panes
- LSP + Mason + nvim-cmp + Copilot
- Bufferline, Git signs, and indentation guides for a richer UI

## Requirements

- Neovim 0.11+
- Git
- curl
- A Nerd Font-enabled terminal

Recommended tools:

- tmux
- ripgrep (`rg`) for fast Telescope live grep
- fd (optional, for faster file finding)

## 1) Install Base Dependencies

### Ubuntu / Debian (Linux)

```bash
sudo apt update
sudo apt install -y git curl unzip tmux ripgrep fd-find
sudo add-apt-repository ppa:neovim-ppa/stable -y
sudo apt update
sudo apt install -y neovim
```

Note: on Debian/Ubuntu, `fd` binary may be installed as `fdfind`.

### Fedora (Linux)

```bash
sudo dnf install -y git curl unzip neovim tmux ripgrep fd-find
```

### Arch Linux

```bash
sudo pacman -S --needed git curl unzip neovim tmux ripgrep fd
```

### macOS (Homebrew)

```bash
brew install neovim git curl tmux ripgrep fd
```

### Windows (PowerShell)

```powershell
winget install --id Neovim.Neovim -e
winget install --id Git.Git -e
winget install --id BurntSushi.ripgrep.MSVC -e
winget install --id sharkdp.fd -e
```

## 2) Install Claude Code, Lazygit, Lazydocker

### Claude Code CLI

All OS (requires Node.js):

```bash
npm install -g @anthropic-ai/claude-code
```

Verify:

```bash
claude --version
```

### Lazygit

Ubuntu/Debian:

```bash
sudo apt install -y lazygit
```

Fedora:

```bash
sudo dnf install -y lazygit
```

Arch:

```bash
sudo pacman -S --needed lazygit
```

macOS:

```bash
brew install lazygit
```

Windows:

```powershell
winget install --id JesseDuffield.lazygit -e
```

### Lazydocker

Ubuntu/Debian:

```bash
curl https://raw.githubusercontent.com/jesseduffield/lazydocker/master/scripts/install_update_linux.sh | bash
```

Fedora:

```bash
sudo dnf copr enable atim/lazydocker -y
sudo dnf install -y lazydocker
```

Arch:

```bash
sudo pacman -S --needed lazydocker
```

macOS:

```bash
brew install lazydocker
```

Windows:

```powershell
winget install --id JesseDuffield.lazydocker -e
```

Verify:

```bash
lazygit --version
lazydocker --version
```

## 3) Install Nerd Font

Use any Nerd Font (JetBrainsMono Nerd Font recommended).

### Linux

```bash
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts
curl -fLO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
unzip -o JetBrainsMono.zip
fc-cache -fv
```

### macOS

```bash
brew tap homebrew/cask-fonts
brew install --cask font-jetbrains-mono-nerd-font
```

### Windows

Install from Nerd Fonts release zip or use Scoop:

```powershell
scoop bucket add nerd-fonts
scoop install JetBrainsMono-NF
```

Set your terminal font to the installed Nerd Font.

## 4) Install This Config

### Linux / macOS

```bash
mv ~/.config/nvim ~/.config/nvim.backup 2>/dev/null || true
git clone https://github.com/<your-username>/<your-repo>.git ~/.config/nvim
```

### Windows

```powershell
if (Test-Path "$env:LOCALAPPDATA\nvim") {
	Rename-Item "$env:LOCALAPPDATA\nvim" "nvim.backup"
}
git clone https://github.com/<your-username>/<your-repo>.git "$env:LOCALAPPDATA\nvim"
```

Replace `<your-username>/<your-repo>` with your repository path.

## 5) First Launch

```bash
nvim
```

On first startup, Lazy.nvim installs plugins automatically.

Useful commands:

- `:Lazy`
- `:Mason`
- `:checkhealth`

## macOS/Linux Low-Latency Notes

This config already includes responsiveness-oriented options:

- `timeoutlen = 300`
- `ttimeoutlen = 0`
- `updatetime = 200`
- `undofile = true`

These values reduce key sequence delay, especially in tmux + terminal workflows.

Persistent undo is enabled so undo history survives Neovim restarts. The undo files are stored under your Neovim state directory.

Neovim also auto-refreshes open buffers when files are changed externally. If Claude Code writes to a file that is already open, Neovim will pick up the new content on focus changes or idle checks instead of forcing you to close and reopen the file.

## Complete Keymap Reference

All custom keymaps currently defined in this config:

### General (Normal mode)

- `<leader>w` -> Save file
- `<leader>q` -> Quit window
- `<leader>h` -> Clear search highlight
- `<leader>sv` -> Split vertically
- `<leader>sh` -> Split horizontally
- `<leader>sx` -> Close split
- `<leader>tn` -> Next tab page
- `<leader>tp` -> Previous tab page
- `<leader>tt` -> New tab page
- `<leader>tx` -> Close tab page
- `<S-l>` -> Next buffer
- `<S-h>` -> Previous buffer
- `<leader>bd` -> Delete buffer
- `<leader>de` -> Open diagnostics float
- `[d` -> Previous diagnostic
- `]d` -> Next diagnostic

### Explorer (nvim-tree)

- `<leader>e` -> Focus file explorer (keeps left panel workflow stable)
- `<leader>E` -> Toggle file explorer
- `<leader>ef` -> Reveal current file in explorer

Explorer behavior in this config:

- Netrw is disabled and replaced by nvim-tree.
- Left sidebar is automatically restored if it gets closed.
- Opening a file does not auto-close the sidebar.

### Telescope

- `<leader>ff` -> Find files
- `<leader>fg` -> Live grep
- `<leader>fb` -> List buffers
- `<C-p>` -> Find files (alternative mapping)
- `<leader>sg` -> Live grep (alternative mapping)

### Terminal Tools

- `<leader>cc` -> Toggle Claude Code (floating terminal)
- `<leader>lg` -> Toggle Lazygit (floating terminal)
- `<leader>ld` -> Toggle Lazydocker (floating terminal)
- `<leader>aa` -> Claude Code (alternative mapping)
- `<leader>gg` -> Lazygit (alternative mapping)
- `<leader>dd` -> Lazydocker (alternative mapping)

Commands also available:

- `:ClaudeCode`
- `:LazyGit`
- `:LazyDocker`

If `:LazyDocker` reports that the executable is missing, install `lazydocker` first for your OS and reopen Neovim. The command will not crash Neovim; it will only show a warning when the binary is absent.

### tmux + Neovim Navigation

- `<C-h>` -> Move to left pane/window
- `<C-j>` -> Move to lower pane/window
- `<C-k>` -> Move to upper pane/window
- `<C-l>` -> Move to right pane/window
- `<C-\>` -> Move to previous tmux pane

### Terminal Mode

- `<Esc>` -> Exit terminal mode to Normal mode

### LSP (buffer-local, active when LSP attaches)

- `gd` -> Go to definition
- `gD` -> Go to declaration
- `gi` -> Go to implementation
- `gr` -> List references
- `K` -> Hover documentation
- `<leader>rn` -> Rename symbol
- `<leader>ca` -> Code action

### Completion (nvim-cmp, Insert mode)

- `<C-Space>` -> Open completion menu
- `<CR>` -> Confirm selected completion
- `<Tab>` -> Select next completion item
- `<S-Tab>` -> Select previous completion item

### Copilot Suggestions (Insert mode)

- `<C-j>` -> Accept suggestion
- `<C-]>` -> Next suggestion
- `<C-k>` -> Previous suggestion
- `<C-x>` -> Dismiss suggestion

## Tab Pages

Use tab pages when you want separate full-screen Neovim layouts in one session.

- `<leader>tt` opens a new tab page.
- `<leader>tn` switches to the next tab page.
- `<leader>tp` switches to the previous tab page.
- `<leader>tx` closes the current tab page.

Tab pages are different from buffers: buffers are the files, while tab pages are layout containers that can hold one or more windows.

## Troubleshooting

If `<leader>cc`, `<leader>lg`, or `<leader>ld` does not open:

1. Confirm the executable exists in your PATH:

```bash
command -v claude
command -v lazygit
command -v lazydocker
```

If `command -v lazydocker` returns nothing, install `lazydocker` first using the steps in the installation section above. The Neovim mapping checks for the binary and only shows a warning when it is missing, so it will not throw a Lua stack trace.

2. Reopen Neovim and run:

```vim
:Lazy sync
```

3. Check health:

```vim
:checkhealth
```

If Telescope live grep fails, install `ripgrep` (`rg`).

## Update Workflow

Update plugins:

```vim
:Lazy update
```

Update config:

```bash
cd ~/.config/nvim && git pull
```

