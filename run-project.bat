@echo off
setlocal

REM Go to this bat file directory
cd /d "%~dp0"

echo [1/3] Checking Node.js...
where node >nul 2>&1
if errorlevel 1 (
  echo Node.js is not installed or not in PATH.
  echo Install Node.js from https://nodejs.org/
  pause
  exit /b 1
)

echo [2/3] Checking dependencies...
if not exist "node_modules" (
  echo Installing dependencies...
  call npm install
  if errorlevel 1 (
    echo Failed to install dependencies.
    pause
    exit /b 1
  )
)

echo [3/3] Starting Vue dev server...
call npm run dev

if errorlevel 1 (
  echo Project failed to start.
  pause
  exit /b 1
)

endlocal
