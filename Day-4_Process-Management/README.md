# Day 4 – Linux Process Management

## Scenario
Investigate CPU and memory usage on Ubuntu Linux, distinguish between user-space processes and kernel threads, safely adjust scheduling priority using `nice`/`renice`, and record system observations.

## Tasks Covered
1. **User Process Identification** – List running user processes with `ps`, identify top CPU and memory consumers, and note PID, user, `%CPU`, `%MEM`, and command.
2. **Kernel Thread Identification** – Filter kernel threads (`[...]` names under PPID 2 / `kthreadd`) and inspect their CPU time and purpose.
3. **Process Priority & Optimization** – Launch a harmless demo background workload with `nice -n 10`, inspect its NI value, adjust priority with `renice`, compare resource usage with `free -h` / `top -b -n 1`, and terminate only the test process cleanly with `kill`.
4. **Final Observation** – Review the real read-only snapshot captured in [`output/process_snapshot.txt`](./output/process_snapshot.txt).

## Tools Used
`ps`, `top`, `free`, `pgrep`, `pidof`, `kill`, `nice`, `renice`

## Files
- [`process_management.sh`](./process_management.sh) – Read-only process & kernel thread inspection report script.
- [`commands.txt`](./commands.txt) – Commands covering inspection, priority tuning, and cleanup.
- [`output/process_snapshot.txt`](./output/process_snapshot.txt) – Real process snapshot from this machine.

## Screenshots to Capture (`output/screenshots/`)
- `01_top_cpu_mem.png` – Top CPU and memory user processes
- `02_kernel_threads.png` – Kernel threads list (`ps --ppid 2`)
- `03_nice_renice.png` – Adjusting priority of a test `sleep` process with `nice`/`renice`
- `04_memory_summary.png` – `free -h` before and after
