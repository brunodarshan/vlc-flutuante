#!/bin/bash
# Installs for the current user, starts now and at every login.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
bin=~/.local/bin/vlc-on-corner
install -Dm755 vlc-on-corner "$bin"
mkdir -p ~/.config/autostart
cat > ~/.config/autostart/vlc-on-corner.desktop <<EOF
[Desktop Entry]
Type=Application
Name=VLC on Corner
Comment=Floating VLC miniature when you leave the player window
Exec=$bin
OnlyShowIn=LXQt;
EOF
"$bin" register-shortcut
pkill -TERM -u "$USER" -f "^/usr/bin/python3 $bin\$" && sleep 2 || true
setsid -f "$bin" >/dev/null 2>&1 </dev/null
echo "installed and running"
