# Cascade Linux
Debian distro with a virtualization and sandboxing focus. Makes a number of customizations to the base Debian desktop install.


# Features
Project is still a work in progress, unchecked boxes are unimplemented.
- [x] Normal Debian desktop experience with additional tools, hardening, and other tweaks.
- [ ] AppImages work out of the box (FUSE)
- [ ] Flatpak and it's GNOME software center plugin
- [ ] [Podman](https://github.com/containers/podman) (Docker/OCI containers), [Distrobox](https://distrobox.it/), and [VanillaOS's APX](https://github.com/Vanilla-OS/apx)
-


# ISO Build Instructions
- Clone inside of a Debian 13 or Cascade Linux VM
- apt install live-build debootstrap xorriso squashfs-tools grub-pc-bin grub-efi-amd64-bin mtools make
- make setup
- make build
