---
name: android-emulator-app-control
description: Control and inspect a local Android emulator app through ADB, screenshots, Pillow-based image analysis, and optional desktop coordinate input. Use for repeatable emulator connection checks, visual state capture, app interaction, and dry-run execution planning.
---

# Android Emulator App Control

Use this skill for local Android emulator workflows that combine ADB and visual inspection. Keep device, package, region, and coordinate values configurable; never assume values from a previous project.

## Workflow

1. Read the target project's `AGENTS.md`, `PROJECT_RULES.md`, and app-specific documentation. Identify the runtime, dependency file, configuration, evidence directory, and rollback procedure.
2. Validate prerequisites before app actions: Python 3.10+ when Python tooling is used, `adb`, and Pillow when screenshots are decoded or analyzed. Prefer the project's pinned interpreter and dependency lockfile.
3. Discover or validate the emulator/device with `adb devices`, then verify the selected device state and the foreground package/window. Do not interact with an unexpected device or window.
4. Capture a baseline screenshot and save it under the project's temporary/session evidence directory. Prefer normalized regions, accessibility selectors, resource IDs, or stable visual anchors over absolute pixels.
5. Perform only the requested action. After each meaningful action, query or capture state again and record timestamp, action, result, and evidence path. Separate observed evidence from algorithmic inference.
6. Default to dry-run/simulation. Enable desktop coordinate input only after explicit confirmation, completed calibration for the current window/layout, foreground-window verification, and a visible emergency-stop path.
7. On mismatch, timeout, changed signal, unexpected window, or stale state, stop the action sequence, preserve evidence, and retry from a fresh state check. Do not silently continue or repeat a mutating action without idempotency evidence.

## Tool choices

- Reuse the project's existing ADB client and screenshot fallback logic when available instead of duplicating it.
- Use Pillow for deterministic image loading, cropping, color/shape checks, and evidence annotations. Treat OCR or visual classification as untrusted until confirmed across stable frames or a second state query.
- Use UI selectors/accessibility APIs where available; use coordinates only as a calibrated last resort.
- Keep secrets, authentication tokens, and machine-specific coordinates out of the skill and public repository.

## Reporting

Report the device identifier, foreground app/window, action mode (dry-run or input), evidence files, retries, and verification result. State clearly which values came from screenshots, device queries, or inference.

For installation into Codex, Claude Code, or Pi, use `scripts/install-skill.ps1` or follow [references/tool-adapters.md](references/tool-adapters.md).
