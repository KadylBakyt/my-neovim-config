# Neovim Config (Lazy.nvim + Nerd Font)

This repository contains a Neovim configuration powered by:

- [Neovim](https://neovim.io/)
- [Lazy.nvim](https://github.com/folke/lazy.nvim) for plugin management
- [Nerd Fonts](https://www.nerdfonts.com/) for icons and improved UI

## Requirements

- Git
- Neovim (latest stable recommended)
- A terminal that supports custom fonts
- A Nerd Font installed and selected in your terminal

## 1) Install Neovim

### Ubuntu (Linux)

Use the official PPA for a recent stable Neovim:

```bash
sudo add-apt-repository ppa:neovim-ppa/stable -y
sudo apt update
sudo apt install -y neovim git curl
```

Verify:

```bash
nvim --version
```

### macOS

Using Homebrew:

```bash
brew install neovim git curl
```

Verify:

```bash
nvim --version
```

### Windows

Option A (recommended): `winget`

```powershell
winget install --id Neovim.Neovim -e
winget install --id Git.Git -e
```

Option B: `choco`

```powershell
choco install neovim git -y
```

Verify:

```powershell
nvim --version
```

## 2) Install a Nerd Font

Pick one font from [Nerd Fonts](https://www.nerdfonts.com/font-downloads) (for example: JetBrainsMono Nerd Font, FiraCode Nerd Font, Hack Nerd Font).

### Ubuntu (Linux)

Quick install example (JetBrainsMono):

```bash
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts
curl -fLO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
unzip -o JetBrainsMono.zip
fc-cache -fv
```

Then set your terminal font to **JetBrainsMono Nerd Font**.

### macOS

Using Homebrew casks:

```bash
brew tap homebrew/cask-fonts
brew install --cask font-jetbrains-mono-nerd-font
```

Then set your terminal font to **JetBrainsMono Nerd Font**.

### Windows

Install from the Nerd Fonts release zip or use Scoop:

```powershell
scoop bucket add nerd-fonts
scoop install JetBrainsMono-NF
```

Then set your terminal font in Windows Terminal / your terminal app.

## 3) Install this Neovim config

### Linux / macOS

```bash
mv ~/.config/nvim ~/.config/nvim.backup 2>/dev/null || true
git clone https://github.com/<your-username>/<your-repo>.git ~/.config/nvim
```

### Windows (PowerShell)

```powershell
if (Test-Path "$env:LOCALAPPDATA\nvim") {
	Rename-Item "$env:LOCALAPPDATA\nvim" "nvim.backup"
}
git clone https://github.com/<your-username>/<your-repo>.git "$env:LOCALAPPDATA\nvim"
```

> Replace `<your-username>/<your-repo>` with your actual GitHub repository path.

## 4) First launch

Open Neovim:

```bash
nvim
```

On first start, Lazy.nvim will bootstrap automatically and install plugins.

Useful commands:

- `:Lazy` → open plugin manager UI
- `:checkhealth` → verify setup
- `:Mason` → manage LSP/DAP/tools (if configured)

## Troubleshooting

- If icons look broken, your terminal is not using a Nerd Font.
- If plugins do not install, check internet access and run `:Lazy sync`.
- If Neovim is too old, update to the latest stable release.

## Optional update workflow

Update plugins:

```vim
:Lazy update
```

Update Neovim config:

```bash
cd ~/.config/nvim && git pull
```

