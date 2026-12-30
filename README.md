# nvim

Personal Neovim configuration for macOS, Linux and Windows. Plugins are managed by
[lazy.nvim](https://github.com/folke/lazy.nvim) and external tools by [Mason](https://github.com/mason-org/mason.nvim).

**Requires Neovim 0.12+.** There is a tour with the install steps, in English and Portuguese, at
<https://rodmedeiross.github.io/kickstart.nvim/>.

## Install

macOS and Linux:

```sh
git clone https://github.com/rodmedeiross/kickstart.nvim.git "${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
"${XDG_CONFIG_HOME:-$HOME/.config}/nvim/scripts/bootstrap.sh"
nvim
```

Windows (PowerShell):

```powershell
git clone https://github.com/rodmedeiross/kickstart.nvim.git "$env:LOCALAPPDATA\nvim"
& "$env:LOCALAPPDATA\nvim\scripts\bootstrap.ps1"
nvim
```

git has to be there before the clone (`winget install Git.Git` on Windows, the system package manager
on Linux, and macOS offers to install it on first use). The bootstrap script installs the rest of what
the editor itself needs. On the first start lazy.nvim installs the
plugins, Mason installs the tools of every active language and the treesitter parsers are compiled.
`:checkhealth langs` shows what is active, what is off and what is missing on the machine.

Where the package manager has no recent Neovim (Homebrew on a macOS it no longer supports, for instance),
`NVIM_FROM_RELEASE=1 scripts/bootstrap.sh` installs the official build into `~/.local`.

## Layout

```
init.lua            entry point
lua/core/           options, keymaps, autocmds, lazy.nvim bootstrap, platform helpers
lua/langs/          one file per language (see below)
lua/plugins/        one file per plugin, grouped by area
  ui/               colorschemes, statusline, cmdline and notifications, dashboard
  editor/           finder, file explorer, git, sessions, terminal, navigation
  coding/           treesitter, completion, formatting
  lsp/              Mason, language servers
  dap/              debugger and its UI
scripts/            bootstrap.sh (macOS, Linux) and bootstrap.ps1 (Windows)
docs/               landing page served by GitHub Pages
```

Nothing under `lua/plugins` knows about a specific language. Adding a plugin is dropping a spec file in
the matching folder.

## Languages

Each file in `lua/langs` declares everything one language needs:

```lua
-- lua/langs/go.lua
return {
  requires   = { 'go' },                      -- executables that must be on PATH
  treesitter = { 'go', 'gomod' },             -- parsers
  tools      = { 'gopls', 'delve' },          -- Mason packages
  lsp        = { gopls = { settings = {} } }, -- servers and what differs from nvim-lspconfig
  format     = { go = { 'gofmt' } },          -- conform.nvim formatters by filetype
  dap        = { adapters = {}, configurations = {} },
  plugins    = {},                            -- lazy.nvim specs only this language needs
}
```

Every field is optional; `lua/langs/init.lua` documents them. When something in `requires` is not on
PATH the whole file is skipped, so a machine without Go never downloads Go tools or reports Go errors.
Adding a language is adding a file; removing one is deleting its file.

| File | Needs on PATH | Servers |
|------|---------------|---------|
| `base` | nothing | parsers for config and prose formats |
| `lua` | nothing | lua_ls |
| `proto` | nothing | buf_ls |
| `c` | a C compiler | clangd |
| `go` | `go` | gopls, golangci_lint_ls |
| `typescript` | `npm` | ts_ls, eslint |
| `web` | `npm` | html, tailwindcss |
| `python` | `python3` or `python`, `npm` | pyright |
| `rust` | `cargo` | rust_analyzer |
| `dotnet` | `dotnet` | csharp_ls, fsautocomplete |
| `java` | a JDK 21+ installed, `python3` or `python` | jdtls |
| `kotlin` | a JDK installed | kotlin_lsp |
| `haskell` | `haskell-language-server-wrapper` (from GHCup) | hls |

### Haskell server version per project

Each HLS release only supports some GHC versions, so a project on an older GHC needs an older HLS. Install it next to the default one (`--no-set` keeps the default) and pin it in a `.hls-version` file at the project root, the way `.tool-versions` works for asdf:

```sh
ghcup install hls 2.9.0.0 --no-set
echo 2.9.0.0 > .hls-version
```

With the file, the server starts through `ghcup run --hls <version>`. Without it, the default HLS is used.

## Prerequisites

Installed by the bootstrap script:

| Dependency | Purpose |
|------------|---------|
| Neovim 0.12+ | |
| git (when it was cloned some other way) | lazy.nvim and Mason |
| C compiler (Xcode tools, gcc, MSVC Build Tools) | compiles treesitter parsers |
| curl, tar, unzip, gzip (7zip on Windows) | Mason downloads |
| ripgrep, fd | Telescope |

Not installed by it: a [Nerd Font](https://www.nerdfonts.com/) for the icons, and optional extras such as
`lazygit`, `lazydocker` and `tmux`.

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
| `af` `if` `ac` `ic` `aa` `ia` | select function, class, parameter |
| `]m` `[m` `]]` `[[` | jump between functions and classes |
| `<F5>` `<leader>b` `<F7>` | debugger: continue, breakpoint, toggle UI |
| `<C-t>` / `<leader>gl` | floating terminal / lazygit |

## Landing page

`docs/index.html` is the page GitHub Pages serves. It is one static file, with no build step and nothing
loaded from other hosts. To see it locally:

```sh
python3 -m http.server --directory docs
```

Texts sit next to each other as `<span lang="pt">` and `<span lang="en">`, and the strings the script
generates are in its `T` table. The install commands, the language table and the keymaps are repeated
there, so a change to them here needs the same change in the page.
