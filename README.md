# nvidia-mode

Linux utility to switch between PRIME render offload and NVIDIA-only graphics on NVIDIA Optimus
laptops with an integrated Intel GPU. This utility is intended for systems where the Xorg server is
started with `startx` from the Linux console.

- **PRIME render offload** (`offload`): the integrated GPU renders by default and programs can be
  executed on the NVIDIA GPU (see
  [Using PRIME render offload](https://wiki.archlinux.org/title/NVIDIA_Optimus#Using_PRIME_render_offload)).
- **NVIDIA-only** (`nvidia`): the NVIDIA GPU renders everything and the integrated GPU only shows
  its output (see
  [Use NVIDIA graphics only](https://wiki.archlinux.org/title/NVIDIA_Optimus#Use_NVIDIA_graphics_only)).

## Requirements

- NVIDIA proprietary driver
- `xrandr`
- `xinit`

## Installation

Edit `config.mk` to match your system (`nvidia-mode` is installed into `/usr/local/bin` by default)
and install it with

```
sudo make install
```

To uninstall it, execute

```
sudo make uninstall
```

`nvidia.conf` uses the module paths of Arch Linux's NVIDIA driver package (`ModulePath`); check
them on other distributions.

## Usage

```
nvidia-mode [status|offload|nvidia]
```

- `status` (default): show the mode of the next and the running Xorg session.
- `offload`: use PRIME render offload.
- `nvidia`: use the NVIDIA GPU only.

Switching requires root and takes effect in the next Xorg session, e.g.,

```
sudo nvidia-mode nvidia
startx
```

## How It Works

| File | Purpose |
|---|---|
| `/usr/local/bin/nvidia-mode` | Switches and queries the mode |
| `/etc/nvidia-mode/nvidia.conf` | Xorg configuration for NVIDIA-only mode |
| `/etc/X11/xinit/xinitrc.d/90-nvidia-mode.sh` | Runs the `xrandr` commands needed in NVIDIA-only mode |

NVIDIA-only mode links `/etc/nvidia-mode/nvidia.conf` as
`/etc/X11/xorg.conf.d/10-nvidia-mode.conf`; PRIME render offload mode removes the link. The link is
also removed when uninstalling.

The `xinitrc.d` script only runs if `~/.xinitrc` sources the scripts in `/etc/X11/xinit/xinitrc.d`,
as the default `/etc/X11/xinit/xinitrc` does

```
if [ -d /etc/X11/xinit/xinitrc.d ]; then
    for f in /etc/X11/xinit/xinitrc.d/?*.sh; do
        [ -x "$f" ] && . "$f"
    done
fi
```
