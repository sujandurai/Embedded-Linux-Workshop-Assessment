# Day 5 – File Permissions and Security Audit

## Goal
Audit critical Linux account files, check for risky permissions (world-writable files and SUID/SGID binaries), review home directory permissions, and inspect `sudo`/SSH basics safely using a read-only script.

## Tools Used
`ls`, `stat`, `find`, `chmod`, `chown`, `id`, `umask`

## Tasks Covered
1. **Critical system file permissions** – Inspect ownership and mode bits of `/etc/passwd`, `/etc/group`, `/etc/shadow`, `/etc/gshadow`, and `/etc/sudoers`.
2. **Home directory & umask audit** – Check current user's `umask` and `$HOME` directory permissions.
3. **SUID/SGID & world-writable checks** – Scan standard binary/temp paths cleanly (read-only) to flag unexpected elevated or world-writable files.
4. **User privilege check** – Confirm group memberships (`id`) and inspect `/etc/login.defs` password ageing defaults.

## Files
- [`security_audit.sh`](./security_audit.sh) – Read-only local security and file-permissions audit script.

## Screenshots to Capture (`output/screenshots/`)
- `01_system_file_perms.png` – Output of `security_audit.sh` showing `/etc/{passwd,group,shadow,gshadow}` modes
- `02_umask_home_perms.png` – `umask` and `ls -ld "$HOME"`
- `03_suid_sgid_check.png` – Sample SUID binaries under `/usr/bin`
- `04_world_writable.png` – World-writable file check inside a chosen workspace directory
