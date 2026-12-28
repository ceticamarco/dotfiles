# 📦 Packages

The first step is to install the required packages. Everything that I use is listed here inside a simple text file which can
be installed by issuing the following command:

```sh
$ grep -vE '^(#|$)' packages.txt | sudo pacman -S --needed -
```

Some packages will probably be already installed from the base installation; you can safely reinstall them. Obviously, you can prevent
packages from being installed by either deleting them from the list or by commenting them out.


After the installation is complete, enable the following daemons:

```sh
$ sudo systemctl enable --now power-profiles-daemon systemd-timesyncd libvirtd
$ sudo usermod -aG libvirt "$USER"
```
