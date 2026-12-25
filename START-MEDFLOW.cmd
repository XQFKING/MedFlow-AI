@echo off
cd /d "%~dp0"
echo ==================================================
echo MedFlow AI Hospital Operations - Portfolio Edition
echo Node.js 24+ is required. No XAMPP or external database.
echo Open http://localhost:5178 after the server starts.
echo No preloaded accounts. First run prints an administrator setup code.
echo ==================================================
where node >nul 2>nul
if errorlevel 1 (
 echo Node.js not found. Install Node.js 24 LTS and reopen.
 pause
 exit /b 1
)
node server/local.mjs
pause
