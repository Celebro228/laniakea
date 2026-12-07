#!/bin/sh
source ./func.sh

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
    xbps-install -S nvidia nvidia-firmware nvidia-vaapi-driver
    ok "Nvidia драйверы установлены"
fi

ok "Настройка драйверов завершена"
