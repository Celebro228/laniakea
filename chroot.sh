#!/bin/sh
source ./func.sh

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


# Репы
XBPS_ARCH=$arch xbps-install -S -r /mnt -R "$repo" void-repo-nonfree void-repo-multilib void-repo-multilib-nonfree
ok "Репозиторий nonfree включен"

# Пакеты
XBPS_ARCH=$arch xbps-install -S -r /mnt -R "$repo" iwd dbus cronie tlp tlp-pd alsa-utils apulse bluez bluez-alsa fish-shell fastfetch btop lsd grub-x86_64-efi
ok "Пакеты установлены"

# Оболочка
XBPS_ARCH=$arch xbps-install -S -r /mnt -R "$repo" mangowc helix foot fuzzel wbg iwgtk xdg-desktop-portal-wlr
ok "Базовая оболочка установлена"


# Менеджер
XBPS_ARCH=$arch xbps-install -S -r /mnt -R "$repo" yazi ffmpeg 7zip jq poppler fd ripgrep fzf zoxide resvg ImageMagick
ok "Файловый менеджер установлен"

# Fstab
xgenfstab -U /mnt > /mnt/etc/fstab
echo "[fstab]"
cat /mnt/etc/fstab
ok "fstab сгенерирован"

ok "Базовая установка завершена, зайдите в xchroot /mnt /bin/sh и запустите ./base.sh для дальнейшей настройки"
