@echo off
cd /d "%~dp0"
echo === 1/3 npm cache clean ===
call npm cache clean --force
echo === 2/3 npm install ===
call npm install
if errorlevel 1 (
  echo.
  echo *** INSTALL FAILED - copy the error above and paste it to Claude ***
  pause
  exit /b 1
)
echo === 3/3 starting dev server ===
call npm run dev
pause
