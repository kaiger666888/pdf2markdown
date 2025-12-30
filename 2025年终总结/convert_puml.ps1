# 设置PowerShell使用UTF-8编码
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$PSDefaultParameterValues['Out-File:Encoding'] = 'utf8'

# 配置参数 - 修改为用户指定的路径
$pumlDir = "./puml"  # puml文件所在目录
$imageDir = "./image"  # 图片输出目录
$plantumlJarPath = "./plantuml.jar"  # PlantUML jar文件路径
$imageScale = 1.0  # 图片缩放比例
$dpi = 300  # 图片分辨率
$useHighQuality = $true  # 是否使用高质量渲染
$imageFormat = "png"  # 图片格式
$maxWidth = 8000  # 最大宽度
$maxHeight = 8000  # 最大高度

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
skinparam maxmessagesize 250
skinparam maxWidth $maxWidth
skinparam maxHeight $maxHeight
"@

Set-Content -Path $plantumlConfigFile -Value $configContent
Write-Host "已创建/更新PlantUML配置文件: $plantumlConfigFile"

# 获取所有puml文件
$pumlFiles = Get-ChildItem -Path $pumlDir -Filter "*.puml"

if ($pumlFiles.Count -eq 0) {
    Write-Host "错误: 在 $pumlDir 中没有找到任何 .puml 文件" -ForegroundColor Red
    exit 1
}

Write-Host "找到 $($pumlFiles.Count) 个 puml 文件" -ForegroundColor Green

# 清理旧的图片文件
Write-Host "清理旧的图片文件..."
Get-ChildItem -Path $imageDir -Filter "*.$imageFormat" -ErrorAction SilentlyContinue | Remove-Item -Force

# 转换每个puml文件
foreach ($pumlFile in $pumlFiles) {
    $baseName = $pumlFile.BaseName
    Write-Host "`n正在处理: $($pumlFile.Name)"

    # 首先读取文件内容以获取实际的图表名称
    $fileContent = Get-Content -Path $pumlFile.FullName -Raw
    # 修改正则表达式，使用更精确的模式匹配@startuml后的名称
    $diagramNameMatch = [regex]::Match($fileContent, '@startuml\s+([A-Za-z0-9_]+)')

    if ($diagramNameMatch.Success) {
        $diagramName = $diagramNameMatch.Groups[1].Value
        Write-Host "检测到图表名称: $diagramName"
    } else {
        $diagramName = $baseName
        Write-Host "未检测到图表名称，使用文件名: $diagramName"
    }

    # 使用PlantUML生成图片，添加verbose模式获取更多错误信息
    $qualityParams = ""
    if ($useHighQuality) {
        $qualityParams = "-config `"$plantumlConfigFile`""
    }
    $cmd = "java -jar `"$plantumlJarPath`" -verbose -charset UTF-8 -t$imageFormat -DPLANTUML_LIMIT_SIZE=16384 $qualityParams `"$($pumlFile.FullName)`" -o `"$((Get-Item $imageDir).FullName)`""
    Write-Host "执行命令: $cmd"
    Invoke-Expression $cmd

    # 检查生成的图片 - 使用检测到的图表名称
    $outputPath = Join-Path -Path $imageDir -ChildPath "$diagramName.$imageFormat"
    if (Test-Path -Path $outputPath) {
        Write-Host "成功生成: $outputPath" -ForegroundColor Green
    } else {
        Write-Host "生成失败: $outputPath" -ForegroundColor Red
        # 由于图表命名格式不一致，尝试使用文件名检查
        $fileNameOutput = Join-Path -Path $imageDir -ChildPath "$baseName.$imageFormat"
        if (Test-Path -Path $fileNameOutput) {
            Write-Host "但文件已生成，使用文件名: $fileNameOutput" -ForegroundColor Yellow
        }
    }
}

Write-Host "`n转换完成! 共处理 $($pumlFiles.Count) 个文件" -ForegroundColor Cyan
Write-Host "图片生成参数: DPI=$dpi, 缩放比例=$imageScale, 最大宽度=$maxWidth, 最大高度=$maxHeight, 高质量渲染=$(if ($useHighQuality) { '启用' } else { '禁用' })" -ForegroundColor Yellow
