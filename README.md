# 🦋 Femboy OS

A cute, customizable Debian-based desktop Linux distribution.

**Status:** 0.1.0 Butterfly — early development.

## Foundation

Femboy OS now uses **Debian 13 (Trixie) + Debian live-build** as its Linux base. Debian's live-build is used to generate Debian-based live images and supports hybrid ISO images suitable for physical media and virtual machines. citeturn573657search0turn573657search9

The first desktop target is XFCE because it gives us a stable, lightweight base while we build the custom Femboy OS shell on top.

Included in the first foundation:
- XFCE desktop
- LightDM
- NetworkManager
- PipeWire/WirePlumber
- Firefox ESR
- QEMU/VM guest integration
- Papirus icons and Noto fonts
- Femboy OS branding and butterfly wallpaper
- BIOS/UEFI-friendly hybrid ISO
- GitHub Actions build + QEMU smoke test

## Build

On Debian/Ubuntu:

```bash
sudo apt update
sudo apt install live-build qemu-system-x86 qemu-utils xorriso
make build
```

Output: `dist/FemboyOS-0.1.0-amd64.iso`

## Roadmap

- [x] Debian base
- [x] Live ISO build
- [x] XFCE desktop
- [x] Femboy OS branding
- [x] CI build
- [ ] Custom Femboy OS Shell
- [ ] Custom Settings Center
- [ ] Theme engine
- [ ] App Store
- [ ] Custom installer
- [ ] Dedicated theme/wallpaper packs
- [ ] VMware/OVA artifact
- [ ] Stable 1.0

## License

Licensing for custom code/assets and third-party components will be documented as the project grows.
