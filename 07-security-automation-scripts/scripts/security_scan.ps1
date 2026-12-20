# ==========================================
# Project: Automating Daily Security Tasks
# Type: PowerShell Script
# Author: [Your Name]
# ==========================================

Write-Host "Starting PowerShell Security Scan..." -ForegroundColor Cyan

# 1. Verify Disk Space and Output to File
Write-Host "Checking Disk Space..."
Get-PSDrive -PSProvider FileSystem | Select-Object Name, @{Name="Used(GB)";Expression={[math]::round($_.Used/1GB,2)}}, @{Name="Free(GB)";Expression={[math]::round($_.Free/1GB,2)}} | Out-File -FilePath ".\disk_summary.txt"
Write-Host "Disk summary saved to disk_summary.txt"

# 2. Retrieve Running Services and Log to File
Write-Host "Logging Running Services..."
Get-Service | Where-Object {$_.Status -eq 'Running'} | Out-File -FilePath ".\running_services.txt"
Write-Host "Running services saved to running_services.txt"

# 3. Check System Uptime
Write-Host "Checking System Uptime..."
# We use CIM/WMI here for maximum compatibility
$uptime = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
$timespan = New-TimeSpan -Start $uptime -End (Get-Date)
"System Uptime: $($timespan.Days) days, $($timespan.Hours) hours, $($timespan.Minutes) minutes" | Out-File -FilePath ".\system_uptime.txt"
Write-Host "Uptime saved to system_uptime.txt"

Write-Host "Scan Complete." -ForegroundColor Green