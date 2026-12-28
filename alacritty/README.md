# 🐚 Alacritty

The terminal emulator I use is [alacritty](https://alacritty.org). I've configured it with a dark background
close to GitHub's theme and slight transparency.

## Installation
To install the configuration file, issue the following commands:

```sh
$ mkdir -p ~/.config/alacritty
$ cp alacritty.toml ~/.config/alacritty/alacritty.toml
```

## Details
The font is set to `default-font`, which isn't a real font but an alias defined in [fontconfig](../fontconfig/), so install that as well.

## Usage
The shortcuts are pretty simple to remember:

- `Ctrl + Shift + c`: copy;  
- `Ctrl + Shift + v`: paste;  
- `Ctrl + Shift + Space`: move around the output and select text using modal editing.
