# Start Backend Server
Write-Host "Starting Backend Server..." -ForegroundColor Cyan
cd $PSScriptRoot
.\.venv\Scripts\python.exe backend/app/main.py

