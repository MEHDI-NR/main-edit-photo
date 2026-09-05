#!/usr/bin/env bash
# Photo Edit Studio — local start script (no-cache server)
cd "$(dirname "$0")" || exit 1
PORT=8421
URL="http://localhost:$PORT"

echo "================================================"
echo "  Photo Edit Studio — starting..."
echo "================================================"

open_browser() {
  if command -v xdg-open >/dev/null 2>&1; then xdg-open "$URL" >/dev/null 2>&1 &
  elif command -v open >/dev/null 2>&1; then open "$URL" >/dev/null 2>&1 &
  fi
}

if command -v python3 >/dev/null 2>&1; then
  echo "Server: $URL  (Ctrl+C to stop)"
  sleep 1; open_browser
  exec python3 serve.py "$PORT"
elif command -v python >/dev/null 2>&1; then
  echo "Server: $URL  (Ctrl+C to stop)"
  sleep 1; open_browser
  exec python serve.py "$PORT"
elif command -v node >/dev/null 2>&1; then
  echo "Server: $URL  (Ctrl+C to stop)"
  sleep 1; open_browser
  exec npx --yes serve -l "$PORT" .
elif command -v php >/dev/null 2>&1; then
  echo "Server: $URL  (Ctrl+C to stop)"
  sleep 1; open_browser
  exec php -S 0.0.0.0:"$PORT"
fi

echo
echo "[!] Python or Node.js not found."
echo "    Install one of them (e.g. https://www.python.org/downloads/) and retry."
exit 1
