# Android Emulator App Control Skill

通用 Agent Skill，用于通过 ADB、截图/Pillow 分析和可选的桌面坐标输入，检查并控制本地 Android 模拟器应用。

## 支持工具

- Codex：`%USERPROFILE%\.codex\skills\android-emulator-app-control`
- Claude Code：`%USERPROFILE%\.claude\skills\android-emulator-app-control`
- Pi：`%USERPROFILE%\.pi\agent\skills\android-emulator-app-control`

## 安装

在仓库根目录运行：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install-skill.ps1
```

也可以只安装到指定工具：

```powershell
.\scripts\install-skill.ps1 -Codex
.\scripts\install-skill.ps1 -Claude
.\scripts\install-skill.ps1 -Pi
```

安装脚本只复制 Skill 文件，不修改 ADB 配置、模拟器数据或应用状态。

## 设计边界

- 默认 dry-run，不默认执行桌面点击。
- 设备、包名、区域、坐标和证据目录均为项目配置，不写死在 Skill 中。
- 操作前检查设备和前台窗口；状态变化、超时或证据不一致时停止并重新确认。
- 公开仓库不包含令牌、账号、截图、设备序列号和机器坐标。
