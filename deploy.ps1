# 红蓝决策对抗智能体 — 一键部署脚本
# 运行前提：已安装 Node.js 22+ 和 openclaw（npm install -g openclaw@latest）

$projectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$openclawConfig = "$env:USERPROFILE\.openclaw"
$agentsDir = "$openclawConfig\agents"

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "  红蓝决策对抗智能体 部署脚本" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan

# Step 1: 检查 openclaw 是否已安装
Write-Host "`n[1/4] 检查 OpenClaw 安装..." -ForegroundColor Yellow
$version = openclaw --version 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "  未检测到 openclaw，正在安装..." -ForegroundColor Red
    npm install -g openclaw@latest
} else {
    Write-Host "  OpenClaw 已安装：$version" -ForegroundColor Green
}

# Step 2: 创建 ~/.openclaw 目录
Write-Host "`n[2/4] 创建配置目录..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path $openclawConfig | Out-Null
New-Item -ItemType Directory -Force -Path "$agentsDir\moderator\memory" | Out-Null
New-Item -ItemType Directory -Force -Path "$agentsDir\red-agent\memory" | Out-Null
New-Item -ItemType Directory -Force -Path "$agentsDir\blue-agent\memory" | Out-Null
Write-Host "  目录结构创建完成" -ForegroundColor Green

# Step 3: 复制配置文件
Write-Host "`n[3/4] 复制配置文件..." -ForegroundColor Yellow

# 复制主配置
Copy-Item "$projectDir\openclaw\openclaw.json" "$openclawConfig\openclaw.json" -Force
Write-Host "  openclaw.json -> $openclawConfig\openclaw.json" -ForegroundColor Green

# 复制各Agent文件
foreach ($agent in @("moderator", "red-agent", "blue-agent")) {
    $src = "$projectDir\openclaw\agents\$agent"
    $dst = "$agentsDir\$agent"
    foreach ($file in @("SOUL.md", "AGENTS.md", "TOOLS.md", "IDENTITY.md")) {
        if (Test-Path "$src\$file") {
            Copy-Item "$src\$file" "$dst\$file" -Force
            Write-Host "  $agent/$file 已复制" -ForegroundColor Green
        }
    }
}

# Step 4: 提示填写凭证
Write-Host "`n[4/4] 请手动填写以下凭证（用记事本打开配置文件）:" -ForegroundColor Yellow
Write-Host "  配置文件路径：$openclawConfig\openclaw.json" -ForegroundColor Cyan
Write-Host ""
Write-Host "  需要填写的字段：" -ForegroundColor White
Write-Host "  - YOUR_MINIMAX_API_KEY     → MiniMax API 密钥" -ForegroundColor White
Write-Host "  - YOUR_MINIMAX_MODEL_ID    → MiniMax 2.5 模型 ID（如 MiniMax-Text-01）" -ForegroundColor White
Write-Host "  - YOUR_MODERATOR_APP_ID    → 裁判飞书应用 App ID（格式 cli_xxx）" -ForegroundColor White
Write-Host "  - YOUR_MODERATOR_APP_SECRET→ 裁判飞书应用 App Secret" -ForegroundColor White
Write-Host "  - YOUR_RED_APP_ID          → 红方飞书应用 App ID" -ForegroundColor White
Write-Host "  - YOUR_RED_APP_SECRET      → 红方飞书应用 App Secret" -ForegroundColor White
Write-Host "  - YOUR_BLUE_APP_ID         → 蓝方飞书应用 App ID" -ForegroundColor White
Write-Host "  - YOUR_BLUE_APP_SECRET     → 蓝方飞书应用 App Secret" -ForegroundColor White

notepad "$openclawConfig\openclaw.json"

Write-Host "`n======================================" -ForegroundColor Cyan
Write-Host "  填写凭证后，执行启动命令：" -ForegroundColor Cyan
Write-Host "  openclaw gateway --port 18789" -ForegroundColor Yellow
Write-Host "======================================" -ForegroundColor Cyan
