@echo off
cd /d "%~dp0"
set PORT=8080
echo Starting preview at http://localhost:%PORT%  (close this window to stop)
where py >nul 2>nul
if %errorlevel%==0 (
  start "" http://localhost:%PORT%
  py -m http.server %PORT%
  goto :end
)
where python >nul 2>nul
if %errorlevel%==0 (
  start "" http://localhost:%PORT%
  python -m http.server %PORT%
  goto :end
)
where npx >nul 2>nul
if %errorlevel%==0 (
  start "" http://localhost:%PORT%
  npx --yes serve -l %PORT% .
  goto :end
)
echo.
echo Python was not found. Install it free from https://www.python.org/downloads/
echo (tick "Add python.exe to PATH"), then double-click this file again.
echo Or just open index.html directly in Chrome.
pause
:end
