#!/usr/bin/env bash
set -euo pipefail

result="$(osascript <<'APPLESCRIPT'
try
  tell application "SFM" to quit
  return "quit"
on error
  return "not running"
end try
APPLESCRIPT
)"

if [ "${result}" = "quit" ]; then
  echo "已退出 SFM"
else
  echo "SFM 未在运行"
fi
