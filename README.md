# Neovim configuration

My personal [LazyVim](https://www.lazyvim.org/) configuration, including plugin settings, keymaps, formatting and LSP configuration.

## Requirements

- [Neovim](https://neovim.io/) 0.9 or newer (the newest stable release is recommended)
- [Git](https://git-scm.com/)
- A [Nerd Font](https://www.nerdfonts.com/) for icons

Some configured plugins and language tools may install additional dependencies the first time Neovim starts.

## Install

Back up or remove an existing Neovim configuration before cloning this one. The repository must be cloned directly into Neovim's configuration directory—not into an extra `nvim-config` subdirectory.

### Linux

Most Linux distributions use `~/.config/nvim`:

```sh
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
git clone git@github.com:Loner1536/nvim-config.git ~/.config/nvim
```

If `XDG_CONFIG_HOME` is set, use `$XDG_CONFIG_HOME/nvim` instead:

```sh
mv "${XDG_CONFIG_HOME}/nvim" "${XDG_CONFIG_HOME}/nvim.bak" 2>/dev/null || true
git clone git@github.com:Loner1536/nvim-config.git "${XDG_CONFIG_HOME}/nvim"
```

### macOS

Neovim normally uses `~/.config/nvim`, just like Linux:

```sh
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
git clone git@github.com:Loner1536/nvim-config.git ~/.config/nvim
```

### Windows (PowerShell)

Native Windows uses `%LOCALAPPDATA%\\nvim`, exposed in PowerShell as `$env:LOCALAPPDATA\\nvim`:

```powershell
if (Test-Path "$env:LOCALAPPDATA\\nvim") {
    Move-Item "$env:LOCALAPPDATA\\nvim" "$env:LOCALAPPDATA\\nvim.bak"
}
git clone git@github.com:Loner1536/nvim-config.git "$env:LOCALAPPDATA\\nvim"
```

If SSH is not configured on Windows, use the HTTPS clone URL instead:

```powershell
git clone https://github.com/Loner1536/nvim-config.git "$env:LOCALAPPDATA\\nvim"
```

### Windows (Command Prompt)

```bat
if exist "%LOCALAPPDATA%\\nvim" move "%LOCALAPPDATA%\\nvim" "%LOCALAPPDATA%\\nvim.bak"
git clone git@github.com:Loner1536/nvim-config.git "%LOCALAPPDATA%\\nvim"
```

### WSL

Neovim running inside WSL uses the Linux path, not the native Windows path:

```sh
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
git clone git@github.com:Loner1536/nvim-config.git ~/.config/nvim
```

### FreeBSD, OpenBSD, NetBSD, and other Unix-like systems

These systems normally follow the XDG layout and use `~/.config/nvim`:

```sh
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
git clone git@github.com:Loner1536/nvim-config.git ~/.config/nvim
```

If `XDG_CONFIG_HOME` is set, place the repository at `$XDG_CONFIG_HOME/nvim` instead.

### Android (Termux)

Termux uses the Unix/XDG layout:

```sh
pkg install git neovim
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
git clone git@github.com:Loner1536/nvim-config.git ~/.config/nvim
```

## First launch

Start Neovim:

```sh
nvim
```

Lazy.nvim will bootstrap itself and install the configured plugins. Inside Neovim, use `:Lazy` to inspect plugin installation and `:checkhealth` to diagnose platform-specific dependencies.

## Update this configuration

Pull the newest version from inside the configuration directory:

```sh
git pull --ff-only
```

Configuration paths can always be confirmed from inside Neovim with:

```vim
:lua print(vim.fn.stdpath("config"))
```
