# Day 3 – Service Management Using systemctl

## Goal
Inspect and manage both user-level and system-level systemd services, review specific background daemons, and identify active network listening sockets with `ss`.

## Tools Used
- `systemctl` / `systemctl --user`
- `ss`
- `tmux` (optional for multi-pane monitoring)

## Tasks Covered
1. **User-level service inventory** – List all user service unit files, enabled user services, and currently running user services; verify status of audio services such as `pipewire.service` and `pipewire-pulse.service`.
2. **System-level service inventory** – List installed system services, currently active/running units, and services enabled at boot.
3. **Listening network sockets** – Inspect listening TCP/UDP ports and associated processes using `ss -tulnp`.
4. **Targeted daemon review** – Check unit file state and runtime status for `cups.service`, `cron.service`, and `atd.service`.
5. **Final verification report** – Record failed units, running services, enabled units, and listening sockets in [`output/final_verification.txt`](./output/final_verification.txt) (captured directly from this host).

## Files
- [`commands.txt`](./commands.txt) – Commands for inspecting and managing systemd services and sockets.
- [`output/final_verification.txt`](./output/final_verification.txt) – Real read-only snapshot generated on `sujan-Victus-by-HP-Gaming-Laptop-15-fa1xxx`.

## Screenshots to Capture (`output/screenshots/`)
- `01_user_services.png` – `systemctl --user list-units --type=service --state=running`
- `02_system_services.png` – `systemctl list-units --type=service --state=running`
- `03_enabled_services.png` – `systemctl list-unit-files --type=service --state=enabled`
- `04_network_listeners.png` – `sudo ss -tulnp`
- `05_daemon_review.png` – Status of `cups.service`, `cron.service`, `atd.service`
- `06_final_verification.png` – `systemctl --failed` and summary check
