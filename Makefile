include config.mk

all:

install: all
	mkdir -p ${PREFIX}/bin
	cp -f nvidia-mode ${PREFIX}/bin
	chmod 755 ${PREFIX}/bin/nvidia-mode
	mkdir -p /etc/nvidia-mode
	cp -f nvidia.conf /etc/nvidia-mode
	chmod 644 /etc/nvidia-mode/nvidia.conf
	mkdir -p /etc/X11/xinit/xinitrc.d
	cp -f 90-nvidia-mode.sh /etc/X11/xinit/xinitrc.d
	chmod 755 /etc/X11/xinit/xinitrc.d/90-nvidia-mode.sh

uninstall:
	if [ "$$(readlink /etc/X11/xorg.conf.d/10-nvidia-mode.conf)" = /etc/nvidia-mode/nvidia.conf ]; then\
		rm -f /etc/X11/xorg.conf.d/10-nvidia-mode.conf;\
	fi
	rm -f ${PREFIX}/bin/nvidia-mode\
	      /etc/nvidia-mode/nvidia.conf\
	      /etc/X11/xinit/xinitrc.d/90-nvidia-mode.sh
	rmdir /etc/nvidia-mode 2>/dev/null || true

.PHONY: all install uninstall
