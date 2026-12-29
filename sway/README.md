# 🏝️ Sway

The window manager I use is Sway. I start it directly from the TTY, meaning that I don't use a graphical login manager. It works
together with three other parts of this configuration:

- [i3status](../i3status/README.md): for the status bar;  
- [kanshi](../kanshi/README.md): to automatically switch between built-in and external displays;  
- [fontconfig](../fontconfig/README.md): to configure the system fonts.

## Installing
The dotfiles of this component consist of a single configuration file that can be installed with the following commands:

```sh
$ mkdir -p ~/.config/sway
$ cp -R config ~/.config/sway/config
```

## Launching
As mentioned before, I don't use any graphical login manager as I find them pointless for my needs. To start it,
just log in from a TTY and then run `sway`.

## Usage
The `<mod>` key is set to `Alt`, while the other keybindings are:

- `Alt + Enter` opens a new [terminal](../alacritty/);  
- `Alt + d` opens the application launcher (`wmenu`);  
- `Alt + Shift + q` closes the current window;  
- `Print` takes a screenshot and saves it in the home directory (`~`);  
- `Alt + Shift + p` locks the screen and suspends the computer (no, closing the lid doesn't lock the screen);  
- `Alt + Shift + e` quits the window manager.

## Workspaces
The workspaces are accessible using `Alt + <number>`. The first four of them have a special purpose and are
assigned to the following emojis:

- 🌍: web browsing;  
- 💻: actual work;  
- 📧: email;  
- 🔑: password manager.
