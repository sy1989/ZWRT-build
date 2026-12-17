# SPDX-License-Identifier: GPL-2.0-only
#
# ZTE ZXHN HX5-FM1Pro (China Mobile FTTR master, G7615 V1 hardware family):
#  - ZX279132, 512 MiB DDR, 256 MiB SPI-NAND on Syzygy prod-single-104 layout
#    (12 MiB FIT kernel @ 0x00d00000 + 1 MiB bootmeta + 104 MiB rootfs UBI
#     @ 0x01a00000 + 125 MiB dedicated rootfs_data UBI @ 0x08200000).
#  - MediaTek MT7976CN + MT7916AN AX3000 DBDC Wi-Fi, 2.5G RTL8221B lan1,
#    3x 1G lan2..lan4, dual USB 3.0, adaptive multi-BOSA PON on i2c0.
#
# Loaded into target/linux/zte/image/boards/community/ by the build workflow.

define Device/zte_hx5_fm1pro
  $(Device/zte-zx279132-onu-syzygy)
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN HX5-FM1Pro
  DEVICE_DTS := zx279132-zte-hx5-fm1pro
  DEVICE_PACKAGES += \
	kmod-mt7915e \
	kmod-mt7916-firmware \
	wpad-openssl \
	zte-wlan-caldata \
	zte-meshd \
	luci-app-zte-mesh
  # DTS keeps "zte,g7615" first, so on-device board_name is zte,g7615 and
  # platform.sh normalises every G7615/HX5 variant to it for Syzygy sysupgrade.
  # Keep cu/ct for compatibility; cmcc/hx5-fm1pro stay out (see zte_g7615).
  SUPPORTED_DEVICES += zte,g7615 zte,g7615-cu zte,g7615-ct
endef
TARGET_DEVICES += zte_hx5_fm1pro
