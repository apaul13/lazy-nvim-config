
# Neovim IDE Keybinding Reference

> Leader key is `Space`

---

## Navigation

| Key | Action |
|-----|--------|
| `Space e` | Toggle file tree |
| `Space o` | Focus file tree |
| `Tab` | Next buffer |
| `Shift+Tab` | Previous buffer |
| `Space x` | Close buffer |
| `Space 1-5` | Jump to buffer by number |
| `Ctrl+h/j/k/l` | Move between splits |

---

## File Tree

> Keys work when the file tree is focused

| Key | Action |
|-----|--------|
| `a` | New file/folder (trailing `/` = folder) |
| `d` | Delete |
| `r` | Rename |
| `y` | Copy |
| `x` | Cut |
| `p` | Paste |
| `Enter` | Open file |
| `H` | Toggle hidden files |

---

## Telescope (Fuzzy Finder)

| Key | Action |
|-----|--------|
| `Space ff` | Find files |
| `Space fg` | Live grep (search file contents) |
| `Space fb` | Find open buffers |
| `Space fr` | Recent files |
| `Space fs` | Document symbols |
| `Space fS` | Workspace symbols |

### Inside Telescope

| Key | Action |
|-----|--------|
| `Ctrl+j/k` | Move up/down results |
| `Ctrl+u/d` | Scroll preview |
| `Enter` | Open file |
| `Ctrl+v` | Open in vertical split |
| `Ctrl+x` | Open in horizontal split |
| `Esc` | Close |

---

## LSP

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gr` | Go to references |
| `gI` | Go to implementation |
| `K` | Hover docs |
| `Space ca` | Code action |
| `Space rn` | Rename symbol |
| `Space d` | Show diagnostics |
| `[d` | Previous diagnostic |
| `]d` | Next diagnostic |

---

## Autocomplete (nvim-cmp)

| Key | Action |
|-----|--------|
| `Ctrl+Space` | Trigger completion |
| `Tab` | Next suggestion / expand snippet |
| `Shift+Tab` | Previous suggestion |
| `Enter` | Confirm suggestion |
| `Esc` | Close completion |

---

## Git (gitsigns)

| Key | Action |
|-----|--------|
| `]h` | Next hunk |
| `[h` | Previous hunk |
| `Space gh` | Preview hunk |
| `Space gb` | Blame current line |

---

## Comments

| Key | Action |
|-----|--------|
| `gcc` | Toggle line comment |
| `gc` | Toggle comment (visual mode) |

---

## General Vim

| Key | Action |
|-----|--------|
| `Space Space` | which-key (shows all keymaps) |
| `Ctrl+o` | Jump back |
| `Ctrl+i` | Jump forward |
| `*` | Search word under cursor |
| `ciw` | Change inner word |
| `dib` | Delete inside brackets |
| `za` | Toggle fold |
| `gg` / `G` | Top / bottom of file |
| `Ctrl+d/u` | Half page down/up |

---

## Plugin Manager (Lazy)

| Command | Action |
|---------|--------|
| `:Lazy` | Open plugin manager UI |
| `:Lazy sync` | Install/update/clean plugins |
| `:Lazy update` | Update plugins |

---

## LSP Installer (Mason)

| Command | Action |
|---------|--------|
| `:Mason` | Open Mason UI |
| `:MasonInstall <name>` | Install a language server |

---

## Treesitter

| Command | Action |
|---------|--------|
| `:TSUpdate` | Update parsers |
| `:TSInstall <lang>` | Install a language parser |
