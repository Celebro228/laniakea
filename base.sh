#!/bin/sh
source ./func.sh

# Имя пользователя
echo "Введите имя пользователя:"
read -r username

# Создать пользователя?
question "Создать пользователя?"
if [ "$answer" = "y" ]; then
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
xbps-install -S iwd dbus cronie tlp tlp-pd alsa-utils apulse bluez bluez-alsa fish-shell
xbps-install -S mangowc helix foot fuzzel wbg iwgtk xdg-desktop-portal-wlr fastfetch
xbps-install -S yazi ffmpeg 7zip jq poppler fd ripgrep fzf zoxide resvg ImageMagick
ok "Пакеты установлены"

# Включить службы
ln -sv /etc/sv/dbus /var/service/
ln -sv /etc/sv/cronie /var/service/
ln -sv /etc/sv/tlp /var/service/
ln -sv /etc/sv/dhcpcd /var/service/
ln -sv /etc/sv/iwd /var/service/
ok "Службы включены"

ok "Настройка завершена"
