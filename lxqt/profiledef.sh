#!/usr/bin/env bash
# shellcheck disable=SC2034

iso_name="knb-archiso-lxqt"
iso_label="KNBARCH_LXQT"
iso_publisher="KNBnoob1 <https://knbn1.github.io>"
iso_application="knb's custom archiso profile - lxqt edition"
iso_version="$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y.%m.%d)"
install_dir="arch"
bootmodes=('bios.syslinux'
           'uefi.grub')
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'zstd' '-Xcompression-level' '15' '-b' '1M')
bootstrap_tarball_compression=(xz -9e)
file_permissions=(
  ["/etc/shadow"]="0:0:400"
)
