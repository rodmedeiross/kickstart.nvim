# nvim

Personal Neovim configuration. Started as a fork of [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim)
and grew into a modular layout managed by [lazy.nvim](https://github.com/folke/lazy.nvim).

**Requires Neovim 0.11+** (native `vim.lsp.config` / `vim.lsp.enable`).

## Layout

```
init.lua                  entry point: loads config/* then lazy.nvim
lua/config/
  options.lua             editor options (vim.o)
  keymaps.lua             global keymaps (plugin keymaps live with each plugin)
  autocmds.lua            autocommands
  lazy.lua                lazy.nvim bootstrap; imports every folder below
lua/plugins/              one file per plugin, grouped by area
  ui/                     colorschemes, statusline, cmdline/notifications, dashboard
  editor/                 finder, file explorer, git, sessions, terminal, navigation
  coding/                 treesitter, completion, snippets, formatting
  lsp/                    mason (tool install list), language servers, lua dev
  dap/                    debugger core, UI and per-language adapters (dap/languages/*)
  lang/                   language extras (Java via nvim-jdtls, F# via ionide)
lua/util/                 small helpers shared by the files above
after/lsp/<server>.lua    per-server overrides merged on top of nvim-lspconfig defaults
ftplugin/java.lua         starts jdtls for Java buffers
```

Adding a plugin: drop a spec file in the matching `lua/plugins/<area>/` folder.
Adding a language server: install it through Mason (`lua/plugins/lsp/mason.lua`), enable it in
`lua/plugins/lsp/lspconfig.lua`, and put settings in `after/lsp/<server>.lua` if needed.

## Prerequisites

| Dependency | Purpose |
|------------|---------|
| [Neovim 0.11+](https://neovim.io/) | `vim.lsp.config` API |
| [Git](https://git-scm.com/) | lazy.nvim clones plugins |
| C compiler (clang/gcc) | Treesitter compiles parsers |
| [Node.js](https://nodejs.org/) | ts_ls, tailwindcss, eslint_d, prettier, js-debug-adapter |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | Telescope live grep |
| [Nerd Font](https://www.nerdfonts.com/) | Icons |

Per language:

| Language | Requirements |
|----------|-------------|
| Go | `go` in PATH |
| Rust | `rustc` and `cargo` in PATH (also builds `lua-json5`) |
| Python | `python3` in PATH |
| Haskell | GHCup with `haskell-language-server` (not installed by Mason) |
| C# / F# | .NET SDK |
| Java | JDK 21+ (`asdf install java temurin-21...` or `brew install openjdk@21`) |
| Kotlin | JDK 17+ |

```bash
brew install neovim git ripgrep
brew install --cask font-jetbrains-mono-nerd-font
```

## Install

```sh
git clone https://github.com/rodmedeiross/kickstart.nvim.git "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim
nvim --headless "+Lazy! sync" +qa
```

On first start lazy.nvim installs the plugins and Mason installs the tools listed in
`lua/plugins/lsp/mason.lua`. `:checkhealth` reports anything missing.

## Keymaps worth knowing

Leader is `<Space>`. `<leader>` followed by a pause shows the available groups (which-key).

| Keys | Action |
|------|--------|
| `<leader>sf` / `<leader>sg` | find files / live grep |
| `<leader><space>` | open buffers |
| `-` / `<A-n>` | file explorer (oil) |
| `<Tab>` / `<S-Tab>` / `<C-e>` | next / previous / close buffer |
| `<C-h/j/k/l>` | move between windows and tmux panes |
| `gd` `gr` `gI` `K` `<leader>rn` `<leader>ca` | LSP navigation, hover, rename, code action |
| `[d` / `]d` / `<leader>e` / `<leader>q` | diagnostics: previous / next / float / list |
| `<leader>cf` | format buffer (`:FormatToggle` disables format on save) |
| `<F5>` `<leader>b` `<F7>` | debugger: continue, breakpoint, toggle UI |
| `<C-t>` / `<leader>gl` | floating terminal / lazygit |
