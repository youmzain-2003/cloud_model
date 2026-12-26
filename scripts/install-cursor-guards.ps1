# Cursor: skills.sh 禁止ルールの手元反映（ローカルのみ・ネット不要）
# 用法: powershell -ExecutionPolicy Bypass -File .\scripts\install-cursor-guards.ps1
$ErrorActionPreference = 'Stop'

$cursorDir = Join-Path $env:USERPROFILE '.cursor'
$rulesDir = Join-Path $cursorDir 'rules'
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path

New-Item -ItemType Directory -Force -Path $cursorDir, $rulesDir | Out-Null

$permissionsPath = Join-Path $repoRoot '.cursor\permissions.json'
$mdcPath = Join-Path $repoRoot '.cursor\rules\skills-sh-ban.mdc'

if (-not (Test-Path -LiteralPath $permissionsPath)) { throw "Missing: $permissionsPath" }
if (-not (Test-Path -LiteralPath $mdcPath)) { throw "Missing: $mdcPath" }

Copy-Item -LiteralPath $permissionsPath -Destination (Join-Path $cursorDir 'permissions.json') -Force
Copy-Item -LiteralPath $mdcPath -Destination (Join-Path $rulesDir 'skills-sh-ban.mdc') -Force

$projCursor = Join-Path $repoRoot '.cursor'
Write-Host "User:     $cursorDir\permissions.json"
Write-Host "User rule: $rulesDir\skills-sh-ban.mdc"
Write-Host "Project:  $projCursor (already in repo if you run from clone)"
Write-Host ''
Write-Host 'User Rules: Cursor → Settings → Rules → User Rules に AGENTS.md 冒頭の禁止節を貼る'
Write-Host 'UI: Agents 設定で自動ターミナル実行 / Yolo をオフ → Cursor 再起動'