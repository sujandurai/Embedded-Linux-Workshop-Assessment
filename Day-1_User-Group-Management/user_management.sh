#!/usr/bin/env bash
# Provision department groups and 10 users per group idempotently.
# Usage:
#   ./user_management.sh --dry-run   # preview without modifying the system
#   sudo ./user_management.sh        # create groups and accounts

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

USERS_PER_DEPT=10
groups_created=0
groups_skipped=0
users_created=0
users_skipped=0

# Sort group names for deterministic output
mapfile -t SORTED_GROUPS < <(printf '%s\n' "${!DEPARTMENTS[@]}" | sort)

echo "=== Provisioning department groups and accounts (dry-run=$DRY_RUN) ==="

for grp in "${SORTED_GROUPS[@]}"; do
    if getent group "$grp" >/dev/null 2>&1; then
        echo "[SKIP] Group already exists: $grp"
        ((groups_skipped++)) || true
    elif [[ "$DRY_RUN" == true ]]; then
        echo "[DRY-RUN] groupadd $grp"
        ((groups_created++)) || true
    else
        groupadd "$grp"
        echo "[OK]   Created group: $grp"
        ((groups_created++)) || true
    fi

    prefix="${DEPARTMENTS[$grp]}"
    for i in $(seq -w 1 "$USERS_PER_DEPT"); do
        username="${prefix}${i}"
        if id "$username" >/dev/null 2>&1; then
            echo "  [SKIP] User already exists: $username"
            ((users_skipped++)) || true
        elif [[ "$DRY_RUN" == true ]]; then
            echo "  [DRY-RUN] useradd -m -s /bin/bash -g $grp $username"
            ((users_created++)) || true
        else
            useradd -m -s /bin/bash -g "$grp" "$username"
            echo "  [OK]   Created user: $username (group: $grp)"
            ((users_created++)) || true
        fi
    done
done

echo "=== Summary ==="
echo "Groups created: $groups_created | skipped: $groups_skipped"
echo "Users  created: $users_created | skipped: $users_skipped"
