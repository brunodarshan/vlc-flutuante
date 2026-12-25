#!/bin/bash
# Instala para o usuário atual, inicia agora e a cada login.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
bin=~/.local/bin/vlc-flutuante
install -Dm755 vlc-flutuante "$bin"
mkdir -p ~/.config/autostart
cat > ~/.config/autostart/vlc-flutuante.desktop <<FIM
[Desktop Entry]
Type=Application
Name=VLC flutuante
Comment=Miniatura do VLC ao sair da janela
Exec=$bin
OnlyShowIn=LXQt;
FIM
"$bin" registrar-atalho
pkill -TERM -u "$USER" -f "^/usr/bin/python3 $bin\$" && sleep 2 || true
setsid -f "$bin" >/dev/null 2>&1 </dev/null
echo "instalado e rodando"
