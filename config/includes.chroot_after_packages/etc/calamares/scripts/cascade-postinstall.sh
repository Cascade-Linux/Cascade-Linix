#!/bin/sh
set -e
CHOICE="$(cat /tmp/desktop-choice 2>/dev/null || echo gnome)"
echo "yourdistro" > /etc/hostname

# Set default display manager per desktop
case "$CHOICE" in
  gnome)    debconf-set-selections <<EOF
gdm3 shared/default-x-display-manager select gdm3
EOF
            ;;
  plasma)   debconf-set-selections <<EOF
sddm shared/default-x-display-manager select sddm
EOF
            ;;
  cinnamon) debconf-set-selections <<EOF
lightdm shared/default-x-display-manager select lightdm
EOF
            ;;
esac

systemctl enable NetworkManager.service || true
