#!/bin/bash
# Double-click this file to preview the site on your own computer.
cd "$(dirname "$0")"
PORT=8080
echo "Starting preview at http://localhost:$PORT  (close this window to stop)"
if command -v python3 >/dev/null 2>&1; then
  (sleep 1; open "http://localhost:$PORT") &
  python3 -m http.server $PORT
elif command -v npx >/dev/null 2>&1; then
  (sleep 2; open "http://localhost:$PORT") &
  npx --yes serve -l $PORT .
else
  echo ""
  echo "Python was not found. Easiest fix: open the Terminal and type  xcode-select --install"
  echo "or install Python from https://www.python.org/downloads/ and double-click this file again."
  echo "You can also just open index.html directly in Chrome."
  read -n 1 -s -r -p "Press any key to close."
fi
