# 🦋 Femboy OS

**Arch Linux based. Hyprland powered. Cute by design.**

Femboy OS is a custom Arch-based Linux distribution. The base system is Arch Linux; the graphical session uses **Hyprland**, a dynamic Wayland compositor/window manager.

## First target

- Arch Linux base
- x86_64
- Hyprland window manager/compositor
- Waybar
- Wofi application launcher
- Kitty terminal
- Mako notifications
- PipeWire/WirePlumber
- NetworkManager + Bluetooth
- Thunar file manager
- Firefox
- Papirus icons + Noto fonts
- Custom Femboy OS wallpaper/branding
- BIOS + UEFI bootable ISO
- GitHub Actions ISO build
- SHA256 checksum

## Build

Run on a Linux host with Docker:

```bash
chmod +x scripts/build-iso.sh
./scripts/build-iso.sh
```

Output: `out/FemboyOS-0.1.0-x86_64.iso`

## Roadmap

- [x] Arch base
- [x] Hyprland window manager
- [x] Waybar / Wofi / Kitty
- [x] Network/audio foundations
- [x] Branded ISO
- [ ] Femboy OS Shell
- [ ] Custom Settings Center
- [ ] Theme engine
- [ ] App Store
- [ ] Graphical installer
- [ ] VMware/OVA image
- [ ] First stable release
