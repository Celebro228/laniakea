#!/bin/sh

ok() {
    printf "$1 \033[92m[подтверждение]\033[0m "
    read -r ok
}

repo=https://repo-default.voidlinux.org/current
arch=x86_64

# Ключи xbps
mkdir -pv /mnt/var/db/xbps/keys
cp -v /var/db/xbps/keys/* /mnt/var/db/xbps/keys/
ok "Ключи скопированы"

# Установка базовой системы
XBPS_ARCH=$arch xbps-install -S -r /mnt -R "$repo" base-container ncurses libgcc file less dhcpcd pciutils usbutils kbd iproute2 iputils iwd opendoas wifi-firmware void-artwork traceroute ethtool kmod acpid eudev sof-firmware xfsprogs
ok "Базовая система установлена"

# Ядро
XBPS_ARCH=$arch xbps-install -S -r /mnt -R "$repo" linux-mainline linux-firmware
ok "Ядро linux-mainline установлено"

# Fstab
xgenfstab -U /mnt > /mnt/etc/fstab
echo "[fstab]"
cat /mnt/etc/fstab
ok "fstab сгенерирован"
