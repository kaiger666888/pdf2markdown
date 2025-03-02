# PlantUML2Image.ps1
# 将ComPuml目录中的puml文件转换为图片并保存到images目录中

# 设置PowerShell使用UTF-8编码
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$PSDefaultParameterValues['Out-File:Encoding'] = 'utf8'

# 配置参数
$pumlDir = "ComPuml"  # puml文件所在目录
$imageDir = "images"  # 图片输出目录
$plantumlJarPath = "plantuml.jar"  # PlantUML jar文件路径
$imageFormat = "png"  # 图片格式(png, svg, pdf等)
$maxWidth = "800"  # Markdown中图片最大宽度(像素)

# 创建输出目录(如果不存在)
if (-not (Test-Path -Path $imageDir)) {
    New-Item -ItemType Directory -Path $imageDir | Out-Null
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
    $outputPath = Join-Path -Path $imageDir -ChildPath "$baseName.$imageFormat"
    
    Write-Host "正在处理: $($pumlFile.Name) -> $baseName.$imageFormat"
    
    # 使用PlantUML生成图片 - 简化命令行参数
    java -jar $plantumlJarPath -charset UTF-8 "$($pumlFile.FullName)" -o "$((Get-Item $imageDir).FullName)"
    
    # 检查是否成功生成图片
    if (Test-Path -Path $outputPath) {
        Write-Host "成功生成: $outputPath" -ForegroundColor Green
    } else {
        Write-Host "生成失败: $outputPath" -ForegroundColor Red
        
        # 尝试使用备用方法
        Write-Host "  尝试使用备用方法..." -ForegroundColor Yellow
        java -jar $plantumlJarPath "$($pumlFile.FullName)" -o "$((Get-Item $imageDir).FullName)"
        
        # 检查生成的图片文件
        $generatedFiles = Get-ChildItem -Path $imageDir -Filter "*.png" | Where-Object { $_.CreationTime -gt (Get-Date).AddMinutes(-1) }
        
        # 如果有新生成的文件且文件名包含乱码，则重命名
        foreach ($genFile in $generatedFiles) {
            if ($genFile.Name -match "AUTOSAR.*\.png") {
                $newName = "$baseName.$imageFormat"
                $newPath = Join-Path -Path $imageDir -ChildPath $newName
                
                Write-Host "  重命名: $($genFile.Name) -> $newName" -ForegroundColor Yellow
                
                if (Test-Path $newPath) {
                    Remove-Item $newPath -Force
                }
                
                Rename-Item -Path $genFile.FullName -NewName $newName -Force
            }
        }
        
        # 再次检查是否成功生成图片
        if (Test-Path -Path $outputPath) {
            Write-Host "成功生成: $outputPath" -ForegroundColor Green
        }
    }
}

# 更新markdown文件中的图片引用
$markdownFile = "AUTOSAR_COM_详解.md"
if (Test-Path -Path $markdownFile) {
    Write-Host "`n正在更新Markdown文件中的图片引用..." -ForegroundColor Cyan
    $content = Get-Content -Path $markdownFile -Encoding UTF8 -Raw
    
    # 替换图片引用为HTML标签，控制宽度
    $content = $content -replace '!\[AUTOSAR COM模块架构\]\(\.\/images\/.*?\)', "<img src='./images/COM_Architecture.png' alt='AUTOSAR COM模块架构' width='$maxWidth' />"
    $content = $content -replace '!\[AUTOSAR COM模块配置模型\]\(\.\/images\/.*?\)', "<img src='./images/COM_Configuration_Model.png' alt='AUTOSAR COM模块配置模型' width='$maxWidth' />"
    $content = $content -replace '!\[AUTOSAR COM模块接口定义\]\(\.\/images\/.*?\)', "<img src='./images/COM_Interface_Definition.png' alt='AUTOSAR COM模块接口定义' width='$maxWidth' />"
    $content = $content -replace '!\[AUTOSAR COM模块状态机\]\(\.\/images\/.*?\)', "<img src='./images/COM_State_Machine.png' alt='AUTOSAR COM模块状态机' width='$maxWidth' />"
    $content = $content -replace '!\[AUTOSAR COM模块交互模型\]\(\.\/images\/.*?\)', "<img src='./images/COM_Interaction_Model.png' alt='AUTOSAR COM模块交互模型' width='$maxWidth' />"
    $content = $content -replace '!\[AUTOSAR COM模块信号处理流程\]\(\.\/images\/.*?\)', "<img src='./images/COM_Signal_Processing.png' alt='AUTOSAR COM模块信号处理流程' width='$maxWidth' />"
    $content = $content -replace '!\[AUTOSAR COM模块错误处理机制\]\(\.\/images\/.*?\)', "<img src='./images/COM_Error_Handling.png' alt='AUTOSAR COM模块错误处理机制' width='$maxWidth' />"
    $content = $content -replace '!\[AUTOSAR COM模块错误检测流程\]\(\.\/images\/.*?\)', "<img src='./images/COM_Error_Handling_Activities.png' alt='AUTOSAR COM模块错误检测流程' width='$maxWidth' />"
    $content = $content -replace '!\[AUTOSAR COM模块超时监控流程\]\(\.\/images\/.*?\)', "<img src='./images/COM_Timeout_Monitoring.png' alt='AUTOSAR COM模块超时监控流程' width='$maxWidth' />"
    $content = $content -replace '!\[AUTOSAR COM模块错误通知流程\]\(\.\/images\/.*?\)', "<img src='./images/COM_Error_Notification.png' alt='AUTOSAR COM模块错误通知流程' width='$maxWidth' />"
    $content = $content -replace '!\[AUTOSAR COM模块典型操作序列\]\(\.\/images\/.*?\)', "<img src='./images/COM_Sequence_Diagram.png' alt='AUTOSAR COM模块典型操作序列' width='$maxWidth' />"
    
    # 保存更新后的内容
    $content | Set-Content -Path $markdownFile -Encoding UTF8
    Write-Host "Markdown文件更新完成!" -ForegroundColor Green
}

Write-Host "`n转换完成! 共处理 $($pumlFiles.Count) 个文件" -ForegroundColor Cyan
Write-Host "图片保存在: $((Get-Item $imageDir).FullName)" -ForegroundColor Cyan
Write-Host "图片在Markdown中限制最大宽度为 ${maxWidth}px" -ForegroundColor Cyan

# 显示生成的图片文件
Write-Host "`n生成的图片文件:"
Get-ChildItem -Path $imageDir -Filter "*.$imageFormat" | ForEach-Object {
    Write-Host " - $($_.Name)"
}

# 提示用户解决中文乱码问题的其他方法
Write-Host "`n注意: 如果图片中仍有中文乱码问题，请尝试以下方法:" -ForegroundColor Yellow
Write-Host "1. 确保系统安装了相应的中文字体(如微软雅黑、宋体等)" -ForegroundColor Yellow
Write-Host "2. 尝试使用其他支持中文的字体" -ForegroundColor Yellow
Write-Host "3. 考虑使用在线PlantUML编辑器手动生成图片: https://www.plantuml.com/plantuml/uml/" -ForegroundColor Yellow 