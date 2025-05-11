$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
$rootPath = Split-Path -Parent $scriptPath
$genOutputsPath = Join-Path -Path $rootPath -ChildPath "GenOutputs"
$destinationPath = Join-Path -Path $genOutputsPath -ChildPath "Uploaded\AsToFix"
$diagramDetector = Join-Path -Path $scriptPath -ChildPath "diagram_detector.py"

# 设置并行作业的最大数量
$maxJobs = 8 # 可根据CPU核心数调整

Write-Host "开始处理，使用PowerShell Jobs进行并行处理..."

# 确保目标目录存在
if (-not (Test-Path $destinationPath)) {
    New-Item -ItemType Directory -Path $destinationPath -Force | Out-Null
    Write-Host "已创建目标目录: $destinationPath"
}

# 获取GenOutputs下的所有子文件夹
$subDirs = Get-ChildItem -Path $genOutputsPath -Directory | Where-Object { 
    # 排除目标路径和其父目录
    $_.FullName -ne $destinationPath -and 
    $_.FullName -ne (Split-Path -Parent $destinationPath)
}
$totalDirs = $subDirs.Count
$currentDir = 0

Write-Host "找到 $totalDirs 个子文件夹需要处理"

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
    Write-Host "正在处理文件夹 [$currentDir/$totalDirs]: $($dir.Name)"
    
    $imageWaterPath = Join-Path -Path $dir.FullName -ChildPath "image_water"
    $shouldMove = $false
    
    # 检查是否存在image_water文件夹
    if (Test-Path $imageWaterPath) {
        $pngFiles = Get-ChildItem -Path $imageWaterPath -Filter "*.png"
        
        if ($pngFiles.Count -eq 0) {
            # 如果没有找到PNG文件，也应该移动
            Write-Host "  文件夹 $($dir.Name)\image_water 中没有找到PNG文件，将移动文件夹"
            $shouldMove = $true
        } else {
            # 使用Jobs并行检测PNG文件
            Write-Host "  检测 $($pngFiles.Count) 个PNG文件..."
            
            $foundDiagram = $false
            $jobs = @()
            $jobIndex = 0
            $resultsMap = @{}
            
            # 创建检测作业
            foreach ($pngFile in $pngFiles) {
                # 管理作业数量，确保不超过最大并行数
                while ((Get-Job -State Running).Count -ge $maxJobs) {
                    # 等待任意一个作业完成
                    $completedJobs = Wait-Job -Any
                    foreach ($job in $completedJobs) {
                        $result = Receive-Job -Job $job
                        $filePath = $resultsMap[$job.Id]
                        $fileName = Split-Path -Leaf $filePath
                        
                        if ($result -eq "true") {
                            Write-Host "  检测到符合条件的图像: $fileName" -ForegroundColor Yellow
                            $foundDiagram = $true
                        }
                        
                        Remove-Job -Job $job
                        $resultsMap.Remove($job.Id)
                    }
                    
                    if ($foundDiagram) {
                        break
                    }
                }
                
                # 如果已找到图表，停止创建新作业
                if ($foundDiagram) {
                    break
                }
                
                # 创建新的检测作业
                $jobScript = {
                    param($batchFile, $pngPath)
                    & $batchFile $pngPath
                    if ($LASTEXITCODE -eq 0) {
                        "true"
                    } else {
                        "false"
                    }
                }
                
                $job = Start-Job -ScriptBlock $jobScript -ArgumentList $batchFile, $pngFile.FullName
                $resultsMap[$job.Id] = $pngFile.FullName
                $jobs += $job
                $jobIndex++
            }
            
            # 等待所有剩余作业完成
            if (-not $foundDiagram -and $jobs.Count -gt 0) {
                $remainingJobs = $jobs | Where-Object { $_.State -eq "Running" }
                
                if ($remainingJobs.Count -gt 0) {
                    foreach ($job in $remainingJobs) {
                        $result = Receive-Job -Job $job -Wait
                        $filePath = $resultsMap[$job.Id]
                        $fileName = Split-Path -Leaf $filePath
                        
                        if ($result -eq "true") {
                            Write-Host "  检测到符合条件的图像: $fileName" -ForegroundColor Yellow
                            $foundDiagram = $true
                            break
                        }
                    }
                }
                
                # 清理所有作业
                Get-Job | Remove-Job -Force
            }
            
            # 设置是否应该移动文件夹
            if ($foundDiagram) {
                $shouldMove = $true
            }
            
            # 如果所有PNG文件检测结果都为false，检查finalMarkdownModified文件夹
            if (-not $foundDiagram) {
                Write-Host "  所有图像检测结果均为false，检查finalMarkdownModified文件夹"
                $markdownPath = Join-Path -Path $dir.FullName -ChildPath "finalMarkdownModified"
                
                # 检查finalMarkdownModified文件夹是否存在
                if (-not (Test-Path $markdownPath)) {
                    Write-Host "  未找到finalMarkdownModified文件夹，将移动文件夹"
                    $shouldMove = $true
                } else {
                    # 检查是否存在markdown文件
                    $mdFiles = Get-ChildItem -Path $markdownPath -Filter "*.md"
                    
                    if ($mdFiles.Count -eq 0) {
                        Write-Host "  finalMarkdownModified文件夹中未找到markdown文件，将移动文件夹"
                        $shouldMove = $true
                    } else {
                        # 检查markdown文件大小是否大于3KB
                        $validMdFile = $false
                        foreach ($mdFile in $mdFiles) {
                            if ($mdFile.Length -gt 3KB) {
                                $validMdFile = $true
                                Write-Host "  找到大于3KB的markdown文件: $($mdFile.Name)"
                                break
                            }
                        }
                        
                        if (-not $validMdFile) {
                            Write-Host "  所有markdown文件都小于等于3KB，将移动文件夹"
                            $shouldMove = $true
                        }
                    }
                }
            }
        }
    } else {
        Write-Host "  文件夹 $($dir.Name) 中没有找到image_water子文件夹"
        # 直接检查finalMarkdownModified文件夹
        $markdownPath = Join-Path -Path $dir.FullName -ChildPath "finalMarkdownModified"
        
        # 检查finalMarkdownModified文件夹是否存在
        if (-not (Test-Path $markdownPath)) {
            Write-Host "  未找到finalMarkdownModified文件夹，将移动文件夹"
            $shouldMove = $true
        } else {
            # 检查是否存在markdown文件
            $mdFiles = Get-ChildItem -Path $markdownPath -Filter "*.md"
            
            if ($mdFiles.Count -eq 0) {
                Write-Host "  finalMarkdownModified文件夹中未找到markdown文件，将移动文件夹"
                $shouldMove = $true
            } else {
                # 检查markdown文件大小是否大于3KB
                $validMdFile = $false
                foreach ($mdFile in $mdFiles) {
                    if ($mdFile.Length -gt 3KB) {
                        $validMdFile = $true
                        Write-Host "  找到大于3KB的markdown文件: $($mdFile.Name)"
                        break
                    }
                }
                
                if (-not $validMdFile) {
                    Write-Host "  所有markdown文件都小于等于3KB，将移动文件夹"
                    $shouldMove = $true
                }
            }
        }
    }
    
    # 如果需要移动文件夹，并且不是特殊文件夹（如Uploaded或AsToFix）
    if ($shouldMove -and $dir.Name -notmatch "^(Uploaded|AsToFix)$") {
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
            Write-Host "  正在移动文件夹: $($dir.Name) 到 $($targetDir.Split('\')[-1])" -ForegroundColor Yellow
            Move-Item -Path $dir.FullName -Destination $targetDir -ErrorAction Stop
        } catch {
            Write-Host "  无法移动文件夹 $($dir.Name): $_" -ForegroundColor Red
        }
    } else {
        if ($dir.Name -match "^(Uploaded|AsToFix)$") {
            Write-Host "  特殊文件夹 $($dir.Name)，跳过移动" -ForegroundColor Cyan
        } else {
            Write-Host "  文件夹 $($dir.Name) 不需要移动" -ForegroundColor Green
        }
    }
    
    Write-Host ""
    
    # 确保清理所有作业
    Get-Job | Remove-Job -Force -ErrorAction SilentlyContinue
}

# 删除临时批处理文件
Remove-Item -Path $batchFile -Force -ErrorAction SilentlyContinue

Write-Host "处理完成！" -ForegroundColor Cyan 