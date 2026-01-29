#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

print_help() {
  cat <<'USAGE'
SFM 启动脚本

用法:
  ./run.sh start   启动 SFM 并点击“启动”按钮
  ./run.sh toggle  启动 SFM 并点击“启动/停止”按钮
  ./run.sh stop    启动 SFM 并点击“停止”按钮
  ./run.sh quit    退出 SFM
  ./run.sh help    显示帮助
USAGE
}

cmd="${1:-help}"

case "${cmd}" in
  start)
    "${script_dir}/sfm_start.sh"
    ;;
  toggle)
    "${script_dir}/sfm_toggle.sh"
    ;;
  stop)
    "${script_dir}/sfm_stop.sh"
    ;;
  quit)
    "${script_dir}/sfm_quit.sh"
    ;;
  help|-h|--help)
    print_help
    ;;
  *)
    echo "未知命令: ${cmd}" >&2
    print_help
    exit 1
    ;;
esac
