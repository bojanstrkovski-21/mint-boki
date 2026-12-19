#!/usr/bin/env bash
# mint-to-do section I. Remove only the packages listed there.
set -euo pipefail

packages=(
	transmission-gtk
	transmission-common
	transmission-qt
	transmission-cli
	hexchat
	gnome-calendar
	rhythmbox
	rhythmbox-data
)

export DEBIAN_FRONTEND=noninteractive

sudo apt-get remove -y "${packages[@]}"
sudo apt-get autoremove -y
