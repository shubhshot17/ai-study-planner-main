@echo off
setlocal

set ROOT=%~dp0
set APP_ROOT=%ROOT%ai-study-planner-main
set BACKEND_DIR=%APP_ROOT%\backend
set FRONTEND_DIR=%APP_ROOT%\frontend
set VENV_DIR=%ROOT%.venv

if not exist "%VENV_DIR%\Scripts\python.exe" (
    echo Creating Python virtual environment...
    python -m venv "%VENV_DIR%"
)

if not exist "%BACKEND_DIR%\requirements.txt" (
    echo Backend folder not found: "%BACKEND_DIR%"
    exit /b 1
)

if not exist "%FRONTEND_DIR%\package.json" (
    echo Frontend folder not found: "%FRONTEND_DIR%"
    exit /b 1
)

echo Starting backend...
start "AI Study Planner Backend" cmd /k "cd /d \\\"%BACKEND_DIR%\\\" && \\\"%VENV_DIR%\\Scripts\\python.exe\\\" -m pip install -r requirements.txt && \\\"%VENV_DIR%\\Scripts\\python.exe\\\" app_clean.py"

echo Starting frontend...
start "AI Study Planner Frontend" cmd /k "cd /d \\\"%FRONTEND_DIR%\\\" && npm install && npm run dev -- --host 0.0.0.0"

echo.
echo Project started.
echo Backend: http://localhost:5000
echo Frontend: http://localhost:5173
echo Close the terminal windows when you want to stop it.
exit /b 0
