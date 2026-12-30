@echo off
setlocal
cd /d "%~dp0"
if exist "SlayTheSpire2-Portable.zip" (
  echo SlayTheSpire2-Portable.zip already exists. Delete it first if you want to re-merge.
  exit /b 1
)
copy /b "SlayTheSpire2-Portable.zip.001"+"SlayTheSpire2-Portable.zip.002"+"SlayTheSpire2-Portable.zip.003"+"SlayTheSpire2-Portable.zip.004"+"SlayTheSpire2-Portable.zip.005"+"SlayTheSpire2-Portable.zip.006"+"SlayTheSpire2-Portable.zip.007"+"SlayTheSpire2-Portable.zip.008"+"SlayTheSpire2-Portable.zip.009"+"SlayTheSpire2-Portable.zip.010"+"SlayTheSpire2-Portable.zip.011"+"SlayTheSpire2-Portable.zip.012"+"SlayTheSpire2-Portable.zip.013"+"SlayTheSpire2-Portable.zip.014"+"SlayTheSpire2-Portable.zip.015"+"SlayTheSpire2-Portable.zip.016" "SlayTheSpire2-Portable.zip" >nul
if errorlevel 1 (
  echo Merge failed.
  exit /b 1
)
echo Merge complete. Checking SHA256:
certutil -hashfile "SlayTheSpire2-Portable.zip" SHA256
echo Expected: 22dd734f6de3b0ef3368068ef5d3b16c7619c6002ef1a61b79e196ca76a7c249
echo After extraction, double-click SlayTheSpire2.exe inside the SlayTheSpire2-Portable folder.
pause
