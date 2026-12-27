@echo off
rem Creates .venv in the repo folder and installs the versions in requirements.txt.
rem Safe to run again after changing requirements.txt.
setlocal
cd /d "%~dp0..\.."
set "VPY=.venv\Scripts\python.exe"
if exist "%VPY%" goto install

set "PY=%LOCALAPPDATA%\Programs\Python\Python314\python.exe"
if exist "%PY%" goto create
for /f "delims=" %%P in ('py -3.14 -c "import sys; print(sys.executable)" 2^>nul') do set "PY=%%P"
if exist "%PY%" goto create
echo Python 3.14 was not found. Install it from python.org, then run this again.
goto failed

:create
echo Creating .venv with "%PY%"
"%PY%" -m venv .venv
if errorlevel 1 goto failed

:install
"%VPY%" -m pip install --disable-pip-version-check --only-binary=:all: -r "%~dp0requirements.txt"
if errorlevel 1 goto failed
"%VPY%" -m pip check
if errorlevel 1 goto failed
"%VPY%" tools\card_art\swap_card_art.py --help >nul
if errorlevel 1 goto failed
echo.
echo Ready. From the repo folder, try two cards first:
echo   .venv\Scripts\python tools\card_art\swap_card_art.py --only aron lairon
pause
exit /b 0

:failed
echo.
echo Setup did not finish. The message above says why.
pause
exit /b 1
