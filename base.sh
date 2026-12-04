#!/bin/sh

ok() {
    printf "$1 \033[92m[подтверждение]\033[0m "
    read -r ok
}

question() {
    printf "$1 \033[91m[y/N]\033[0m "
    read -r answer
}

# Имя хоста
echo "laniakea" > /mnt/etc/hostname
ok "hostname установлен"

# Создать пользователя?
question "Создать пользователя?"
if [ "$answer" = "y" ]; then
    echo "Введите имя пользователя:"
    read -r username
    useradd -m -G wheel "$username"
    echo "Введите пароль для пользователя $username:"
    passwd "$username"
    ok "Пользователь $username создан"
fi

# Паролль root
question "Установить пароль для root?"
if [ "$answer" = "y" ]; then
    echo "Введите пароль для root:"
    passwd
    ok "Пароль для root установлен"
fi

# Nonfree
xbps-install -S void-repo-nonfree
ok "Репозиторий nonfree включен"

# Установка пакетов
xbps-install -S mangowc yazi helix foot fuzzel wbg  iwd dbus cronie tlp xdg-desktop-portal alsa-utils apulse bluez bluez-alsa
ok "Пакеты установлены"

# Intel Ucode
question "Установить Intel Ucode?"
if [ "$answer" = "y" ]; then
    xbps-install -S intel-ucode
    ok "Intel Ucode установлен"
fi

# AMD Ucode
question "Установить AMD Ucode?"
if [ "$answer" = "y" ]; then
    xbps-install -S linux-firmware-amd
    ok "AMD Ucode установлен"
fi

# Intel драйверы
question "Установить Intel драйверы?"
if [ "$answer" = "y" ]; then
    xbps-install -S mesa-dri vulkan-loader linux-firmware-intel mesa-vulkan-intel intel-video-accel
    ok "Intel драйверы установлены"
fi

# AMD драйверы
question "Установить AMD драйверы?"
if [ "$answer" = "y" ]; then
    xbps-install -S mesa-dri vulkan-loader linux-firmware-amd mesa-vulkan-radeon mesa-vaapi
    ok "AMD драйверы установлены"
fi

# Nvidia драйверы
question "Установить Nvidia драйверы?"
if [ "$answer" = "y" ]; then
    xbps-install -S nvidia-firmware nvidia nvidia-vaapi-driver
    ok "Nvidia драйверы установлены"
fi
