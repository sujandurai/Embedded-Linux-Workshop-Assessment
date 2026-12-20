#!/usr/bin/env bash
# Generate initial random passwords, save them outside the repo, and apply
# password ageing rules to all department users.
# Usage:
#   ./password_management.sh --dry-run
#   sudo ./password_management.sh

set -euo pipefail

DRY_RUN=false
if [[ "${1:-}" == "--dry-run" ]]; then
    DRY_RUN=true
elif [[ -n "${1:-}" ]]; then
    echo "Usage: $0 [--dry-run]" >&2
    exit 1
fi

if [[ "$DRY_RUN" == false && "$EUID" -ne 0 ]]; then
    echo "ERROR: Run as root (sudo) or pass --dry-run to preview." >&2
    exit 1
fi

BACKUP_DIR="/root/account_backups"
CRED_FILE="${BACKUP_DIR}/initial_credentials.csv"

MIN_DAYS=7
MAX_DAYS=90
WARN_DAYS=14
USERS_PER_DEPT=10

declare -A DEPARTMENTS=(
    [developers]="dev"
    [testers]="test"
    [devops]="ops"
    [support]="sup"
    [hr]="hr"
    [finance]="fin"
    [sales]="sales"
    [marketing]="mkt"
    [designers]="des"
    [analysts]="ana"
)

mapfile -t SORTED_GROUPS < <(printf '%s\n' "${!DEPARTMENTS[@]}" | sort)

if [[ "$DRY_RUN" == false ]]; then
    install -d -m 700 "$BACKUP_DIR"
    if [[ ! -f "$CRED_FILE" ]]; then
        printf 'username,group,initial_password\n' > "$CRED_FILE"
        chmod 600 "$CRED_FILE"
    fi
fi

configured=0
missing=0

echo "=== Configuring passwords and ageing policies (dry-run=$DRY_RUN) ==="

for grp in "${SORTED_GROUPS[@]}"; do
    prefix="${DEPARTMENTS[$grp]}"
    for i in $(seq -w 1 "$USERS_PER_DEPT"); do
        username="${prefix}${i}"

        if [[ "$DRY_RUN" == true ]]; then
            echo "[DRY-RUN] Set password + chage (-m $MIN_DAYS -M $MAX_DAYS -W $WARN_DAYS -d 0) for $username ($grp)"
            ((configured++)) || true
            continue
        fi

        if ! id "$username" >/dev/null 2>&1; then
            echo "[WARN] User does not exist, skipping: $username"
            ((missing++)) || true
            continue
        fi

        temp_pass="$(openssl rand -base64 12)"
        printf '%s:%s\n' "$username" "$temp_pass" | chpasswd
        chage -m "$MIN_DAYS" -M "$MAX_DAYS" -W "$WARN_DAYS" -d 0 "$username"
        printf '%s,%s,%s\n' "$username" "$grp" "$temp_pass" >> "$CRED_FILE"
        echo "[OK]   Updated password and ageing policy for $username"
        ((configured++)) || true
    done
done

echo "=== Summary ==="
echo "Configured: $configured | Missing: $missing"
if [[ "$DRY_RUN" == false ]]; then
    echo "Credentials stored securely at: $CRED_FILE (mode 600)"
fi
