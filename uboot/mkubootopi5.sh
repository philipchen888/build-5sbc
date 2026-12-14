#!/bin/sh
BOOT=/dev/sda
umount ${BOOT}*
dd if=/dev/zero of=${BOOT} bs=1M count=1024 conv=notrunc,fsync
parted -s ${BOOT} mklabel gpt
parted -s ${BOOT} unit s mkpart loader1 64 16383
parted -s ${BOOT} unit s mkpart loader2 16384 32767
dd if=./out/idbloader.img of=${BOOT} bs=4096 seek=8 conv=notrunc,fsync
dd if=./out/u-boot.itb of=${BOOT} bs=4096 seek=2048 conv=notrunc,fsync
