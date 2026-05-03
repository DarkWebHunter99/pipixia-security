@echo off
rem OpenClaw Gateway (v2026.4.23)

:: Auto-elevate to administrator
net session >nul 2>&1 || (
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)
set "TMPDIR=C:\Users\86183\AppData\Local\Temp"
set "OPENCLAW_STATE_DIR=D:\86183\Desktop\openclaw"
set "OPENCLAW_CONFIG_PATH=D:\86183\Desktop\openclaw\openclaw.json"
set "OPENCLAW_GATEWAY_PORT=18789"
set "OPENCLAW_SYSTEMD_UNIT=openclaw-gateway.service"
set "OPENCLAW_WINDOWS_TASK_NAME=OpenClaw Gateway"
set "OPENCLAW_SERVICE_MARKER=openclaw"
set "OPENCLAW_SERVICE_KIND=gateway"
set "OPENCLAW_SERVICE_VERSION=2026.4.23"
E:\nodejs\node.exe C:\Users\86183\AppData\Roaming\npm\node_modules\openclaw\dist\index.js gateway --port 18789
