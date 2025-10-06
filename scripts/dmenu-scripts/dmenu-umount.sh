#!/bin/bash
# Script to unmount drives
MENU="wofi -M multi-contains --dmenu"

unmountusb() {
	[ -z "$drives" ] && exit
	chosen=$(echo "$drives" | $MENU -p "Unmount which drive?" | awk '{print $1}')
	[ -z "$chosen" ] && exit
	sudo -A umount "$chosen" && notify-send "💻 USB unmounting" "$chosen unmounted."
}

drives=$(lsblk -nrpo "name,type,size,mountpoint" | awk '$2=="part"&&$4!~/\/boot|\/home$|SWAP/&&length($4)>1{printf "%s (%s)\n",$4,$3}')

unmountusb

exit 0
if ! grep simple-mtpfs /etc/mtab;
then
	[ -z "$drives" ] && echo "No drives to unmount." & notify-send "💻 No drives to unmount!" &  exit
	echo "Unmountable USB drive detected."
	unmountusb

exit 0
