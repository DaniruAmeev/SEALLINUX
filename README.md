# SEALLINUX 🦭

**An Arch Linux-based live Linux distribution.**

SEALLINUX is a personal x86_64 Linux distribution project built with [Archiso](https://wiki.archlinux.org/title/Archiso), featuring KDE Plasma and COSMIC Greeter with custom SEALLINUX branding.

> **Project status:** First 1.0 ISO built and successfully booted in QEMU using the BIOS boot entry. UEFI boot and installation to physical hardware have not yet been verified.

## SEALLINUX 1.0

- Base: Arch Linux
- Architecture: x86_64
- Desktop: KDE Plasma 6 (Wayland)
- Login manager: COSMIC Greeter via greetd
- Boot modes configured: BIOS (Syslinux) and UEFI (systemd-boot)
- Live account: `seal`
- ISO filename: `seallinux-1.0-x86_64.iso`

The first ISO was approximately 2.0 GB. A downloadable ISO will be attached to the **v1.0 GitHub Release** when uploaded.

## Build from source

On an Arch Linux x86_64 system:

```bash
sudo pacman -Syu archiso
```

Clone this repository and build from its profile directory:

```bash
git clone https://github.com/DaniruAmeev/SEALLINUX.git
cd SEALLINUX
sudo mkarchiso -v -w "$PWD/work" -o "$PWD/out" "$PWD/profile"
```

The generated ISO will be placed in `out/`.

## Testing

The first build successfully reached the COSMIC Greeter and KDE Plasma desktop in QEMU using the BIOS boot option.

UEFI boot, installation workflows, suspend/resume, hardware-specific graphics, and broader hardware compatibility still need testing.

## Live image account

The initial development image uses the temporary live account:

- Username: `seal`
- Password: `seal`

This is a shared test credential baked into the development ISO. Do not reuse it for personal accounts or treat it as a secure account. A future public image should replace it with a safer first-boot setup.

## Contributing and feedback

Bug reports and suggestions are welcome through GitHub Issues. Please include the ISO version, boot mode (BIOS or UEFI), virtual machine or hardware details, and relevant logs.

## Disclaimer

SEALLINUX is an independent community project based on Arch Linux. It is not affiliated with or endorsed by the Arch Linux project.
