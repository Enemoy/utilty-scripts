#!/bin/bash

#This Scripts will test, wether nordvpn is connected or not and call the apropriate script afterwards

MENU="wofi -M multi-contains --dmenu"


STATUS=$(nordvpn status)

list=$(nordvpn countries | grep -v "Meshnet")

connect () {
	#Translates the list of avaliable countries in a dmenu compatible string and gives the option to choose a country.
	COUNTRY=$(echo $list | tr " " "\n" | tr "," " " | grep -v "-" | sed 's/_/ /g' | $MENU -p "What country would you like to be connected with?  ")

	if [[ -z $COUNTRY ]];
	then
		exit 0
	else
		COUNTRY=${COUNTRY:-1}
		case $COUNTRY in
			"United States")
				COUNTRY="US"
				;;

			"United Kingdom")
				COUNTRY="UK"
				;;

			*)
				echo ""
				;;

		esac

		nordvpn c ${COUNTRY,,}
	fi

	exit 0

}

disconnect () {
	DISCONNECT=$(printf "No\\nYes" | $MENU -p "Are you sure you want to disconnect from the NORD-VPN-Service?")

	echo $DISCONNECT

	if [[ "$DISCONNECT" == "Yes" ]];
	then
        	nordvpn d && echo ""
	else
        	exit 0
	fi

	exit 0
}


case $STATUS in
	*Disconnected*)
		connect
		;;

	*Connected*)
		disconnect
		;;


esac

echo "$STATUS"

if [[ $STATUS == "Status: Connected" ]]; then
	disconnect
elif [[ $STATUS == "Status: Disconnected" ]]; then
	connect
else
	notify-send "Error"
fi

exit 0
