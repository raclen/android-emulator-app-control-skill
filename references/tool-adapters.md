# Tool Adapters

该 Skill 使用通用 `SKILL.md` 格式，三个工具都可以加载同一份内容。差异只在安装目录和调用方式。

## Codex

将仓库目录复制到 `%USERPROFILE%\.codex\skills\android-emulator-app-control`。可用 `$android-emulator-app-control` 显式调用，也可由 Skill description 自动匹配。

## Claude Code

将仓库目录复制到 `%USERPROFILE%\.claude\skills\android-emulator-app-control`，或复制到项目的 `.claude\skills\android-emulator-app-control` 以限定项目范围。Claude Code 读取目录中的 `SKILL.md`。

## Pi

将仓库目录复制到 `%USERPROFILE%\.pi\agent\skills\android-emulator-app-control`，或复制到项目约定的 skills 目录。Pi 读取目录中的 `SKILL.md`；项目级约束仍由 `AGENTS.md` 提供。

## 项目引用

项目文档应只引用通用流程和仓库地址，并保留项目自己的设备、包名、区域、依赖和验证命令。不要把机器坐标或真实运行日志提交到公共 Skill 仓库。
