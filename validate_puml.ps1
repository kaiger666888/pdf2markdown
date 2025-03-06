# 验证PlantUML文件的PowerShell脚本

# 设置路径
$plantumlJar = Join-Path (Get-Location) "plantuml.jar"
$pumlDir = Join-Path (Get-Location) "build/puml"

# 检查plantuml.jar是否存在
if (-not (Test-Path $plantumlJar)) {
    Write-Host "错误: 找不到 $plantumlJar 文件" -ForegroundColor Red
    exit 1
}

# 检查puml目录是否存在
if (-not (Test-Path $pumlDir)) {
    Write-Host "错误: 找不到 $pumlDir 目录" -ForegroundColor Red
    exit 1
}

# 获取所有puml文件
$pumlFiles = Get-ChildItem -Path $pumlDir -Filter "*.puml"

if ($pumlFiles.Count -eq 0) {
    Write-Host "错误: 在 $pumlDir 目录中找不到任何 .puml 文件" -ForegroundColor Red
    exit 1
}

Write-Host "找到 $($pumlFiles.Count) 个 PlantUML 文件" -ForegroundColor Green

# 验证每个puml文件
foreach ($file in $pumlFiles) {
    Write-Host "验证文件: $($file.Name)" -ForegroundColor Yellow
    
    # 使用java命令验证puml文件
    $output = & java -jar $plantumlJar -syntax "$($file.FullName)" 2>&1
    
    # 检查验证结果
    if ($output -match "syntax error") {
        Write-Host "  语法错误: $output" -ForegroundColor Red
    } else {
        Write-Host "  语法正确" -ForegroundColor Green
    }
}

Write-Host "验证完成" -ForegroundColor Green

# 生成所有puml文件的图像
Write-Host "开始生成图像..." -ForegroundColor Yellow
& java -jar $plantumlJar "$pumlDir/*.puml"
Write-Host "图像生成完成" -ForegroundColor Green 