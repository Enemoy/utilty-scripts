#!/bin/bash

# Activates a vpn connection or launches nordvpn connect.
#
# Todo: More output, disconnect from VPN in case the connection is already up.
#
nordvpn="NordVPN"

vpn_connections=$(nmcli connection show | grep vpn | awk '{print $1}')

chosen=$(echo -e "$vpn_connections\n$nordvpn" | wofi -M multi-contains --dmenu -p "Choose the VPN you want to connect / disconnect to:" | xargs)

if [[ $chosen == $nordvpn ]];
then
	sh ~/Scripts/scripts/dmenu-scripts/dmenu-nordvpn.sh
else
	# Disconnects if already connected to the VPN connection
	nmcli connection up $chosen || nmcli connection down $chosen
fi

exit 0
