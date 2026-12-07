#!/bin/sh
source ./func.sh

cp -fv ./config/rc.conf /etc/rc.conf
cp -fv ./config/libc-locales /etc/default/libc-locales
xbps-reconfigure -f glibc-locales
ok "Настройки локализации применены"

cp -fv ./config/tlp.conf /etc/tlp.conf
ok "Настройки TLP применены"

for user_home in /home/*; do
    [ -d "$user_home" ] || continue
    username=$(basename "$user_home")

    cp -fv ./config/helix.toml $user_home/.config/helix/config.toml
    ok "Настройки helix применены для пользователя $username"

    chsh -s $(which fish) "$username"
done
