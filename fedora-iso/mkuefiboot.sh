#!/bin/sh
BOOT=/dev/sda
umount ${BOOT}*
dd if=/dev/zero of=${BOOT} bs=1M count=1024 conv=notrunc,fsync
parted -s ${BOOT} mklabel gpt
parted -s ${BOOT} unit s mkpart boot fat32 32768 1081343
parted -s ${BOOT} set 1 boot on
