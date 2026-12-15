# My neovim config

For linux clone under

``` 
~/.config
```

For windows clone under

```
 ~/AppData/Local
 ```

## Plugins

Requires Neovim 0.12+.

Plugins are managed by [lazy.nvim](https://github.com/folke/lazy.nvim), which bootstraps itself on first start (needs `git` on `PATH`).

### Windows prerequisites

* `git`
* A C compiler for treesitter parsers (`zig`, `gcc`/`clang`, or MSVC from a Developer Prompt)
* `tree-sitter-cli` 0.26.1+ for treesitter parsers (from a package manager, not npm)
* `ripgrep` and `fd` for telescope: `winget install BurntSushi.ripgrep.MSVC sharkdp.fd`
* `cmake` + `ninja` so `compile_commands.json` gets generated for clangd

 ## Some notes about Windows

 It appears that the current msi does not add a context menu entry. To change that 
 * go to ` HKEY_CURRENT_USER\SOFTWARE\Classes\*\shell `
 * Add a key called 'Open with Neovim'
     * (optional) Create a sz value called Icon and set it to `C:\Program Files\Neovim\bin\nvim-qt.exe`
 * Within add a key called 'command'
 * Edit the (default) value to ` "C:\Program Files\Neovim\bin\nvim-qt.exe" "%1" `

 [Reference](https://stackoverflow.com/questions/20449316/how-add-context-menu-item-to-windows-explorer-for-folders)

neovim.exe must be added to `PATH`
CaskaydiaCove NF must be installed, so that the airline bar functions properly

