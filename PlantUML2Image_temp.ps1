# 设置PowerShell使用UTF-8编码
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$PSDefaultParameterValues['Out-File:Encoding'] = 'utf8'

# 配置参数
$pumlDir = "./build/puml"  # puml文件所在目录
$imageDir = "./build/images"  # 图片输出目录
$plantumlJarPath = "./plantuml.jar"  # PlantUML jar文件路径
$dpi = 450  # 设置图片DPI值，提高清晰度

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

# 获取所有puml文件
$pumlFiles = Get-ChildItem -Path $pumlDir -Filter "*.puml"

# 清理旧的图片文件
Write-Host "清理旧的图片文件..."
Get-ChildItem -Path $imageDir -Filter "*.png" | Remove-Item -Force

# 转换每个puml文件
foreach ($pumlFile in $pumlFiles) {
    $baseName = $pumlFile.BaseName
    Write-Host "正在处理: $($pumlFile.Name)"
    
    # 使用PlantUML生成图片，添加-Dpixel.scale参数提高清晰度
    $cmd = "java -jar `"$plantumlJarPath`" -charset UTF-8 -Dpixel.scale=2 -Dplantuml.dpi=$dpi -tpng `"$($pumlFile.FullName)`" -o `"$((Get-Item $imageDir).FullName)`""
    Write-Host "执行命令: $cmd"
    Invoke-Expression $cmd
    
    # 检查生成的图片
    $outputPath = Join-Path -Path $imageDir -ChildPath "$baseName.png"
    if (Test-Path -Path $outputPath) {
        Write-Host "成功生成: $outputPath" -ForegroundColor Green
    } else {
        Write-Host "生成失败: $outputPath" -ForegroundColor Red
    }
}

Write-Host "`n转换完成! 共处理 $($pumlFiles.Count) 个文件，图片DPI: $dpi" -ForegroundColor Cyan 