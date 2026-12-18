@echo off
setlocal
title Smart DS Tutor v4.2.0 - Full-Stack
cd /d "%~dp0"
echo Installing requirements (first run only needs internet)...
python -m pip install -r requirements.txt
echo Starting Smart DS Tutor at http://127.0.0.1:8000
start "" http://127.0.0.1:8000
cd backend && python main.py
pause
endlocal
