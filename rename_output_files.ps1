# 重命名output目录下的文件
# 将它们命名为output/sourceMD中的markdown文件名(不包含扩展名)

# 将output目录重命名为output/sourceMD中的markdown文件名(不包含扩展名)，然后移动到GenOutputs目录

# 确保GenOutputs目录存在
if (-not (Test-Path -Path "GenOutputs")) {
    New-Item -Path "GenOutputs" -ItemType Directory -Force
    Write-Host "已创建GenOutputs目录"
}

# 获取output/sourceMD目录中的所有markdown文件
$mdFiles = Get-ChildItem -Path "output/sourceMD" -Filter "*.md"

# 如果找到markdown文件
if ($mdFiles.Count -gt 0) {
    # 使用第一个markdown文件的名称（不包含扩展名）
    $baseName = [System.IO.Path]::GetFileNameWithoutExtension($mdFiles[0].Name)
    
    # 检查GenOutputs中是否已存在同名目录
    if (Test-Path -Path "GenOutputs\$baseName") {
        Write-Host "错误: GenOutputs目录中已存在 '$baseName'，无法移动。请先移除或重命名该目录。"
        # 删除sourceMarkdownFull中同名的markdown文件
        $sourceFile = "sourceMarkdownFull\$baseName.md"
        if (Test-Path -Path $sourceFile) {
            Remove-Item -Path $sourceFile -Force
            Write-Host "已删除 '$sourceFile'"
        } else {
            Write-Host "未找到源文件 '$sourceFile'，无需删除"
        }
    } else {
        try {
            # 直接重命名output目录
            Rename-Item -Path "output" -NewName $baseName
            Write-Host "已将目录 'output' 重命名为 '$baseName'"
            
            # 添加延迟，等待文件系统操作完成
            Start-Sleep -Seconds 2
            
            # 检查重命名后的目录是否存在
            if (Test-Path -Path $baseName) {
                # 将重命名后的目录移动到GenOutputs中
                Move-Item -Path $baseName -Destination "GenOutputs"
                Start-Sleep -Seconds 1
                Write-Host "已将 '$baseName' 目录移动到 'GenOutputs' 中"
            
                # 删除sourceMarkdownFull中同名的markdown文件
                $sourceFile = "sourceMarkdownFull\$baseName.md"
                if (Test-Path -Path $sourceFile) {
                    Remove-Item -Path $sourceFile -Force
                    Write-Host "已删除 '$sourceFile'"
                } else {
                    Write-Host "未找到源文件 '$sourceFile'，无需删除"
                }
            } else {
                Write-Host "错误: 无法找到重命名后的目录 '$baseName'，移动操作失败"
            }
            
            
        } catch {
            Write-Host "发生错误: $_"
        }
    }
} else {
    Write-Host "未找到markdown文件，无法重命名output目录"
}

Write-Host "操作完成！" 