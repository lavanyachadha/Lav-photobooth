#!/bin/bash
cd "$(dirname "$0")"
PORT=8080
echo "Starting preview at http://localhost:$PORT  (Ctrl+C to stop)"
(sleep 1; xdg-open "http://localhost:$PORT" >/dev/null 2>&1) &
python3 -m http.server $PORT
