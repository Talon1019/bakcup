#!/usr/bin/env bash
# Enable hibernate-on-lid-close for HP EliteBook 645 G9 (CachyOS, btrfs root, Limine)
set -euo pipefail

SWAPFILE=/swap/swapfile
SIZE=16G

# 1. Create NOCOW swapfile (must be in a +C directory, created AFTER chattr)
if [ ! -e "$SWAPFILE" ]; then
    mkdir -p /swap
    chattr +C /swap
    fallocate -l "$SIZE" "$SWAPFILE"
    chmod 600 "$SWAPFILE"
    mkswap "$SWAPFILE"
fi
lsattr "$SWAPFILE" | grep -q 'C' || { echo "ERROR: swapfile is CoW (compression/COW not disabled)"; exit 1; }
swapon -p 10 "$SWAPFILE" 2>/dev/null || true

# 2. fstab entry (lower priority than zram so zram is used first)
grep -q "$SWAPFILE" /etc/fstab || echo "$SWAPFILE none swap defaults,pri=10 0 0" >> /etc/fstab

# 3. Compute resume offset + root UUID
ROOT_UUID=$(findmnt -no UUID /)
if command -v btrfs >/dev/null && btrfs inspect-internal map-show "$SWAPFILE" >/dev/null 2>&1; then
    OFFSET=$(btrfs inspect-internal map-show "$SWAPFILE" | awk '/physical/ {print $4; exit}' | head -1)
    # fallback parse: field layout may differ, try any number on a physical line
    if [ -z "${OFFSET:-}" ]; then
        OFFSET=$(btrfs inspect-internal map-show "$SWAPFILE" | grep -i physical | grep -oE '[0-9]+' | head -1)
    fi
else
    OFFSET=""
fi
echo "root UUID: $ROOT_UUID   resume_offset: ${OFFSET:-<auto-detect by systemd>}"

# 4. Add resume params to Limine kernel cmdline
LIMINE_CONF=$(find /boot -maxdepth 3 \( -name 'limine.conf' -o -name 'limine.conf.d' \) 2>/dev/null | head -1)
if [ -z "$LIMINE_CONF" ]; then
    echo "ERROR: could not find limine.conf"; exit 1
fi
echo "--- limine.conf before ---"
grep -n 'kernel_cmdline' "$LIMINE_CONF" || true
RESUME_ARGS="resume=UUID=$ROOT_UUID"
[ -n "$OFFSET" ] && RESUME_ARGS="$RESUME_ARGS resume_offset=$OFFSET"
sed -i -E "s/^(kernel_cmdline:.*)$/\1 $RESUME_ARGS/" "$LIMINE_CONF"
echo "--- limine.conf after ---"
grep -n 'kernel_cmdline' "$LIMINE_CONF"

# 5. Lid switch -> hibernate (drop-in overrides logind.conf)
mkdir -p /etc/systemd/logind.conf.d
cat > /etc/systemd/logind.conf.d/99-lid-hibernate.conf <<'EOF'
[Login]
HandleLidSwitch=hibernate
HandleLidSwitchExternalPower=suspend
HandleLidSwitchDocked=ignore
EOF

systemctl restart systemd-logind
busctl get-property org.freedesktop.login1 /org/freedesktop/login1 org.freedesktop.login1.Manager HandleLidSwitch

echo
echo "Done. NOW REBOOT so the new kernel cmdline (resume=...) takes effect."
echo "After reboot, test with: systemctl hibernate  (plugged in first!)"
