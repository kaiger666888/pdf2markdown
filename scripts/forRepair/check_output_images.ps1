# 检测 output/images/ 目录中的PNG文件
# 基于 find_error_diagrams.ps1 修改，专门用于检测output/images中的图片

$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
$rootPath = Split-Path -Parent (Split-Path -Parent $scriptPath)
$imagesPath = Join-Path -Path $rootPath -ChildPath "output\images"
$pumlPath = Join-Path -Path $rootPath -ChildPath "output\puml"
$toFixPumlPath = Join-Path -Path $rootPath -ChildPath "output\toFixPuml"
$toFixImagesPath = Join-Path -Path $rootPath -ChildPath "output\toFixImages"
$diagramDetector = Join-Path -Path (Split-Path -Parent $scriptPath) -ChildPath "diagram_detector.py"

Write-Host "开始检测 output/images 目录中的PNG文件..." -ForegroundColor Cyan

# 检查images目录是否存在
if (-not (Test-Path $imagesPath)) {
    $errorMsg = "images目录不存在: $imagesPath"
    Write-Host $errorMsg -ForegroundColor Red

    exit 1
}

# 检查puml目录是否存在
if (-not (Test-Path $pumlPath)) {
    $errorMsg = "puml目录不存在: $pumlPath"
    Write-Host $errorMsg -ForegroundColor Red

    exit 1
}

# 确保toFixPuml目录存在
if (-not (Test-Path $toFixPumlPath)) {
    New-Item -ItemType Directory -Path $toFixPumlPath -Force | Out-Null
    Write-Host "已创建toFixPuml目录: $toFixPumlPath" -ForegroundColor Green
}

# 确保toFixImages目录存在
if (-not (Test-Path $toFixImagesPath)) {
    New-Item -ItemType Directory -Path $toFixImagesPath -Force | Out-Null
    Write-Host "已创建toFixImages目录: $toFixImagesPath" -ForegroundColor Green
}

# 检查Python脚本是否存在
if (-not (Test-Path $diagramDetector)) {
    $errorMsg = "diagram_detector.py 脚本不存在: $diagramDetector"
    Write-Host $errorMsg -ForegroundColor Red

    exit 1
}

Write-Host "images目录路径: $imagesPath" -ForegroundColor Green
Write-Host "puml目录路径: $pumlPath" -ForegroundColor Green
Write-Host "toFixPuml目录路径: $toFixPumlPath" -ForegroundColor Green
Write-Host "toFixImages目录路径: $toFixImagesPath" -ForegroundColor Green
Write-Host "检测脚本路径: $diagramDetector" -ForegroundColor Green

# 获取images目录中的所有PNG文件
$pngFiles = Get-ChildItem -Path $imagesPath -Filter "*.png"

if ($pngFiles.Count -eq 0) {
    $noFilesMsg = "images目录中没有找到PNG文件"
    Write-Host $noFilesMsg -ForegroundColor Yellow

    exit 0
}

$totalFiles = $pngFiles.Count
$currentFile = 0
$detectedFiles = @()
$nonDetectedFiles = @()
$copiedPumlFiles = @()
$copiedImageFiles = @()

Write-Host "找到 $totalFiles 个PNG文件需要检测" -ForegroundColor Cyan


Write-Host "`n=== 开始检测 ===" -ForegroundColor Yellow

foreach ($pngFile in $pngFiles) {
    $currentFile++
    $progressMsg = "[$currentFile/$totalFiles] 检测文件: $($pngFile.Name)"
    Write-Host $progressMsg -ForegroundColor White

    
    try {
        $result = (& python $diagramDetector $pngFile.FullName)
        $resultMsg = "  检测结果: $result"
        
        if ($result -eq "true") {
            Write-Host $resultMsg -ForegroundColor Green
            $detectedFiles += $pngFile.Name
            $detectedMsg = "  ✅ 检测到符合条件的图像: $($pngFile.Name)"
            Write-Host $detectedMsg -ForegroundColor Green

            # 拷贝符合条件的图片文件到toFixImages目录
            $destImagePath = Join-Path -Path $toFixImagesPath -ChildPath $pngFile.Name
            try {
                Copy-Item -Path $pngFile.FullName -Destination $destImagePath -Force
                $copiedImageFiles += $pngFile.Name
                $copyImageMsg = "    🖼️  已拷贝图片文件: $($pngFile.Name)"
                Write-Host $copyImageMsg -ForegroundColor Magenta
            } catch {
                $copyImageErrorMsg = "    ❌ 拷贝图片文件失败: $($pngFile.Name) - $_"
                Write-Host $copyImageErrorMsg -ForegroundColor Red
            }
            
            # 查找并拷贝对应的PUML文件
            $pngBaseName = [System.IO.Path]::GetFileNameWithoutExtension($pngFile.Name)
            $pumlFileName = "$pngBaseName.puml"
            $sourcePumlPath = Join-Path -Path $pumlPath -ChildPath $pumlFileName
            
            if (Test-Path $sourcePumlPath) {
                $destPumlPath = Join-Path -Path $toFixPumlPath -ChildPath $pumlFileName
                try {
                    Copy-Item -Path $sourcePumlPath -Destination $destPumlPath -Force
                    $copiedPumlFiles += $pumlFileName
                    $copyMsg = "    📋 已拷贝对应PUML文件: $pumlFileName"
                    Write-Host $copyMsg -ForegroundColor Cyan

                } catch {
                    $copyErrorMsg = "    ❌ 拷贝PUML文件失败: $pumlFileName - $_"
                    Write-Host $copyErrorMsg -ForegroundColor Red

                }
            } else {
                $noPumlMsg = "    ⚠️  未找到对应的PUML文件: $pumlFileName"
                Write-Host $noPumlMsg -ForegroundColor Yellow

            }
        } else {
            Write-Host $resultMsg -ForegroundColor Red
            $nonDetectedFiles += $pngFile.Name
            $notDetectedMsg = "  ❌ 图像不符合条件: $($pngFile.Name)"
            Write-Host $notDetectedMsg -ForegroundColor Red

        }
        

        
    } catch {
        $errorMsg = "  检测发生错误: $_"
        Write-Host $errorMsg -ForegroundColor Red
    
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
已拷贝图片文件: $($copiedImageFiles.Count)
已拷贝PUML文件: $($copiedPumlFiles.Count)
"@

Write-Host $summaryMsg -ForegroundColor White


if ($detectedFiles.Count -gt 0) {
    Write-Host "`n✅ 符合条件的文件:" -ForegroundColor Green
    $detectedList = "符合条件的文件:"
    foreach ($file in $detectedFiles) {
        Write-Host "  - $file" -ForegroundColor Green
        $detectedList += "`n  - $file"
    }

}

if ($nonDetectedFiles.Count -gt 0) {
    Write-Host "`n❌ 不符合条件的文件:" -ForegroundColor Red
    $nonDetectedList = "不符合条件的文件:"
    foreach ($file in $nonDetectedFiles) {
        Write-Host "  - $file" -ForegroundColor Red
        $nonDetectedList += "`n  - $file"
    }

}

if ($copiedImageFiles.Count -gt 0) {
    Write-Host "`n🖼️  已拷贝的图片文件:" -ForegroundColor Magenta
    $copiedImageList = "已拷贝的图片文件:"
    foreach ($file in $copiedImageFiles) {
        Write-Host "  - $file" -ForegroundColor Magenta
        $copiedImageList += "`n  - $file"
    }
}

if ($copiedPumlFiles.Count -gt 0) {
    Write-Host "`n📋 已拷贝的PUML文件:" -ForegroundColor Cyan
    $copiedList = "已拷贝的PUML文件:"
    foreach ($file in $copiedPumlFiles) {
        Write-Host "  - $file" -ForegroundColor Cyan
        $copiedList += "`n  - $file"
    }
}

$completeMsg = "`n检测完成！"
Write-Host $completeMsg -ForegroundColor Cyan

# 如果有符合条件的文件，返回退出代码1，否则删除目录并返回0
if ($detectedFiles.Count -gt 0) {
    exit 1
} else {
    # 没有符合条件的图片，删除toFixImages和toFixPuml目录
    if (Test-Path $toFixImagesPath) {
        try {
            Remove-Item -Path $toFixImagesPath -Recurse -Force
            Write-Host "已删除toFixImages目录: $toFixImagesPath" -ForegroundColor Yellow
        } catch {
            Write-Host "删除toFixImages目录失败: $_" -ForegroundColor Red
        }
    }
    
    if (Test-Path $toFixPumlPath) {
        try {
            Remove-Item -Path $toFixPumlPath -Recurse -Force
            Write-Host "已删除toFixPuml目录: $toFixPumlPath" -ForegroundColor Yellow
        } catch {
            Write-Host "删除toFixPuml目录失败: $_" -ForegroundColor Red
        }
    }
    
    exit 0
}
