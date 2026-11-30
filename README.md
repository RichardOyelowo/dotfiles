### Neovim Key Notes

Undo is the built-in `u`. Redo is mapped to `U`, which sends Neovim's built-in `<C-r>`.

Custom mappings avoid LazyVim prefix conflicts.

| Keymap | Action |
| --- | --- |
| `<leader>rr` | Run file |
| `<leader>ri` | Install package |
| `<leader>y` | Copy file contents |
| `<leader>qQ` | Force quit |
| `<leader>W` | Save file |

`<leader>qQ` quits without saving. LazyVim's `<leader>qq` quits all and asks about unsaved files first.

These use LazyVim's own keys now:

| Keymap | Action |
| --- | --- |
| `<leader>ul` | Toggle line number |
| `<leader>uL` | Toggle relative number |
| `<leader>cr` | Incremental Rename |
| `y` in visual mode | Copy selection to the system clipboard |

`keymaps.lua` opens with a cheat sheet of the LazyVim defaults I use. Those keys are listed there but not redefined, so LazyVim's versions stay active.

`keymaps.lua` also deletes Neovim's built-in `grr`, `grn`, `gra`, `gri`, `grt`, and `grx` LSP maps. They overlapped with `gr` and made it wait for another key. LazyVim's `gr`, `gI`, `gy`, `<leader>ca`, and `<leader>cr` cover the same actions.
