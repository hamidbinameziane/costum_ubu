#!/bin/bash

set -eux

echo "=== Switching to Lightweight Desktop (XFCE) and Installer (Calamares) ==="

# 1. Install XFCE4 and LightDM
# xfce4: The core desktop
# xfce4-goodies: Extra plugins and utilities (like screenshot, power manager)
# lightdm: A lighter display manager than GDM3
echo "Installing XFCE..."
apt install -y xfce4 xfce4-goodies lightdm

# 2. Configure LightDM as the default display manager
echo "Configuring LightDM..."
echo "/usr/sbin/lightdm" > /etc/X11/default-display-manager
dpkg-reconfigure -f noninteractive lightdm

# 3. Install Calamares (Lighter Installer)
echo "Installing Calamares..."
apt install -y calamares

# Copy Calamares configuration
echo "Configuring Calamares..."
mkdir -p /etc/calamares
cp -rv configs/etc/calamares/* /etc/calamares/

# 4. Remove GNOME and Ubiquity
echo "Removing GNOME and Ubiquity..."
apt purge -y \
    ubuntu-desktop \
    ubuntu-session \
    gnome-shell \
    gnome-control-center \
    gdm3 \
    ubiquity \
    ubiquity-frontend-gtk \
    ubiquity-slideshow-ubuntu

# 5. Cleanup autoremove to get rid of GNOME dependencies
apt autoremove -y
