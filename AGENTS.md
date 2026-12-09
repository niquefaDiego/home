# Agent instructions

## Neovim shortcut documentation

- When adding, removing, or changing custom Neovim mappings or user commands in
  `.config/nvim`, update the `Neovim shortcut cheatsheet` section of `README.md`
  in the same change.
- Include mappings configured through plugins and changes to their availability,
  modes, prefixes, or precedence. Remove obsolete entries.
- Keep the cheatsheet concise: one shortcut or command per table row, with its
  action and any necessary mode, filetype, LSP, or conflict caveat.
- Document custom bindings only; do not expand it into a list of unchanged
  Neovim or plugin defaults.
- Before finishing, compare affected bindings and commands with the cheatsheet
  to ensure the keys, behavior, and scope match.
