# SFM 启动脚本

用于自动打开 SFM，并通过辅助功能点击工具栏上的“启动/停止”按钮。

## 环境要求

- macOS
- 已为你使用的终端（Terminal/iTerm）开启“辅助功能”权限：
  系统设置 → 隐私与安全性 → 辅助功能

## 使用方法

```sh
./run.sh start
./run.sh toggle
./run.sh stop
./run.sh quit
./run.sh help
```

- `start`: 只点击“启动”按钮
- `toggle`: 点击“启动/停止”按钮
- `stop`: 只点击“停止”按钮
- `quit`: 退出 SFM
- `help`: 显示帮助

## 说明

- 如果找不到按钮，会输出提示信息。
- 首次使用请确保 SFM 已允许辅助功能控制，否则脚本会失败。

## 文件说明

- `sfm_start.sh`：启动 SFM 并点击“启动”按钮
- `sfm_toggle.sh`：启动 SFM 并点击“启动/停止”按钮
- `sfm_stop.sh`：启动 SFM 并点击“停止”按钮
- `sfm_quit.sh`：退出 SFM
- `run.sh`：统一入口
