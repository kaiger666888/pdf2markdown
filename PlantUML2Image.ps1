# 设置PowerShell使用UTF-8编码
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$PSDefaultParameterValues['Out-File:Encoding'] = 'utf8'

# 配置参数
$pumlDir = "./build/puml"  # puml文件所在目录
$imageDir = "./build/images"  # 图片输出目录
$plantumlJarPath = "./plantuml.jar"  # PlantUML jar文件路径
$imageScale = 8.0  # 图片缩放比例，默认为4倍
$dpi = 600  # 图片分辨率，默认为300dpi
$useHighQuality = $true  # 是否使用高质量渲染
$imageFormat = "png"  # 图片格式，可以是png或svg

# 创建输出目录(如果不存在)
if (-not (Test-Path -Path $imageDir)) {
    New-Item -ItemType Directory -Path $imageDir -Force | Out-Null
    Write-Host "创建输出目录: $imageDir"
}

# 检查PlantUML jar文件是否存在
if (-not (Test-Path -Path $plantumlJarPath)) {
    # 如果不存在,则下载PlantUML jar文件
    Write-Host "PlantUML jar文件不存在,正在下载..."
    $plantumlUrl = "https://github.com/plantuml/plantuml/releases/download/v1.2023.10/plantuml-1.2023.10.jar"
    Invoke-WebRequest -Uri $plantumlUrl -OutFile $plantumlJarPath
    Write-Host "下载完成: $plantumlJarPath"
}

# 创建或修改PlantUML配置文件
$plantumlConfigDir = Join-Path $env:APPDATA "plantuml"
if (-not (Test-Path -Path $plantumlConfigDir)) {
    New-Item -ItemType Directory -Path $plantumlConfigDir -Force | Out-Null
}

$plantumlConfigFile = Join-Path $plantumlConfigDir "config.txt"
$configContent = @"
skinparam dpi $dpi
skinparam scale $imageScale
"@

if ($useHighQuality) {
    $configContent += @"

skinparam handwritten false
skinparam shadowing false
skinparam monochrome false
skinparam defaultFontSize 14
skinparam defaultFontName Microsoft YaHei
skinparam arrowFontSize 14
skinparam classFontSize 16
skinparam titleFontSize 20
skinparam linetype ortho
"@
}

Set-Content -Path $plantumlConfigFile -Value $configContent
Write-Host "已创建/更新PlantUML配置文件: $plantumlConfigFile"

# 获取所有puml文件
$pumlFiles = Get-ChildItem -Path $pumlDir -Filter "*.puml"

# 清理旧的图片文件
Write-Host "清理旧的图片文件..."
Get-ChildItem -Path $imageDir -Filter "*.$imageFormat" | Remove-Item -Force

# 转换每个puml文件
foreach ($pumlFile in $pumlFiles) {
    $baseName = $pumlFile.BaseName
    Write-Host "正在处理: $($pumlFile.Name)"
    
    # 使用PlantUML生成图片
    $qualityParams = ""
    if ($useHighQuality) {
        $qualityParams = "-config `"$plantumlConfigFile`""
    }
    $cmd = "java -jar `"$plantumlJarPath`" -charset UTF-8 -t$imageFormat $qualityParams `"$($pumlFile.FullName)`" -o `"$((Get-Item $imageDir).FullName)`""
    Write-Host "执行命令: $cmd"
    Invoke-Expression $cmd
    
    # 检查生成的图片
    $outputPath = Join-Path -Path $imageDir -ChildPath "$baseName.$imageFormat"
    if (Test-Path -Path $outputPath) {
        Write-Host "成功生成: $outputPath" -ForegroundColor Green
    } else {
        Write-Host "生成失败: $outputPath" -ForegroundColor Red
    }
}

Write-Host "`n转换完成! 共处理 $($pumlFiles.Count) 个文件" -ForegroundColor Cyan
Write-Host "图片生成参数: DPI=$dpi, 缩放比例=$imageScale, 高质量渲染=$(if ($useHighQuality) { '启用' } else { '禁用' })" -ForegroundColor Yellow

# 如果使用SVG格式，提示用户更新Markdown中的图片引用
if ($imageFormat -eq "svg") {
    Write-Host "注意: 您使用的是SVG格式，请确保更新Markdown文档中的图片引用，将.png改为.svg" -ForegroundColor Yellow
}