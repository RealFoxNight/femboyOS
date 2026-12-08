#!/usr/bin/env bash
set -e
useradd -m -G wheel,audio,video,storage,input -s /bin/bash femboy || true
echo 'femboy:femboy' | chpasswd
systemctl enable NetworkManager
systemctl enable bluetooth
mkdir -p /home/femboy/.config/hypr /home/femboy/.config/waybar /home/femboy/.config/wofi /home/femboy/.config/mako
cp -r /etc/skel/.config/* /home/femboy/.config/ 2>/dev/null || true
chown -R femboy:femboy /home/femboy
