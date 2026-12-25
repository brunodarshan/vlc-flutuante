#!/bin/bash
# Instala para o usuário atual, inicia agora e a cada login.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
bin=~/.local/bin/vlc-on-corner
install -Dm755 vlc-on-corner "$bin"
mkdir -p ~/.config/autostart
cat > ~/.config/autostart/vlc-on-corner.desktop <<FIM
[Desktop Entry]
Type=Application
Name=VLC on Corner
Comment=Miniatura do VLC ao sair da janela
Exec=$bin
OnlyShowIn=LXQt;
FIM
"$bin" registrar-atalho
pkill -TERM -u "$USER" -f "^/usr/bin/python3 $bin\$" && sleep 2 || true
setsid -f "$bin" >/dev/null 2>&1 </dev/null
echo "instalado e rodando"
