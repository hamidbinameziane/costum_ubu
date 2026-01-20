#!/bin/bash

set -eux

# This script trims down the base Ubuntu 22.04 rootfs.
# It removes unnecessary (for our purposes) packages like
# thunderbird, libreoffice, rhythmbox, aisleriot etc.

apt remove -y --purge \
	aisleriot \
	gnome-mahjongg \
	gnome-mines \
	gnome-sudoku \
	'libreoffice*' \
	rhythmbox \
	shotwell \
	thunderbird \
	zsys \
	transmission-gtk \
	remmina \
	simple-scan \
	cheese \
	gnome-calendar \
	gnome-todo \
	gnome-weather \
	gnome-maps \
	gnome-contacts

# Remove Language Packs (Keep English and Arabic)
# Lists packages starting with language-pack- or language-pack-gnome-
# and filters OUT those containing '-en' or '-ar'
LANG_PACKS=$(dpkg -l | grep -E "^ii\s+(language-pack-[a-z]+|language-pack-gnome-[a-z]+)" | awk '{print $2}' | grep -vE -e "-(en|ar)(-[a-z]+)?$")

if [ -n "$LANG_PACKS" ]; then
	apt remove -y --purge $LANG_PACKS
fi

# Remove help files for other languages
DOC_LANGS=$(dpkg -l | grep -E "^ii\s+gnome-user-docs-[a-z]+" | awk '{print $2}' | grep -vE -e "-(en|ar)$")
if [ -n "$DOC_LANGS" ]; then
	apt remove -y --purge $DOC_LANGS
fi

# Remove Themes and Wallpapers (Keep Yaru/Adwaita)
apt remove -y --purge \
	humanity-icon-theme \
	ubuntu-mono \
	dmz-cursor-theme \
	'ubuntu-wallpapers-*'

# Re-install default wallpaper
apt install -y ubuntu-wallpapers-jammy

# Remove printer drivers (large size, rarely used in contests)
apt remove -y --purge 'printer-driver-*'

# remove unused packages
apt autoremove -y
