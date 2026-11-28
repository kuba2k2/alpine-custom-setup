# H96 Mini H8

Buildroot generates the following outputs in `images/`:

- `bootfs/` - kernel, initramfs, modloop and APK packages for Alpine Linux
- `bootfs.img` - FAT32 image of the bootfs directory
- `sdcard.img` - microSD card image with bootfs and U-Boot
- `u-boot.itb` - U-Boot with DTB and OP-TEE, for updating existing installation in `/boot`

## Flash SD card image

Flash `sdcard.img` to a microSD card, using e.g. `dd` or `Win32DiskImager`.

Insert the SD card into the device - it should start booting Alpine Linux.

Connect an UART adapter or HDMI monitor to access the Linux console. Login as root.

## Enable network connectivity

Refer to [network.md](../../docs/network.md). The following steps won't work without a working Internet connection.

To reload Wi-Fi drivers after installing firmware:

```bash
rmmod brcmfmac; modprobe brcmfmac
```

The required Wi-Fi firmware is automatically installed in the `apkovl`.

## Create & format root volume

Note: this step installs Linux to SD card, not the eMMC (my device had a dead chip).

First, create the root volume using `fdisk /dev/mmcblk?`:

- `n` / `p` / `2` / `266240` / `<Enter>` - create a partition taking up the remaining free space
- `t` / `2` / `83` - set type to Linux (optional, should already be set)
- `p` - show the partition table

The partition table should now look like this:

```
Device       Boot StartCHS    EndCHS        StartLBA     EndLBA    Sectors  Size Id Type
/dev/mmcblk2p1 *  0,65,2      16,146,2          4096     266239     262144  128M  c Win95 FAT32 (LBA)
/dev/mmcblk2p2    905,85,1    1023,146,2      266240   15728639   15462400 7550M 83 Linux
```

Exit `fdisk` and write changes using `w`. If it fails to reread the partition table, reboot the system (remember to configure network again).

Format the root volume:

```bash
apk add e2fsprogs					# install mkfs.ext4
mkfs.ext4 -L rootfs /dev/mmcblk?p2	# format the root volume
```

## Install the OS

Refer to [install.md](../../docs/install.md).

Rebooting will boot the installed OS. Next, follow the [post-install guide](../../docs/alpine.md).

## Extra: built-in LED display

To enable support for the built-in LED clock and status display, add the following line to `/boot/extlinux/extlinux.conf`:

```
FDTOVERLAYS /boot/dtbs-acs/tm16xx-display-fd6551.dtbo
```

To automatically start the [default `display-service`](https://github.com/jefflessard/tm16xx-display/blob/main/display-service), enable the service unit:

```
rc-update add display boot
```

## Extra: GPIO assignment

GPIO     | Pin | Name     | Usage
---------|-----|----------|----------------------------
GPIO0_A0 | 0   | gpio0-0  | Display CLK
GPIO0_A1 | 1   | gpio0-1  | Display DAT
GPIO0_D4 | 28  | gpio0-28 | Wi-Fi host wake
GPIO1_A3 | 35  | gpio1-3  | Codec enable
GPIO1_A7 | 39  | gpio1-7  | LED green (unused)
GPIO1_B0 | 40  | gpio1-8  | Wi-Fi/Bluetooth clock (32k)
GPIO1_B1 | 41  | gpio1-9  | Console RX/TX (UART2)
GPIO1_B2 | 42  | gpio1-10 | Console RX/TX (UART2)
GPIO1_B6 | 46  | gpio1-14 | SD Card power (MMC0)
GPIO1_B7 | 47  | gpio1-15 | SD Card CMD (MMC0)
GPIO1_C0 | 48  | gpio1-16 | SD Card CLK (MMC0)
GPIO1_C1 | 49  | gpio1-17 | SD Card CD (MMC0, unused)
GPIO1_C2 | 50  | gpio1-18 | SD Card D0-D3 (MMC0)
GPIO1_C3 | 51  | gpio1-19 | SD Card D0-D3 (MMC0)
GPIO1_C4 | 52  | gpio1-20 | SD Card D0-D3 (MMC0)
GPIO1_C5 | 53  | gpio1-21 | SD Card D0-D3 (MMC0)
GPIO2_D2 | 90  | gpio2-26 | Wi-Fi power
GPIO2_D5 | 93  | gpio2-29 | Bluetooth power
GPIO3_A0 | 96  | gpio3-0  | Wi-Fi CLK (MMC1)
GPIO3_A1 | 97  | gpio3-1  | Wi-Fi CMD (MMC1)
GPIO3_A2 | 98  | gpio3-2  | Wi-Fi D0-D3 (MMC1)
GPIO3_A3 | 99  | gpio3-3  | Wi-Fi D0-D3 (MMC1)
GPIO3_A4 | 100 | gpio3-4  | Wi-Fi D0-D3 (MMC1)
GPIO3_A5 | 101 | gpio3-5  | Wi-Fi D0-D3 (MMC1)
GPIO3_A6 | 102 | gpio3-6  | Bluetooth RTS (UART1)
GPIO3_A7 | 103 | gpio3-7  | Bluetooth CTS (UART1)
GPIO3_B5 | 109 | gpio3-13 | Bluetooth RX/TX (UART1)
GPIO3_B6 | 110 | gpio3-14 | Bluetooth RX/TX (UART1)
GPIO3_D1 | 121 | gpio3-25 | Boot button
GPIO3_D2 | 122 | gpio3-26 | Bluetooth host wake (unused)
GPIO3_D3 | 123 | gpio3-27 | Bluetooth device wake (unused)
