echo "Serial number:	${serial#}"

setenv bootargs "console=ttyS2,115200"
setenv fdtoverlay_addr_r "0x61e00000"
setenv initrd_high "0x7fffffff"

if test -e mmc 2:2 /bin/sh; then
	fsuuid mmc 2:2 rootuuid
	echo "Found root filesystem on MMC 2:2 with UUID=${rootuuid}"
	setenv bootargs "${bootargs} root=UUID=${rootuuid}"
else
	echo "Root filesystem not found!"
fi

if test -e mmc 2:1 ${bootfile}; then
	echo "Booting from MMC 2:1..."
	sysboot mmc 2:1 any
fi

echo "Fallback to UMS on MMC 2..."
ums 0 mmc 2:0
