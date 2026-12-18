#!/bin/bash
# Smart DS Tutor v4.2.0 launcher for Apple macOS
cd "$(dirname "$0")" || exit 1
echo "Installing requirements (first run only needs internet)..."
python3 -m pip install -r requirements.txt
echo "Starting Smart DS Tutor at http://127.0.0.1:8000"
(sleep 2; open http://127.0.0.1:8000 >/dev/null 2>&1 &)
cd backend && python3 main.py
