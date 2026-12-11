#!/usr/bin/env bash
# Sets up daily background updates via systemd user timer for Brave Beta (ByHannsMadrid)
# Copyright (c) 2026 Hanns Madrid (HannsMadrid) - https://dev-hanns.madrid.im
# Licensed under the MIT License

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SYSTEMD_USER_DIR="$HOME/.config/systemd/user"
mkdir -p "$SYSTEMD_USER_DIR"

chmod +x "$SCRIPT_DIR/update.sh"

cat > "$SYSTEMD_USER_DIR/brave-beta-appimage-update.service" << EOF
[Unit]
Description=Update Unofficial Brave Beta AppImage (ByHannsMadrid)
After=network-online.target
Wants=network-online.target

[Service]
Type=oneshot
ExecStart=$SCRIPT_DIR/update.sh
EOF

cat > "$SYSTEMD_USER_DIR/brave-beta-appimage-update.timer" << EOF
[Unit]
Description=Daily check for Brave Beta (ByHannsMadrid) AppImage updates

[Timer]
OnCalendar=daily
Persistent=true
RandomizedDelaySec=1h

[Install]
WantedBy=timers.target
EOF

systemctl --user daemon-reload
systemctl --user enable --now brave-beta-appimage-update.timer

echo "Automatic daily updates enabled for Brave Beta (ByHannsMadrid)!"
echo "Check timer status anytime with: systemctl --user list-timers"
