# Home

My linux config files for:
- Bash
- Neovim
- Tmux

## Setup

```bash
cd ~
git init
git remote add origin git@github.com:niquefaDiego/home.git
git fetch
git checkout main
```

For Windows, additionally run:
```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".scripts\SetUp-Tools.ps1"
```

## Neovim clipboard

Neovim uses the OS clipboard for normal yank, delete, change, and paste operations
(`clipboard=unnamedplus`). Use `"_d` to delete without replacing the clipboard.
`Ctrl-v` still enters Visual Block mode unless the terminal intercepts it.

Clipboard access requires a provider: for example, `win32yank` on Windows,
`wl-clipboard` on Wayland, or `xclip`/`xsel` on X11. If sharing does not work,
run `:checkhealth vim.provider` in Neovim.

## Neovim plugins

Plugins are managed by Neovim's built-in `vim.pack` (Neovim 0.12+), not
lazy.nvim. Missing plugins install automatically on first startup; Git must be
available. Plugin sources and versions are listed in
`.config/nvim/lua/config/pack.lua`, with setup functions under `lua/plugins`.
`lazydev.nvim` is still used for Lua development support; it is not a plugin
manager.

To update plugins, run `:lua vim.pack.update()`, review the update buffer, and
use `:write` to apply or `:quit` to cancel. Update only CodeDiff with
`:lua vim.pack.update({ "codediff.nvim" })`. Restart Neovim after updates.
The native manager maintains `nvim-pack-lock.json` in your Neovim config
directory; keep it in version control for reproducible installs. Existing
lazy.nvim downloads are left untouched but no longer used.
`<leader>fnp` now searches the native package directory.

Use Neovim 0.12+ with the `main` branch of `nvim-treesitter`. Configured languages
enable Treesitter highlighting, including TSX. Parser installation requires
`tree-sitter-cli`, a C compiler, `tar`, and `curl`. The update hook refreshes
parsers after updating Treesitter; `:TSUpdate` also refreshes them manually.
Reopen a buffer if its parser was still installing when it opened.

Telescope loads its native fzf sorter, which requires `make` and GCC/Clang to
build automatically on install and update.
