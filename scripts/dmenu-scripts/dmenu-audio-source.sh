#!/bin/bash

# This bash script looks through the list of audio sources / sinks, lets you choose a name with dmenu -i and changes it.
# Only works with german!!!!
DESCRIPTION_KEYWORD="Beschreibung"
NAME_KEYWORD="Name"

choose_input(){
	DESCRIPTION=$(pactl list sources  | grep  Description | grep -v Monitor | awk '{$1=""; print $0}' | wofi -M multi-contains --dmenu -i -p "Choose input: ")
	NAME=$(pactl list sources | grep -B 1 "$DESCRIPTION" | grep Name | grep -v monitor | awk '{$1=""; print $0}')

	echo $NAME
	echo $DESCRIPTION

	if [[ -z "$DESCRIPTION" ]];
	then
		exit 0
	fi

	pactl set-default-source $NAME
	notify-send "Changing audio sink" "The audio input has been changed to $DESCRIPTION"
}

choose_output(){
	DESCRIPTION=$(pactl list sinks  | grep  Description | awk '{$1=""; print $0}' | wofi -M multi-contains --dmenu -i -p "Choose output: ")
	NAME=$(pactl list sinks | grep -B 1 "$DESCRIPTION" | grep Name | awk '{$1=""; print $0}')

	echo $NAME
	echo $DESCRIPTION

	if [[ -z "$DESCRIPTION" ]];
	then
		echo "exiting"
		exit 0
	fi

	pactl set-default-sink $NAME
	notify-send "Changing audio output" "The audio input has been changed to $DESCRIPTION"
}

if [[ $1 == input ]];
then
	choose_input
elif [[ $1 == output ]];
then
	choose_output
else
	notify-send "Error!" "Wrong argument!"
fi

exit 0
