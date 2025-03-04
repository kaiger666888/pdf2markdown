# PlantUML2Image.ps1
# 将build/puml目录中的puml文件转换为图片并保存到images目录中

# 设置PowerShell使用UTF-8编码
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$PSDefaultParameterValues['Out-File:Encoding'] = 'utf8'

# 配置参数
$pumlDir = "build/puml"  # puml文件所在目录
$imageDir = "build/images"  # 图片输出目录
$plantumlJarPath = "plantuml.jar"  # PlantUML jar文件路径
$imageFormat = "png"  # 图片格式(png, svg, pdf等)
$maxWidth = "800"  # Markdown中图片最大宽度(像素)
$dpi = "300"  # 图片DPI，提高分辨率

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
    
    # 使用PlantUML生成图片 - 增加DPI参数提高图片质量
    java -jar $plantumlJarPath -charset UTF-8 -Sdpi=$dpi "$($pumlFile.FullName)" -o "$((Get-Item $imageDir).FullName)"
    
    # 检查是否成功生成图片
    if (Test-Path -Path $outputPath) {
        Write-Host "成功生成: $outputPath" -ForegroundColor Green
    } else {
        Write-Host "生成失败: $outputPath" -ForegroundColor Red
        
        # 尝试使用备用方法
        Write-Host "  尝试使用备用方法..." -ForegroundColor Yellow
        java -jar $plantumlJarPath -charset UTF-8 -Sdpi=$dpi "$($pumlFile.FullName)" -o "$((Get-Item $imageDir).FullName)"
        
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
    
    # 读取文件内容
    $content = Get-Content -Path $markdownFile -Encoding UTF8 -Raw
    
    # 定义图片样式
    $imgStyle = "style='max-width:$maxWidth"+"px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;'"
    
    # 创建图片替换映射
    $imageMap = @{
        "COM_Architecture" = "AUTOSAR COM模块架构"
        "COM_Configuration_Model" = "AUTOSAR COM模块配置模型"
        "COM_Interface_Definition" = "AUTOSAR COM模块接口定义"
        "COM_State_Machine" = "AUTOSAR COM模块状态机"
        "COM_Interaction_Model" = "AUTOSAR COM模块交互模型"
        "COM_Signal_Processing" = "AUTOSAR COM模块信号处理流程"
        "COM_Error_Handling" = "AUTOSAR COM模块错误处理机制"
        "COM_Error_Handling_Activities" = "AUTOSAR COM模块错误检测流程"
        "COM_Timeout_Monitoring" = "AUTOSAR COM模块超时监控流程"
        "COM_Error_Notification" = "AUTOSAR COM模块错误通知流程"
        "COM_Sequence_Diagram" = "AUTOSAR COM模块典型操作序列"
    }
    
    # 替换所有图片引用
    foreach ($key in $imageMap.Keys) {
        $alt = $imageMap[$key]
        
        # 替换Markdown格式的图片引用 - 使用单引号避免转义问题
        $content = $content -replace '!\[' + $alt + '\]\(\.\/images\/.*?\)', "<img src='./build/images/$key.png' alt='$alt' $imgStyle />"
        
        # 替换HTML格式的图片引用 - 使用单引号避免转义问题
        $content = $content -replace '<img src=''\.\/images\/' + $key + '\.png''.*?\/>', "<img src='./build/images/$key.png' alt='$alt' $imgStyle />"
        $content = $content -replace '<img src="\.\/images\/' + $key + '\.png".*?\/>', "<img src='./build/images/$key.png' alt='$alt' $imgStyle />"
        
        # 替换image_water目录中的图片引用
        $content = $content -replace '<img src=''\.\/image_water\/' + $key + '\.png''.*?\/>', "<img src='./build/image_water/$key.png' alt='$alt' $imgStyle />"
        $content = $content -replace '<img src=''\.\/image_water\/' + $key + '\.jpg''.*?\/>', "<img src='./build/image_water/$key.png' alt='$alt' $imgStyle />"
    }
    
    # 优化Markdown排版
    # 添加水平分割线在每个主要章节前
    $content = $content -replace '(## \d+\. [^\r\n]+)', "`n---`n`n`$1"
    
    # 增强标题样式
    $content = $content -replace '(# AUTOSAR COM模块详解)', "`$1`n`n<div style='text-align:center; font-style:italic; color:#666;'>AUTOSAR通信栈核心组件详细解析</div>"
    
    # 保存更新后的内容
    $content | Set-Content -Path $markdownFile -Encoding UTF8
    Write-Host "Markdown文件更新完成!" -ForegroundColor Green
}

Write-Host "`n转换完成! 共处理 $($pumlFiles.Count) 个文件" -ForegroundColor Cyan
Write-Host "图片保存在: $((Get-Item $imageDir).FullName)" -ForegroundColor Cyan
Write-Host "图片在Markdown中限制最大宽度为 ${maxWidth}px，DPI设置为 ${dpi}" -ForegroundColor Cyan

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