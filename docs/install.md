# Install in Vim or Neovim

Using VS Code or VSCodium? [Install the VSIX instead](vscode.md).

Choose one method, then [save your choice](#save-your-choice) and [verify the installation](#verify-the-installation). You can use either theme without Python or Node.

- **Already using vim-plug?** [Add one plugin entry](#use-vim-plug).
- **Want both themes without a plugin manager?** [Install a native package](#install-a-native-package) for both themes, editor help and Lualine support.
- **Only need one scheme?** [Copy a standalone file](#install-one-standalone-file).

## Use vim-plug

Inside your existing `plug#begin()` and `plug#end()` block, add one entry.

```vim
Plug 'ikelaiah/nebula-drift'
```

Save the file, restart the editor and run `:PlugInstall`. Restart again before adding a startup colourscheme command. Other managers can use the same repository name. Make sure the plugin loads before your theme selection.

## Install a native package

Download [the full v2.5.0 plugin ZIP](https://github.com/ikelaiah/nebula-drift/releases/download/v2.5.0/nebula-drift-v2.5.0.zip). Extract the plugin into a single package directory.

| Editor | Default package directory on Linux and macOS |
| --- | --- |
| Vim | `~/.vim/pack/nebula/start/nebula-drift/` |
| Neovim | `~/.local/share/nvim/site/pack/nebula/start/nebula-drift/` |

On Windows or with custom paths, run `:set packpath?` and choose a writable user directory. Append `pack/nebula/start/nebula-drift/`. Check that the directory has this structure.

```text
nebula-drift/
  colors/
    nebula-drift-omega.vim
    nebula-drift-rosette.vim
  doc/
  lua/
    lualine/
```

Restart, then run `:helptags /path/to/nebula-drift/doc` with your actual path. Try `:help nebula-drift-omega` or `:help nebula-drift-rosette`.

## Install one standalone file

Download [Omega](https://github.com/ikelaiah/nebula-drift/releases/download/v2.5.0/nebula-drift-omega.vim) or [Rosette](https://github.com/ikelaiah/nebula-drift/releases/download/v2.5.0/nebula-drift-rosette.vim). Copy the file into `~/.vim/colors/` for Vim or `~/.config/nvim/colors/` for Neovim on Linux and macOS. Create the directory if needed. For other locations, use a `colors/` directory under a user entry in `:set runtimepath?`.

## Save your choice

For Vim, put this in your vimrc after plugin setup. Run `:echo $MYVIMRC` to locate the active configuration.

```vim
set termguicolors
set background=dark
colorscheme nebula-drift-omega
```

For Neovim, this example selects light Rosette in `init.lua`.

```lua
vim.opt.termguicolors = true
vim.o.background = 'light'
vim.cmd.colorscheme('nebula-drift-rosette')
```

Use either hyphenated name in either editor. For Rosette in a 256-colour terminal, turn off `termguicolors`.

## Verify the installation

After restarting, run `:echo g:colors_name`. Expect the name you saved. Run `:echo getcompletion('nebula', 'color')` to list installed schemes. The full plugin should list both names.

If the scheme is missing, [check where the editor looked](troubleshooting.md#e185-cannot-find-colour-scheme).
