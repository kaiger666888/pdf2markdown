# 检测 output/images/ 目录中的PNG文件
# 基于 find_error_diagrams.ps1 修改，专门用于检测output/images中的图片

$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
$rootPath = Split-Path -Parent (Split-Path -Parent $scriptPath)
$imagesPath = Join-Path -Path $rootPath -ChildPath "output\images"
$diagramDetector = Join-Path -Path (Split-Path -Parent $scriptPath) -ChildPath "diagram_detector.py"

# 启用详细调试模式
$debugMode = $true
$logFile = Join-Path -Path $rootPath -ChildPath "images_detection_log.txt"
"开始检测 output/images 目录时间: $(Get-Date)" | Out-File -FilePath $logFile -Encoding UTF8

Write-Host "开始检测 output/images 目录中的PNG文件..." -ForegroundColor Cyan

# 检查images目录是否存在
if (-not (Test-Path $imagesPath)) {
    $errorMsg = "images目录不存在: $imagesPath"
    Write-Host $errorMsg -ForegroundColor Red
    $errorMsg | Out-File -FilePath $logFile -Append
    exit 1
}

# 检查Python脚本是否存在
if (-not (Test-Path $diagramDetector)) {
    $errorMsg = "diagram_detector.py 脚本不存在: $diagramDetector"
    Write-Host $errorMsg -ForegroundColor Red
    $errorMsg | Out-File -FilePath $logFile -Append
    exit 1
}

Write-Host "images目录路径: $imagesPath" -ForegroundColor Green
Write-Host "检测脚本路径: $diagramDetector" -ForegroundColor Green

# 获取images目录中的所有PNG文件
$pngFiles = Get-ChildItem -Path $imagesPath -Filter "*.png"

if ($pngFiles.Count -eq 0) {
    $noFilesMsg = "images目录中没有找到PNG文件"
    Write-Host $noFilesMsg -ForegroundColor Yellow
    $noFilesMsg | Out-File -FilePath $logFile -Append
    exit 0
}

$totalFiles = $pngFiles.Count
$currentFile = 0
$detectedFiles = @()
$nonDetectedFiles = @()

Write-Host "找到 $totalFiles 个PNG文件需要检测" -ForegroundColor Cyan
"找到 $totalFiles 个PNG文件需要检测" | Out-File -FilePath $logFile -Append

Write-Host "`n=== 开始检测 ===" -ForegroundColor Yellow

foreach ($pngFile in $pngFiles) {
    $currentFile++
    $progressMsg = "[$currentFile/$totalFiles] 检测文件: $($pngFile.Name)"
    Write-Host $progressMsg -ForegroundColor White
    $progressMsg | Out-File -FilePath $logFile -Append
    
    try {
        $result = (& python $diagramDetector $pngFile.FullName)
        $resultMsg = "  检测结果: $result"
        
        if ($result -eq "true") {
            Write-Host $resultMsg -ForegroundColor Green
            $detectedFiles += $pngFile.Name
            $detectedMsg = "  ✅ 检测到符合条件的图像: $($pngFile.Name)"
            Write-Host $detectedMsg -ForegroundColor Green
            $detectedMsg | Out-File -FilePath $logFile -Append
        } else {
            Write-Host $resultMsg -ForegroundColor Red
            $nonDetectedFiles += $pngFile.Name
            $notDetectedMsg = "  ❌ 图像不符合条件: $($pngFile.Name)"
            Write-Host $notDetectedMsg -ForegroundColor Red
            $notDetectedMsg | Out-File -FilePath $logFile -Append
        }
        
        $resultMsg | Out-File -FilePath $logFile -Append
        
    } catch {
        $errorMsg = "  检测发生错误: $_"
        Write-Host $errorMsg -ForegroundColor Red
        $errorMsg | Out-File -FilePath $logFile -Append
        $nonDetectedFiles += $pngFile.Name
    }
    
    Write-Host ""
}

# 输出检测结果摘要
Write-Host "=== 检测结果摘要 ===" -ForegroundColor Cyan
$summaryMsg = @"
总文件数: $totalFiles
符合条件: $($detectedFiles.Count)
不符合条件: $($nonDetectedFiles.Count)
"@

Write-Host $summaryMsg -ForegroundColor White
$summaryMsg | Out-File -FilePath $logFile -Append

if ($detectedFiles.Count -gt 0) {
    Write-Host "`n✅ 符合条件的文件:" -ForegroundColor Green
    $detectedList = "符合条件的文件:"
    foreach ($file in $detectedFiles) {
        Write-Host "  - $file" -ForegroundColor Green
        $detectedList += "`n  - $file"
    }
    $detectedList | Out-File -FilePath $logFile -Append
}

if ($nonDetectedFiles.Count -gt 0) {
    Write-Host "`n❌ 不符合条件的文件:" -ForegroundColor Red
    $nonDetectedList = "不符合条件的文件:"
    foreach ($file in $nonDetectedFiles) {
        Write-Host "  - $file" -ForegroundColor Red
        $nonDetectedList += "`n  - $file"
    }
    $nonDetectedList | Out-File -FilePath $logFile -Append
}

$completeMsg = "`n检测完成！详细日志已保存到: $logFile"
Write-Host $completeMsg -ForegroundColor Cyan
"完成时间: $(Get-Date)" | Out-File -FilePath $logFile -Append

# 如果有符合条件的文件，返回退出代码1，否则返回0
if ($detectedFiles.Count -gt 0) {
    exit 1
} else {
    exit 0
}
