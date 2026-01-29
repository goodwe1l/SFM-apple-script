#!/usr/bin/env bash
set -euo pipefail

open -a "SFM"

result="$(osascript <<'APPLESCRIPT'
tell application "SFM" to activate
tell application "System Events"
  tell process "SFM"
    -- wait for window
    repeat 100 times
      if (count of windows) > 0 then exit repeat
      delay 0.1
    end repeat

    set win to front window
    set tb to toolbar 1 of win

    -- wait for toolbar
    repeat 100 times
      try
        set btns to every button of tb
        exit repeat
      on error
        delay 0.1
      end try
    end repeat

    -- click Start or Stop
    repeat with b in (every button of tb)
      set t to ""
      set d to ""
      try
        set t to value of attribute "AXTitle" of b
      end try
      try
        set d to value of attribute "AXDescription" of b
      end try

      if t is "启动" or d is "启动" or t is "停止" or d is "停止" then
        perform action "AXPress" of b
        return d
      end if
    end repeat

    return "not found"
  end tell
end tell
APPLESCRIPT
)"

if [ "${result}" = "启动" ]; then
  echo "已点击“启动”按钮"
elif [ "${result}" = "停止" ]; then
  echo "已点击“停止”按钮"
elif [ "${result}" = "not found" ]; then
  echo "未找到“启动/停止”按钮"
else
  echo "操作结果: ${result}"
fi
