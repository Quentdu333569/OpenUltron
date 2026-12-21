@echo off
cd /d "%~dp0"

set "ULTRON_DISABLE_DESKTOP_CONTROL=1"
set "ULTRON_DISABLE_BUGBOUNTY=1"
set "ULTRON_PROVIDER=custom"
set "ULTRON_API_BASE=http://127.0.0.1:11434/v1"
set "ULTRON_API_KEY=local"
set "ULTRON_BRAIN_MODEL=qwen3.5:2b"
set "ULTRON_CLOUD_MODEL=ultron-free"
set "ULTRON_VOICE=fr-FR-HenriNeural"

start "Ultron - serveur" cmd /k ""%~dp0.venv\Scripts\ultron.exe" serve --port 8000"
start "Ultron - interface" cmd /k "cd /d "%~dp0frontend" && npm.cmd run dev -- --host 127.0.0.1"

timeout /t 5 /nobreak >nul
start "" "C:\Program Files\BraveSoftware\Brave-Browser\Application\brave.exe" --app="http://localhost:5173/ultron?app=1"