# SPDX-License-Identifier: GPL-2.0-only
#
# ZTE ZXHN HX5-FM1Pro (China Mobile FTTR master, G7615 V1 hardware family):
#  - ZX279132, 512 MiB DDR, 256 MiB SPI-NAND on stock G7615 OEM layout:
#      mtd1 u-boot 3M | mtd2 others 2M | mtd3 parameter tags 2M |
#      mtd4 wlan 2M | mtd5 usercfg 8M | mtd6 middle 6M |
#      mtd7 kernel 40M @ 0x1700000 |
#      mtd8 ubi 193M @ 0x3f00000 (linux,ubi; kernel2/osgi1/osgi2/plugin_data
#      reclaimed, no bbt_reserved partition on this model).
#  - Wi-Fi is taken from the firmware DTS extracted from
#    openwrt-zte-zx279133-zte_g7615-squashfs-sysupgrade.bin:
#    MT7976DN + MT7916AN on PCIe0/PCIe1 + MSI0/MSI1 + WOE offload,
#    caldata read from the "wlan" MTD partition.
#  - 2.5G RTL8221B lan1, 3x 1G lan2..lan4, dual USB 3.0, adaptive multi-BOSA PON.
#
# Loaded into target/linux/zte/image/boards/community/ by the build workflow.
# Inherits raw kernel + shared "ubi" (sysupgrade-tar) template.

define Device/zte_hx5_fm1pro
  $(Device/zte-xgpon-onu-nand-ubi)
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN HX5-FM1Pro
  DEVICE_DTS := zx279132-zte-hx5-fm1pro
  # Keep the OEM FIT config name conf@132SG (matches the G7615/ZX279132
  # product FIT layout). It is harmless for our plain "bootm 0x88000000"
  # path: bootm without a config suffix just uses the FIT default node.
  # ZX279132 OEM U-Boot reads 2-cell (64-bit) mainline load/entry in FIT.
  DEVICE_DTS_CONFIG := conf@132SG
  KERNEL_SIZE := 40960k
  KERNEL_INITRAMFS = kernel-bin | gzip | fit-64bit gzip $$(KDIR)/image-$$(firstword $$(DEVICE_DTS)).dtb with-initrd
  KERNEL = kernel-bin | gzip | fit-64bit gzip $$(KDIR)/image-$$(firstword $$(DEVICE_DTS)).dtb
  DEVICE_PACKAGES += \
	kmod-mt7915e \
	kmod-mt7916-firmware \
	wpad-openssl \
	zte-wlan-caldata \
	zte-meshd \
	luci-app-zte-mesh
  # DTS keeps "zte,g7615" first, so on-device board_name is zte,g7615 and
  # platform.sh's raw kernel + ubi path (CI_KERNPART=kernel, CI_UBIPART=ubi)
  # handles sysupgrade-tar images. Keep cu/ct for compatibility; cmcc and
  # hx5-fm1pro stay out like zte_g7615.
  SUPPORTED_DEVICES += zte,g7615 zte,g7615-cu zte,g7615-ct
endef
TARGET_DEVICES += zte_hx5_fm1pro
