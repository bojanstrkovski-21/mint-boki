#!/usr/bin/env bash
# mint-to-do section I, plus the Rhythmbox plugins that depend on rhythmbox.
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
	rhythmbox-plugins
	rhythmbox-plugin-tray-icon
)

export DEBIAN_FRONTEND=noninteractive

sudo apt-get remove -y "${packages[@]}"
sudo apt-get autoremove -y
