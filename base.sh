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

# Включить службы
ln -sv /etc/sv/dbus /var/service/
ln -sv /etc/sv/cronie /var/service/
ln -sv /etc/sv/tlp /var/service/
ln -sv /etc/sv/dhcpcd /var/service/
ln -sv /etc/sv/iwd /var/service/
ok "Службы включены"

# Загрузчик
grub-install --target=x86_64-efi --efi-directory=/boot/efi --bootloader-id="Laniakea"
ok "Загрузчик установлен"

ok "Настройка завершена"
