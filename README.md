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
Starting Neovim on a folder (for example, `nvim .`) opens Telescope's file
picker rooted at that folder instead of netrw. Starting without an argument or
opening a file does not launch the picker. mini.files remains available through
`<leader>od`.

CodeDiff opens inline diffs by default; use `:CodeDiff --side-by-side` to
override the layout for a session.

## Neovim shortcut cheatsheet

`<leader>` = Space. Normal mode unless noted; LSP mappings apply only to attached
buffers. These are custom mappings, not a list of all built-in/plugin defaults.

| Shortcut | Action |
|---|---|
| `<leader>c` | Toggle quickfix window |
| `<leader>]` | Next quickfix item |
| `<leader>[` | Previous quickfix item |
| `<leader>d` | Show diagnostic for current line |
| `<leader>cd` | Prefill `:CodeDiff `; add arguments or press Enter |
| `<leader>oc` | Open CodeDiff with no arguments (inline by default) |
| `<leader>od` | Open mini.files focused on buffer's directory, including parents back to working directory; use working directory if no saved file, or buffer's directory alone if outside it |
| `<leader>q` | Delete current buffer |
| `<leader>m` | Show Neovim messages |
| `<leader>yf` | Yank entire buffer to OS clipboard |
| `<leader>yp` | Copy relative file path to OS clipboard |
| `<leader>fd` | Find files in working directory |
| `<leader>sd` | Search text in working directory |
| `<leader>fn` | Find files in Neovim config |
| `<leader>fnp` | Find files in native plugin directory |
| `<leader>fh` | Search help tags |
| `<leader>rn` | LSP: rename symbol |
| `<leader>ca` | LSP: code actions |
| `<leader>f` | LSP: format buffer asynchronously |
| `gD` | LSP: go to declaration |
| `gd` | LSP: go to definition |
| `gi` | LSP: go to implementation |
| `gr` | LSP: show references |
| `K` | LSP: hover documentation |
| `<C-k>` | LSP: signature help; overrides pane-up in attached buffers |
| `<Esc>` | Clear search highlights |
| `<C-f>` | Page forward; show scroll position for buffers with 300+ lines |
| `<C-b>` | Page backward; show scroll position for buffers with 300+ lines |
| `<C-h>` | Navigate to left Neovim/tmux pane |
| `<C-j>` | Navigate to lower Neovim/tmux pane |
| `<C-k>` | Navigate to upper Neovim/tmux pane (unless overridden by LSP) |
| `<C-l>` | Navigate to right Neovim/tmux pane |
| `<C-\>` | Navigate to last active Neovim/tmux pane |
| `<C-Space>` | Navigate to next Neovim/tmux pane |
| `ga` | Toggle split/join of arguments |
| `gc{motion}` | Toggle comment over a motion |
| `gc` | Toggle current-line comment; selected lines in Visual mode |
| `gc` after an operator | Comment text object, e.g. `dgc` |
