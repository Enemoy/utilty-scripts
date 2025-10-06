#!/bin/bash

# Let's you chose a wallpaper with wofi

WALLPAPER_DIR="$HOME/Bilder/Wallpaper/"

# WP=$(ls $WALLPAPER_DIR | wofi -d -p "Which wallpaper do you want to chose?" -w 1000)
WP=$(find $WALLPAPER_DIR -type f -printf "%P\n" | wofi -d -p "Which wallpaper do you want to chose?" -w 1000)

if [ ! -z "$WP" ];
then
	PAPER="${WALLPAPER_DIR}${WP}"

	echo $PAPER

	hyprctl hyprpaper reload ,"$PAPER"

	wal -n -i "$PAPER" --saturate 0.7 --contrast 9.0

fi

exit 0
