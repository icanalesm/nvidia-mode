#!/bin/sh

# In NVIDIA-only mode of nvidia-mode, show the NVIDIA graphics card's output on the displays
# connected to the integrated GPU
# https://wiki.archlinux.org/title/NVIDIA_Optimus#Use_NVIDIA_graphics_only
#
# This file is sourced by xinitrc, so it must not call exit.

case "$(xrandr --listproviders 2>/dev/null)" in
    *name:NVIDIA-0*)
        xrandr --setprovideroutputsource modesetting NVIDIA-0
        xrandr --auto
        ;;
esac
