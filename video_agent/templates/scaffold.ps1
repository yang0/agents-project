# Video Agent 项目脚手架
# 用法: .\templates\scaffold.ps1 -ProjectSlug "my-video"

param(
    [Parameter(Mandatory=$true)]
    [string]$ProjectSlug
)

$ProjectRoot = "E:\projectHome\agents\video_agent\projects\$ProjectSlug"

# 检查是否已存在
if (Test-Path -LiteralPath $ProjectRoot) {
    Write-Error "项目 $ProjectSlug 已存在: $ProjectRoot"
    exit 1
}

Write-Host "创建项目: $ProjectSlug" -ForegroundColor Cyan

# 创建目录结构
$dirs = @(
    "$ProjectRoot\assets\video",
    "$ProjectRoot\assets\audio",
    "$ProjectRoot\assets\images",
    "$ProjectRoot\working\dubbing",
    "$ProjectRoot\working\subtitles",
    "$ProjectRoot\working\clips",
    "$ProjectRoot\composition\compositions",
    "$ProjectRoot\output\draft",
    "$ProjectRoot\output\final"
)

foreach ($dir in $dirs) {
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
}

# 复制 brief 模板
$briefTemplate = "E:\projectHome\agents\video_agent\templates\brief.md"
if (Test-Path -LiteralPath $briefTemplate) {
    Copy-Item -LiteralPath $briefTemplate -Destination "$ProjectRoot\brief.md"
}

# 创建 .gitkeep 确保空目录被跟踪
foreach ($dir in $dirs) {
    New-Item -ItemType File -Force -Path "$dir\.gitkeep" | Out-Null
}

Write-Host "项目创建完成:" -ForegroundColor Green
Write-Host "  $ProjectRoot" -ForegroundColor White
Write-Host ""
Write-Host "下一步: 编辑 $ProjectRoot\brief.md 填写项目信息" -ForegroundColor Yellow
