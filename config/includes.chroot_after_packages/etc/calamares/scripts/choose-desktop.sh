#!/bin/sh
set -e
echo gnome > /tmp/desktop-choice
if command -v whiptail >/dev/null 2>&1; then
  whiptail --backtitle "Desktop Selection" --title "Choose Desktop" \
    --menu "Select a desktop environment to install" 20 70 10 \
    gnome "GNOME (Wayland)" plasma "KDE Plasma (Wayland)" cinnamon "Cinnamon" \
    2> /tmp/desktop-choice || true
fi
[ -s /tmp/desktop-choice ] || echo gnome > /tmp/desktop-choice
