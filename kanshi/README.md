# 📺 Kanshi

[Kanshi](https://gitlab.freedesktop.org/emersion/kanshi) is a tool that allows you to define output profiles enabled or 
disabled automatically on hotplug. For instance, I use it to disable the laptop's built-in screen when I plug in an external
monitor through HDMI or USB-C and re-enable it when I disconnect the cable.

## Installation
To install the configuration file, issue the following commands:

```sh
$ mkdir -p ~/.config/kanshi
$ cp config ~/.config/kanshi/config
```

## Usage
In this case there's nothing to start by hand since this config file is launched by the [window manager](../sway/). The laptop screen is
`eDP-1` while the external one can be on any HDMI or USB-C port. The rules cover one external display at a time, which is enough for my needs.
