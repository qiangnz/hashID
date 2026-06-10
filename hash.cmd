@echo off
echo Reading SN from Device Hardware Hash...

:: Use PowerShell to get SN and Hash，Shut down when complete, Close PowerShell
powershell -NoProfile -ExecutionPolicy Bypass -Command "$sn = (Get-CimInstance Win32_Bios).SerialNumber; Install-Script -Name Get-WindowsAutopilotInfo -Force; Get-WindowsAutopilotInfo.ps1 -OutputFile ('%~dp0' + $sn + '_Hash.csv'); Exit"

echo --------------------------------------------------
echo Export Completed!
echo Device will turn off after 5 secs
echo --------------------------------------------------

:: Turn off in 5 secs
shutdown /s /t 5