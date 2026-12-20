@echo off
REM Serve the slides offline on http://localhost:8000/
cd /d "%~dp0"

where py >nul 2>nul
if %errorlevel%==0 (
  py -3 serve.py --open %*
  goto :done
)
where python >nul 2>nul
if %errorlevel%==0 (
  python serve.py --open %*
  goto :done
)

echo Python 3 was not found on this PC.
echo Install it from https://www.python.org/downloads/ and tick "Add python.exe to PATH",
echo or simply open index.html in your browser: the deck also runs straight from disk.
pause
exit /b 1

:done
REM Keep the window open if the server stopped with an error (e.g. port 8000 already in use).
if errorlevel 1 pause
