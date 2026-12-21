# Embedded Linux Workshop Assessment

## Overview
Practical work and automation scripts covering the Five-Day Embedded Linux Workshop Assessment on Ubuntu Linux (`24.04.2 LTS`).

Each day folder includes documentation, step-by-step commands, runnable scripts where applicable, and an `output/screenshots/` directory for your own terminal captures.

A formatted Word report summarizing all five days (with screenshot placeholders ready to fill in) is available here: [`Embedded_Linux_Workshop_Assessment_sujandurai.docx`](./Embedded_Linux_Workshop_Assessment_sujandurai.docx).

## Topics Covered

### [Day 1 – User and Group Management](./Day-1_User-Group-Management/README.md)
- Backing up `/etc/{passwd,group,shadow,gshadow}` securely.
- Idempotent creation of 10 department groups and 100 user accounts (`user_management.sh`).
- Random initial password generation and `chage` ageing policies (`password_management.sh`).
- Both scripts support `--dry-run` to preview changes safely before running with `sudo`.

### [Day 2 – APT Package Management](./Day-2_APT-Package-Management/README.md)
- Checking package status, installing/removing `tree` with `apt` and `dpkg`.
- Inspecting metadata (`apt show`), repository policies (`apt policy`), file lists (`dpkg -L`), and file ownership (`dpkg -S`).

### [Day 3 – Service Management Using systemctl](./Day-3_Service-Management/README.md)
- Listing and inspecting user-level and system-level services.
- Reviewing `cups.service`, `cron.service`, and `atd.service`.
- Checking listening TCP/UDP sockets with `ss`.
- Real read-only snapshot saved in [`Day-3_Service-Management/output/final_verification.txt`](./Day-3_Service-Management/output/final_verification.txt).

### [Day 4 – Process Management](./Day-4_Process-Management/README.md)
- Identifying top CPU/memory user processes and kernel threads (`ppid=2`).
- Safely demonstrating `nice`, `renice`, and `kill` on a test process.
- Real read-only snapshot saved in [`Day-4_Process-Management/output/process_snapshot.txt`](./Day-4_Process-Management/output/process_snapshot.txt).

### [Day 5 – File Permissions and Security](./Day-5_File-Permissions-Security/README.md)
- Read-only audit of account database permissions, `umask`, `$HOME` modes, `/etc/login.defs`, SUID binaries, and world-writable directories.
- Real read-only audit report saved in [`Day-5_File-Permissions-Security/output/security_audit_report.txt`](./Day-5_File-Permissions-Security/output/security_audit_report.txt).

## Repository Structure

```text
Embedded-Linux-Workshop-Assessment-sujandurai/
├── Day-1_User-Group-Management/
│   ├── README.md
│   ├── commands.txt
│   ├── user_management.sh
│   ├── password_management.sh
│   └── output/screenshots/
├── Day-2_APT-Package-Management/
│   ├── README.md
│   ├── commands.txt
│   └── output/screenshots/
├── Day-3_Service-Management/
│   ├── README.md
│   ├── commands.txt
│   └── output/
│       ├── final_verification.txt
│       └── screenshots/
├── Day-4_Process-Management/
│   ├── README.md
│   ├── commands.txt
│   ├── process_management.sh
│   └── output/
│       ├── process_snapshot.txt
│       └── screenshots/
├── Day-5_File-Permissions-Security/
│   ├── README.md
│   ├── security_audit.sh
│   └── output/
│       ├── security_audit_report.txt
│       └── screenshots/
├── Embedded_Linux_Workshop_Assessment_sujandurai.docx
└── README.md
```

## Environment
- **OS:** Ubuntu 24.04.2 LTS
- **Kernel:** `7.0.0-44-generic`
- **Shell:** Bash
- **Author:** sujandurai

## Next Steps Before Submitting
1. Run the Day 1 (`sudo`) and Day 2 (`sudo apt`) commands yourself if you want to test live system changes and capture your genuine terminal outputs.
2. Add your own screenshots into each day's `output/screenshots/` folder using the checklists in each day's `README.md`.
3. Optionally review and edit the READMEs with your own observations and college/department details, then run `git init` to publish to your own GitHub repository.
