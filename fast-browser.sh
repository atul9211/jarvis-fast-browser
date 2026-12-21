#!/bin/bash
# Ultra-fast public-page browser: Lightpanda (CDP) + agent-browser CLI.
# Usage: fast-browser.sh open <url> | snapshot -i | click @e1 | fill @e2 "text" | read [url] | close
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
AB="${AGENT_BROWSER:-$DIR/node_modules/.bin/agent-browser}"
if ! curl -s --max-time 2 http://127.0.0.1:9222/json/version >/dev/null 2>&1; then
  nohup "$DIR/lightpanda" serve --host 127.0.0.1 --port 9222 >/tmp/lightpanda.log 2>&1 &
  for i in 1 2 3 4 5 6 7 8 9 10; do
    curl -s --max-time 2 http://127.0.0.1:9222/json/version >/dev/null 2>&1 && break
    sleep 0.5
  done
fi
exec "$AB" --session jarvis-fast --cdp 9222 "$@"
