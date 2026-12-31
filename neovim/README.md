# 🪶 NeoVim

This is my personal NeoVim configuration. It consists of a single `init.lua` with support for:

- LSP clients for C, C++ and Python;  
- Completion;   
- File tree;  
- Project-wide search;  
- Git signs;  
- Markdown support.

## Installation
Plugins are managed using [vim-plug](https://github.com/junegunn/vim-plug), which has to be installed by hand:

```sh
$ curl -fLo ~/.local/share/nvim/site/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
```

Then, install the configuration files using:

```sh
$ mkdir -p ~/.config/nvim
$ cp init.lua ~/.config/nvim/init.lua
```

The first time you open `nvim` it will greet you with an error. Dismiss it and run `:PlugInstall` to install the plugins. Once done, restart
the editor and you're good to go.

## Usage
Most shortcuts begin with the *leader* key which is the backslash character (`\`). Below are the most relevant ones:

- `<leader> + b`: open the file tree;  
- `<leader> + ff`: find files by name;  
- `<leader> + fg`: search the text inside the files;  
- `<leader> + fw`: look for the word under the cursor;  
- `<leader> + fb`: list the files you already have open;  
- `<leader> + tn`: open a new tab;  
- `<leader> + tc`: close a tab;  
- `<leader> + tl`: go to the next tab;
- `<leader> + th`: go to the previous tab;  
- `<leader> + tm`: enable table mode (for Markdown);  
- `<leader> + d`: show the diff of two files;  
- `<leader> + gp`: preview the git change under the cursor;  
- `<leader> + gd`: show the git diff of the current file side by side;  
- `<leader> + z`: toggle Zen mode;  
- `<Esc><Esc>`: clear current search highlighting.

Regarding the completion engine, `Tab` and `Shift + Tab` let you move through the suggestions, `Enter` accepts a suggestion
while `Ctrl + e` declines it. To go to a definition, you can use `gd`, `K` to show the documentation, `grn` to rename a symbol and
`grr` to list its references.
