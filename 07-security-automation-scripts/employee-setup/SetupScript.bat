@echo off
cd /d "%USERPROFILE%\Desktop"
mkdir EmployeeSetup
cd EmployeeSetup
mkdir Docs
mkdir Images
mkdir Scripts
echo Welcome to the company! > Docs\Welcome.txt
echo Please complete your HR training by Friday. >> Docs\Welcome.txt
move Docs\Welcome.txt Scripts\
dir Scripts > FileList.txt
echo Current System Time: %date% %time% > Docs\SystemInfo.txt
echo.
echo ****************************************
echo      EMPLOYEE SETUP COMPLETE
echo ****************************************
pause