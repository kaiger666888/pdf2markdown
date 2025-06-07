# 设置脚本执行策略为停止出错
$ErrorActionPreference = "Stop"

# 定义源目录和目标目录
$baseDir = ".\GenOutputs\Uploaded\AsToFix"
$targetDir = ".\sourceMarkdownFull"

# 确保目标目录存在
if (-not (Test-Path $targetDir)) {
    Write-Error "目标目录不存在: $targetDir"
    exit 1
}

# 创建一个计数器来跟踪复制的文件数量
$copiedFileCount = 0

# 获取所有子文件夹
$subFolders = Get-ChildItem -Path $baseDir -Directory

Write-Host "找到 $($subFolders.Count) 个子文件夹需要处理..."

# 遍历每个子文件夹
foreach ($folder in $subFolders) {
    $sourceMDPath = Join-Path -Path $folder.FullName -ChildPath "SourceMD"
    
    # 检查SourceMD目录是否存在
    if (Test-Path $sourceMDPath) {
        Write-Host "正在处理 $($folder.Name) 中的 SourceMD 目录..."
        
        # 获取所有markdown文件
        $mdFiles = Get-ChildItem -Path $sourceMDPath -Filter "*.md"
        
        if ($mdFiles.Count -eq 0) {
            Write-Host "  在 $($folder.Name)\SourceMD 中未找到markdown文件" -ForegroundColor Yellow
            continue
        }
        
        # 复制所有markdown文件到目标目录
        foreach ($file in $mdFiles) {
            $destFile = Join-Path -Path $targetDir -ChildPath $file.Name
            
            # 检查目标文件是否已存在，如果存在则添加文件夹名作为前缀
            if (Test-Path $destFile) {
                $newFileName = "$($folder.Name)_$($file.Name)"
                $destFile = Join-Path -Path $targetDir -ChildPath $newFileName
                Write-Host "  文件已存在，重命名为 $newFileName" -ForegroundColor Yellow
            }
            
            Copy-Item -Path $file.FullName -Destination $destFile -Force
            Write-Host "  已复制: $($file.Name) -> $($destFile)" -ForegroundColor Green
            $copiedFileCount++
        }
        
        # 复制完文件后删除文件夹
        Remove-Item -Path $folder.FullName -Recurse -Force
        Write-Host "  已删除处理完成的文件夹: $($folder.FullName)" -ForegroundColor Magenta
    } else {
        Write-Host "在 $($folder.Name) 中未找到 SourceMD 目录" -ForegroundColor Yellow
    }
}

Write-Host "`n复制完成！总共复制了 $copiedFileCount 个文件" -ForegroundColor Cyan

# 列出目标目录中的所有markdown文件
Write-Host "`n目标目录中的markdown文件:"
Get-ChildItem -Path $targetDir -Filter "*.md" | ForEach-Object {
    Write-Host "  $($_.Name)" -ForegroundColor Cyan
} 