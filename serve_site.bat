@echo off
REM Serve the local `site` folder using Python's http.server (Windows .bat)
REM Usage:
REM   serve-site.bat            -> default port 8000
REM   serve-site.bat 9000      -> use port 9000

SETLOCAL ENABLEDELAYEDEXPANSION
SET PORT=8000
IF NOT "%1"=="" SET PORT=%1

REM Resolve site directory relative to script location
SET SCRIPT_DIR=%~dp0
SET SITE_DIR=%SCRIPT_DIR%site
IF NOT EXIST "%SITE_DIR%\index.html" (
  ECHO Site folder not found at %SITE_DIR%
  EXIT /B 1
)

PUSHD "%SITE_DIR%"
ECHO Serving %SITE_DIR% on http://localhost:%PORT%/  (Ctrl-C to stop)
python -m http.server %PORT% 2>NUL
IF ERRORLEVEL 1 (
  REM Try py -3 fallback
  py -3 -m http.server %PORT%
)
POPD
