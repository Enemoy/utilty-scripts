#!/usr/bin/env sh
# Gives a dmenu -i -fn Monospace-18 prompt to mount unmounted drives.
# If they're in /etc/fstab, they'll be mounted automatically.
# Otherwise, you'll be prompted to give a mountpoint from already existsing directories.
# If you input a novel directory, it will prompt you to create that directory.

MENU="wofi -M multi-contains --dmenu"

mountusb(){
	chosen="$(echo "$usbdrives" | $MENU -p "Mount which drive?" | awk '{print $1}')"
	udisksctl mount -b $chosen && notify-send "Mounted!" "USB $chosen has been mounted!\n(Probably to /run/media/simon/)"
}


usbdrives="$(lsblk -rpo "name,type,size,mountpoint" | awk '$2=="part"&&$4==""{printf "%s (%s)\n",$1,$3}')"
mountusb
