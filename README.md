# Yet another fork of kickstart.nvim

### Introduction

This repo is a fork of [kickstart.vim](https://github.com/nvim-lua/kickstart.nvim) made by [Tjdevries](https://github.com/tjdevries) with some changes that I do.

**⚠️ Requires Neovim 0.11+** (uses new `vim.lsp.config` API)

Distribution Alternatives:
- [LazyVim](https://www.lazyvim.org/): A delightful distribution maintained by @folke (the author of lazy.nvim, the package manager used here)

### Prerequisites

#### Required

| Dependency | Purpose |
|------------|---------|
| [Neovim 0.11+](https://neovim.io/) | Uses new `vim.lsp.config` API |
| [Git](https://git-scm.com/) | Plugin manager (lazy.nvim) clones plugins |
| [Node.js](https://nodejs.org/) | Required for many LSPs (ts_ls, tailwindcss, eslint_d, prettier) |
| C Compiler (gcc/clang) | Treesitter compiles parsers |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | Telescope live grep |
| [Nerd Font](https://www.nerdfonts.com/) | Icons display correctly |

#### Optional (per language)

| Language | Requirements |
|----------|-------------|
| Go | `go` binary in PATH |
| Rust | `rustc` and `cargo` in PATH |
| Python | `python3` in PATH |
| Haskell | `ghc` and `cabal`/`stack` in PATH |
| F# | `.NET SDK` |
| Java | `JDK 17+` |

#### Quick Install (macOS)

```bash
brew install neovim git node ripgrep

# Install a Nerd Font
brew install --cask font-jetbrains-mono-nerd-font
```

#### Quick Install (Ubuntu/Debian)

```bash
# Neovim 0.11+: https://github.com/neovim/neovim/releases
sudo apt install git nodejs npm ripgrep build-essential
```

### Installation

* Make sure to review the readmes of the plugins if you are experiencing errors.
* See [Windows Installation](#Windows-Installation) if you have trouble with `telescope-fzf-native`

Neovim's configurations are located under the following paths, depending on your OS:

| OS | PATH |
| :- | :--- |
| Linux | `$XDG_CONFIG_HOME/nvim`, `~/.config/nvim` |
| MacOS | `$XDG_CONFIG_HOME/nvim`, `~/.config/nvim` |
| Windows | `%userprofile%\AppData\Local\nvim\` |

Clone kickstart.nvim:

```sh
# on Linux and Mac
git clone https://github.com/rodmedeiross/kickstart.nvim.git "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim
```


```
# on Windows
git clone https://github.com/rodmedeiross/kickstart.nvim.git %userprofile%\AppData\Local\nvim\
```

### Post Installation

Start Neovim

```sh
nvim
```

The `Lazy` plugin manager will start automatically on the first run and install the configured plugins - as can be seen in the introduction video. After the installation is complete you can press `q` to close the `Lazy` UI and **you are ready to go**! Next time you run nvim `Lazy` will no longer show up.

If you would prefer to hide this step and run the plugin sync from the command line, you can use:

```sh
nvim --headless "+Lazy! sync" +qa
```

### Windows Installation

Installation may require installing build tools, and updating the run command for `telescope-fzf-native`

See `telescope-fzf-native` documentation for [more details](https://github.com/nvim-telescope/telescope-fzf-native.nvim#installation)

This requires:

- Install CMake, and the Microsoft C++ Build Tools on Windows

```lua
{'nvim-telescope/telescope-fzf-native.nvim', build = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build' }
```

