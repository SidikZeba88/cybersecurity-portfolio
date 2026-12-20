@echo off
REM ==========================================
REM Project: Automating Daily Security Tasks
REM Type: Windows Batch Script
REM Author: [Your Name]
REM ==========================================

echo Starting Security Audit...
echo ==========================================

REM 1. Disk Space Check
echo Checking Disk Space...
wmic logicaldisk get size,freespace,caption > disk_space.txt
echo Disk space checked. Results saved to disk_space.txt.
echo.

REM 2. List Active Processes
echo Listing Active Processes...
tasklist > processes.txt
echo Processes listed. Results saved to processes.txt.
echo.

REM 3. Check Specific Service (Checking Windows Defender / WinDefend)
echo Checking Windows Defender Service status...
sc query WinDefend > service_status.txt
echo Service status checked. Results saved to service_status.txt.

echo ==========================================
echo Audit Complete. Please check the output files.
pause