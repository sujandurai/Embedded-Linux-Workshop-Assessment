#!/usr/bin/env bash
# Read-only Linux file permissions and basic security audit script.

set -euo pipefail

echo "=========================================="
echo "File Permissions & Security Audit"
echo "Host: $(hostname)"
echo "User: $(whoami)"
echo "Date: $(date -Is)"
echo "=========================================="
echo

echo "--- 1. Current User Identity & Umask ---"
id
echo "umask: $(umask)"
echo

echo "--- 2. Home Directory Permissions ---"
ls -ld "$HOME"
if [[ -d "$HOME/.ssh" ]]; then
    stat -c '%a %U:%G %n' "$HOME/.ssh"
else
    echo "$HOME/.ssh not present"
fi
echo

echo "--- 3. Critical Account File Permissions ---"
for f in /etc/passwd /etc/group /etc/shadow /etc/gshadow /etc/sudoers; do
    if [[ -e "$f" ]]; then
        stat -c '%a %U:%G %n' "$f"
    fi
done
echo

echo "--- 4. Default Password Ageing (/etc/login.defs) ---"
grep -E '^(PASS_MAX_DAYS|PASS_MIN_DAYS|PASS_WARN_AGE)' /etc/login.defs || true
echo

echo "--- 5. Sample SUID Binaries in /usr/bin (max 20) ---"
find /usr/bin -maxdepth 1 -type f -perm -4000 2>/dev/null | sort | head -n 20
echo

echo "--- 6. World-Writable Directories in /tmp (max 10) ---"
find /tmp -maxdepth 1 -type d -perm -0002 2>/dev/null | sort | head -n 10
echo

echo "Audit complete (read-only)."
