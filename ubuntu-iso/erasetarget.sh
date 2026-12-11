#!/bin/sh
BOOT=/dev/sda
umount ${BOOT}*
dd if=/dev/zero of=${BOOT} bs=1M count=1024 conv=notrunc,fsync
