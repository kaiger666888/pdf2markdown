$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
$rootPath = Split-Path -Parent $scriptPath
$genOutputsPath = Join-Path -Path $rootPath -ChildPath "GenOutputs"
$destinationPath = Join-Path -Path $genOutputsPath -ChildPath "Uploaded\AsToFix"
$diagramDetector = Join-Path -Path $scriptPath -ChildPath "diagram_detector.py"

# 要排除的特殊文件夹名称
$excludeFolders = @("Uploaded", "AsToFix", "ToUpload")

# 设置并行作业的最大数量
$maxJobs = 1 # 减少到1，便于调试问题

# 启用详细调试模式
$debugMode = $true
$logFile = Join-Path -Path $rootPath -ChildPath "diagram_detection_log.txt"
"开始处理时间: $(Get-Date)" | Out-File -FilePath $logFile -Encoding UTF8

Write-Host "开始处理，启用详细调试输出..."

# 确保目标目录存在
if (-not (Test-Path $destinationPath)) {
    New-Item -ItemType Directory -Path $destinationPath -Force | Out-Null
    Write-Host "已创建目标目录: $destinationPath"
}

# 获取GenOutputs下的所有子文件夹
$subDirs = Get-ChildItem -Path $genOutputsPath -Directory | Where-Object { 
    # 排除目标路径和其父目录，以及特殊文件夹
    $_.FullName -ne $destinationPath -and 
    $_.FullName -ne (Split-Path -Parent $destinationPath) -and
    $excludeFolders -notcontains $_.Name
}
$totalDirs = $subDirs.Count
$currentDir = 0

Write-Host "找到 $totalDirs 个子文件夹需要处理"
"找到 $totalDirs 个子文件夹需要处理" | Out-File -FilePath $logFile -Append

# 创建临时批处理文件，加速Python调用
$batchScript = @"
@echo off
python "$diagramDetector" %1
exit %ERRORLEVEL%
"@
$batchFile = Join-Path -Path $env:TEMP -ChildPath "check_diagram.bat"
$batchScript | Out-File -FilePath $batchFile -Encoding ASCII -Force

foreach ($dir in $subDirs) {
    $currentDir++
    $dirInfo = "正在处理文件夹 [$currentDir/$totalDirs]: $($dir.Name)"
    Write-Host $dirInfo
    $dirInfo | Out-File -FilePath $logFile -Append
    
    $imageWaterPath = Join-Path -Path $dir.FullName -ChildPath "image_water"
    $shouldMove = $false
    
    # 检查是否存在image_water文件夹
    if (Test-Path $imageWaterPath) {
        $pngFiles = Get-ChildItem -Path $imageWaterPath -Filter "*.png"
        
        if ($pngFiles.Count -eq 0) {
            # 如果没有找到PNG文件，也应该移动
            $emptyMsg = "  文件夹 $($dir.Name)\image_water 中没有找到PNG文件，将移动文件夹"
            Write-Host $emptyMsg
            $emptyMsg | Out-File -FilePath $logFile -Append
            $shouldMove = $true
        } else {
            # 检测PNG文件
            $pngCountMsg = "  检测 $($pngFiles.Count) 个PNG文件..."
            Write-Host $pngCountMsg
            $pngCountMsg | Out-File -FilePath $logFile -Append
            
            $foundDiagram = $false
            
            foreach ($pngFile in $pngFiles) {
                $pngMsg = "  正在检测文件: $($pngFile.Name)"
                Write-Host $pngMsg
                $pngMsg | Out-File -FilePath $logFile -Append
                
                # 直接调用Python脚本而不使用作业，以便更好地调试
                $pngFullPath = $pngFile.FullName
                $pngDetectionCmd = "python $diagramDetector `"$pngFullPath`""
                $pngDetectionMsg = "  执行命令: $pngDetectionCmd"
                $pngDetectionMsg | Out-File -FilePath $logFile -Append
                
                try {
                    $result = (& python $diagramDetector $pngFile.FullName)
                    $resultMsg = "  检测结果: $result for $($pngFile.Name)"
                    $resultMsg | Out-File -FilePath $logFile -Append
                    
                    if ($result -eq "true") {
                        $trueMsg = "  检测到符合条件的图像: $($pngFile.Name)"
                        Write-Host $trueMsg -ForegroundColor Yellow
                        $trueMsg | Out-File -FilePath $logFile -Append
                        $foundDiagram = $true
                        break
                    }
                } catch {
                    $errorMsg = "  检测发生错误: $_"
                    Write-Host $errorMsg -ForegroundColor Red
                    $errorMsg | Out-File -FilePath $logFile -Append
                }
            }
            
            # 设置是否应该移动文件夹
            if ($foundDiagram) {
                $shouldMove = $true
            }
            
            # 如果所有PNG文件检测结果都为false，检查finalMarkdownModified文件夹
            if (-not $foundDiagram) {
                $checkMDMsg = "  所有图像检测结果均为false，检查finalMarkdownModified文件夹"
                Write-Host $checkMDMsg
                $checkMDMsg | Out-File -FilePath $logFile -Append
                
                $markdownPath = Join-Path -Path $dir.FullName -ChildPath "finalMarkdownModified"
                
                # 检查finalMarkdownModified文件夹是否存在
                if (-not (Test-Path $markdownPath)) {
                    $noMDFolderMsg = "  未找到finalMarkdownModified文件夹，将移动文件夹"
                    Write-Host $noMDFolderMsg
                    $noMDFolderMsg | Out-File -FilePath $logFile -Append
                    $shouldMove = $true
                } else {
                    # 检查是否存在markdown文件
                    $mdFiles = Get-ChildItem -Path $markdownPath -Filter "*.md"
                    
                    if ($mdFiles.Count -eq 0) {
                        $noMDFileMsg = "  finalMarkdownModified文件夹中未找到markdown文件，将移动文件夹"
                        Write-Host $noMDFileMsg
                        $noMDFileMsg | Out-File -FilePath $logFile -Append
                        $shouldMove = $true
                    } else {
                        # 检查markdown文件大小是否大于3KB
                        $validMdFile = $false
                        foreach ($mdFile in $mdFiles) {
                            if ($mdFile.Length -gt 3KB) {
                                $validMdFile = $true
                                $validMDMsg = "  找到大于3KB的markdown文件: $($mdFile.Name)"
                                Write-Host $validMDMsg
                                $validMDMsg | Out-File -FilePath $logFile -Append
                                break
                            }
                        }
                        
                        if (-not $validMdFile) {
                            $smallMDMsg = "  所有markdown文件都小于等于3KB，将移动文件夹"
                            Write-Host $smallMDMsg
                            $smallMDMsg | Out-File -FilePath $logFile -Append
                            $shouldMove = $true
                        }
                    }
                }
            }
        }
    } else {
        $noImageWaterMsg = "  文件夹 $($dir.Name) 中没有找到image_water子文件夹"
        Write-Host $noImageWaterMsg
        $noImageWaterMsg | Out-File -FilePath $logFile -Append
        
        # 直接检查finalMarkdownModified文件夹
        $markdownPath = Join-Path -Path $dir.FullName -ChildPath "finalMarkdownModified"
        
        # 检查finalMarkdownModified文件夹是否存在
        if (-not (Test-Path $markdownPath)) {
            $noMDFolderMsg = "  未找到finalMarkdownModified文件夹，将移动文件夹"
            Write-Host $noMDFolderMsg
            $noMDFolderMsg | Out-File -FilePath $logFile -Append
            $shouldMove = $true
        } else {
            # 检查是否存在markdown文件
            $mdFiles = Get-ChildItem -Path $markdownPath -Filter "*.md"
            
            if ($mdFiles.Count -eq 0) {
                $noMDFileMsg = "  finalMarkdownModified文件夹中未找到markdown文件，将移动文件夹"
                Write-Host $noMDFileMsg
                $noMDFileMsg | Out-File -FilePath $logFile -Append
                $shouldMove = $true
            } else {
                # 检查markdown文件大小是否大于3KB
                $validMdFile = $false
                foreach ($mdFile in $mdFiles) {
                    if ($mdFile.Length -gt 3KB) {
                        $validMdFile = $true
                        $validMDMsg = "  找到大于3KB的markdown文件: $($mdFile.Name)"
                        Write-Host $validMDMsg
                        $validMDMsg | Out-File -FilePath $logFile -Append
                        break
                    }
                }
                
                if (-not $validMdFile) {
                    $smallMDMsg = "  所有markdown文件都小于等于3KB，将移动文件夹"
                    Write-Host $smallMDMsg
                    $smallMDMsg | Out-File -FilePath $logFile -Append
                    $shouldMove = $true
                }
            }
        }
    }
    
    # 如果需要移动文件夹
    if ($shouldMove) {
        $targetDir = Join-Path -Path $destinationPath -ChildPath $dir.Name
        
        # 确保目标位置没有同名文件夹
        if (Test-Path $targetDir) {
            $i = 1
            while (Test-Path "$targetDir-$i") {
                $i++
            }
            $targetDir = "$targetDir-$i"
        }
        
        try {
            $moveMsg = "  正在移动文件夹: $($dir.Name) 到 $($targetDir.Split('\')[-1])"
            Write-Host $moveMsg -ForegroundColor Yellow
            $moveMsg | Out-File -FilePath $logFile -Append
            Move-Item -Path $dir.FullName -Destination $targetDir -ErrorAction Stop
        } catch {
            $errorMsg = "  无法移动文件夹 $($dir.Name): $_"
            Write-Host $errorMsg -ForegroundColor Red
            $errorMsg | Out-File -FilePath $logFile -Append
        }
    } else {
        $noMoveMsg = "  文件夹 $($dir.Name) 不需要移动"
        Write-Host $noMoveMsg -ForegroundColor Green
        $noMoveMsg | Out-File -FilePath $logFile -Append
    }
    
    Write-Host ""
}

# 删除临时批处理文件
Remove-Item -Path $batchFile -Force -ErrorAction SilentlyContinue

$completeMsg = "处理完成！"
Write-Host $completeMsg -ForegroundColor Cyan
$completeMsg | Out-File -FilePath $logFile -Append
"完成时间: $(Get-Date)" | Out-File -FilePath $logFile -Append 