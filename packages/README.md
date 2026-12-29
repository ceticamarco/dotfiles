# 📦 Packages

Every program that I use is listed inside the `packages.txt` file.

## Installation
To install them, issue the following command:

```sh
$ grep -vE '^(#|$)' packages.txt | sudo pacman -S --needed -
```

Some packages may already be installed as part of the base installation but you can safely reinstall them.
To exclude individual packages, either remove them from the list or comment them out.

After the installation is complete, enable the following daemons:

```sh
$ sudo systemctl enable --now power-profiles-daemon systemd-timesyncd libvirtd
$ sudo usermod -aG libvirt "$USER"
```
