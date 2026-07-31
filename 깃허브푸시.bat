@echo off
cd /d "%~dp0"
where git >nul 2>nul
if errorlevel 1 (
  echo *** Git is not installed. Download from https://git-scm.com/download/win ***
  pause
  exit /b 1
)
if not exist .git (
  git init
  git branch -M main
)
git config user.name "jayd0826"
git config user.email "diorstar87@gmail.com"
git add .
git commit -m "Initial commit: Hello JayD"
git remote remove origin >nul 2>nul
git remote add origin https://github.com/jayd0826/test-pipeline.git
git push -u origin main
echo.
echo === DONE. Check https://github.com/jayd0826/test-pipeline ===
pause
