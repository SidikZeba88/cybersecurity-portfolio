# 07 – Automating Daily Security Tasks (Batch, PowerShell, Bash)

Scripts that automate routine security and system-health checks on Windows and Linux, so the results land in log files that are ready for auditing.

## Scripts (`scripts/`)

| Script | Platform | What it checks | Output |
|---|---|---|---|
| `daily_audit.bat` | Windows CMD | Disk space (`wmic`), running processes (`tasklist`), Windows Defender service status (`sc query WinDefend`) | `disk_space.txt`, `processes.txt`, `service_status.txt` |
| `security_scan.ps1` | PowerShell | Disk usage per drive, running services, system uptime | `disk_summary.txt`, `running_services.txt`, `system_uptime.txt` |
| `linux_check.sh` | Bash (WSL) | Last 5 logins (`last -n 5`), SSH daemon status | `login_attempts.log`, `ssh_process_check.log` |

## Run them
```bat
daily_audit.bat
```
```powershell
powershell -ExecutionPolicy Bypass -File .\security_scan.ps1
```
```bash
bash linux_check.sh
```
If `linux_check.sh` was saved with Windows (CRLF) line endings, convert it first, for example with `dos2unix linux_check.sh`.

## Employee setup script (`employee-setup/`)
`SetupScript.bat` creates a standard onboarding folder structure (`Docs`, `Images`, `Scripts`), writes a welcome file and records system info. It was my first batch-scripting exercise.

## Files
- `Automating_Daily_Security_Tasks_Report.pdf`: project report
- `sample-output/`: output from real runs
- `screenshots/`: the scripts running
