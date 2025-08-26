LB_FLAGS=--distribution trixie --binary-image iso-hybrid \
  --archive-areas "main contrib non-free-firmware" \
  --updates true --security true --backports true \
  --apt-recommends false \
  --firmware-chroot true --firmware-binary true \
  --chroot-filesystem squashfs \
  --chroot-squashfs-compression-type zstd \
  --chroot-squashfs-compression-level 15 \
  --uefi-secure-boot auto \
  --memtest memtest86+ \
  --debian-installer none \
  --bootappend-live "boot=live quiet splash locales=en_US.UTF-8 keyboard-layouts=us timezone=America/Los_Angeles"

setup:
	lb clean
	lb config $(LB_FLAGS)

build: config
	lb build

clean:
	lb clean --purge

shell:
	sudo chroot chroot /bin/bash || true
