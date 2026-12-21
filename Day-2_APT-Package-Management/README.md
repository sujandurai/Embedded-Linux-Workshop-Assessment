# Day 2 – APT Package Management

## Goal
Practice inspecting, installing, auditing, and removing Debian packages on Ubuntu Linux using `apt` and `dpkg`.

## Environment
- **OS:** Ubuntu 24.04.2 LTS (`amd64`)
- **Package Managers:** `apt`, `dpkg`, `dpkg-query`
- **Target Package:** `tree`

## Tasks Covered
1. **Check current installation state** – Query `dpkg -s tree` to determine whether `tree` is already present.
2. **Install / confirm package** – Run `sudo apt update && sudo apt install tree` to install or verify the latest candidate version.
3. **Inspect package metadata** – Use `apt show tree` to examine version, architecture, maintainer, size, dependencies, and description.
4. **Check repository policy** – Run `apt policy tree` to compare installed vs. candidate versions and repository priority.
5. **List installed files** – Use `dpkg -L tree` to inspect binaries, documentation, and manual pages installed by the package.
6. **Verify file ownership** – Use `dpkg -S "$(command -v tree)"` to confirm which package owns `/usr/bin/tree`, and test `tree --version`.
7. **Remove and confirm removal** – Run `sudo apt remove tree`, refresh the shell hash table with `hash -r`, and confirm removal with `dpkg -s tree`.

## Files
- [`commands.txt`](./commands.txt) – Complete list of commands for Tasks 1–7.

## Screenshots (`output/screenshots/`)
- [`01_package_status_and_update.png`](./output/screenshots/01_package_status_and_update.png) – `dpkg -s tree` and `sudo apt update`
- [`02_apt_show_policy_dpkg_files.png`](./output/screenshots/02_apt_show_policy_dpkg_files.png) – `apt show tree`, `apt policy tree`, `dpkg -L tree`, `dpkg -S /usr/bin/tree`, and `tree --version`
- [`03_package_removal_verification.png`](./output/screenshots/03_package_removal_verification.png) – `sudo apt remove -y tree`, `hash -r`, and `dpkg -s tree` removal confirmation
