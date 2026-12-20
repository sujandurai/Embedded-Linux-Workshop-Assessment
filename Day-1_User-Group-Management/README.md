# Day 1 – User and Group Management

## Goal
Automate Linux group creation, bulk user provisioning, initial credential assignment, password ageing policies, and account verification using Bash scripting on Ubuntu Linux.

## Tools Used
- **OS / Shell:** Ubuntu 24.04.2 LTS, Bash
- **Account Management:** `groupadd`, `useradd`, `usermod`, `getent`, `id`
- **Password & Policy:** `openssl`, `chpasswd`, `passwd`, `chage`

## Tasks Covered
1. **Environment check** – Confirm current user identity and verify required tools (`useradd`, `groupadd`, `chage`, `openssl`) are installed.
2. **Backup account databases** – Save protected copies of `/etc/passwd`, `/etc/group`, `/etc/shadow`, and `/etc/gshadow` under `/root/account_backups/` (`chmod 700`).
3. **Create department groups** – Provision 10 department groups (`developers`, `testers`, `devops`, `support`, `hr`, `finance`, `sales`, `marketing`, `designers`, `analysts`) idempotently.
4. **Provision department users** – Run `user_management.sh` to create 10 users per department with home directories, `/bin/bash` login shell, and matching primary group.
5. **Assign passwords & ageing policies** – Run `password_management.sh` to generate random passwords via `openssl rand -base64 12`, store credentials outside the repo (`chmod 600`), force password change on first login (`chage -d 0`), and enforce min/max/warn ageing limits.
6. **Verify idempotency & configuration** – Re-run the scripts to confirm existing groups/users are safely skipped, then inspect entries with `getent`, `id`, and `chage -l`.

## Scripts
- [`user_management.sh`](./user_management.sh) – Idempotent group and user provisioning script (supports `--dry-run` to preview actions without modifying the system).
- [`password_management.sh`](./password_management.sh) – Generates random initial passwords, applies them via `chpasswd`, and enforces `chage` ageing policies (supports `--dry-run`).
- [`commands.txt`](./commands.txt) – Step-by-step terminal commands used for execution and verification.

## Screenshots to Capture (`output/screenshots/`)
Run the commands on your system and save your own terminal captures:
- `01_environment.png` – Output of `whoami`, `id`, `openssl version`, and `command -v` checks
- `02_backup.png` – Protected backup of `/etc/{passwd,group,shadow,gshadow}`
- `03_groups_created.png` – Verification of department groups with `getent group`
- `04_users_created.png` – Sample users, home directories, shells, and `id` checks
- `05_password_ageing.png` – Output of `sudo chage -l dev01`
- `06_idempotency.png` – Second run of `user_management.sh` showing users skipped cleanly
