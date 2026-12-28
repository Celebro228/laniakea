#!/bin/sh
source ./func.sh

cp -fv ./config/rc.conf /etc/rc.conf
cp -fv ./config/libc-locales /etc/default/libc-locales
xbps-reconfigure -f glibc-locales
ok "Настройки локализации применены"

cp -fv ./config/grub /etc/default/grub
grub-mkconfig -o /boot/grub/grub.cfg
ok "Настройки grub завершены"

cp -fv ./config/tlp.conf /etc/tlp.conf
ok "Настройки TLP применены"

cp -fv ./config/doas.conf /etc/doas.conf
chown root:root /etc/doas.conf
chmod 0400 /etc/doas.conf
ok "Doas настроен"

for user_home in /home/*; do
    [ -d "$user_home" ] || continue
    username=$(basename "$user_home")

    cp -fv ./config/helix.toml $user_home/.config/helix/config.toml
    ok "Настройки helix применены для пользователя $username"

    chsh -s $(which fish) "$username"
    ok "Fish установлен по умолчанию для пользователя $username"

    cp -fv ./config/mango.conf $user_home/.config/mango/config.conf
    ok "Mango WM настроен"
done

xbps-reconfigure -fa
ok "xbps reconf"

ok "копирование конфигов завершено"
