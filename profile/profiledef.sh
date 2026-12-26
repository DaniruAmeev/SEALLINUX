#!/usr/bin/env bash
# shellcheck disable=SC2034

iso_name="seallinux"
iso_label="SEALLINUX_1_0"
iso_publisher="SEALLINUX Project"
iso_application="SEALLINUX X86 Live"
iso_version="1.0"
install_dir="seallinux"
bootmodes=('bios.syslinux'
           'uefi.systemd-boot')
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'xz' '-Xbcj' 'x86,arm64' '-b' '1M' '-Xdict-size' '1M' '-no-fragments' '-processors' '2')
bootstrap_tarball_compression=('zstd' '-c' '-T0' '--auto-threads=logical' '--long' '-19')
kernel_params_aarch64="clk_ignore_unused pd_ignore_unused arm64.nopauth"
file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/etc/gshadow"]="0:0:400"
  ["/root"]="0:0:750"
  ["/root/.automated_script.sh"]="0:0:755"
  ["/root/.gnupg"]="0:0:700"
  ["/usr/local/bin/choose-mirror"]="0:0:755"
  ["/usr/local/bin/Installation_guide"]="0:0:755"
  ["/usr/local/bin/livecd-sound"]="0:0:755"
  ["/home/seal"]="1000:1000:0755"
  ["/home/seal/.local"]="1000:1000:0755"
  ["/home/seal/.local/state"]="1000:1000:0755"
  ["/home/seal/.local/state/cosmic"]="1000:1000:0755"
  ["/home/seal/.local/state/cosmic/com.system76.CosmicBackground"]="1000:1000:0755"
  ["/home/seal/.local/state/cosmic/com.system76.CosmicBackground/v1"]="1000:1000:0755"
  ["/home/seal/.local/state/cosmic/com.system76.CosmicBackground/v1/wallpapers"]="1000:1000:0644"
)
