# 🎛️ i3status
The status bar I use is [i3status](https://i3wm.org/docs/i3status.html) since it's reliable and easy to configure.
I keep it very simple: 🔊 volume, 🔋 battery and 📅 date.

## Installation
To install the configuration file, issue the following commands:

```sh
$ mkdir -p ~/.config/i3status
$ cp config ~/.config/i3status/config
```

## Details
The volume is read through the PulseAudio interface provided by `pipewire-pulse`. The battery turns red below 15% when it's not charging.
If you have multiple batteries, change the number in `battery 0` using the names listed in `/sys/class/power_supply`. The space between
each item can be set by modifying the `separator_block_width` field.

The status bar updates itself every 5 seconds. 
