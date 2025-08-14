# RepairPlantUML 修复脚本
# 将 GenOutputs/AsToFix 中的第一个文件夹移动到 output 目录
# 包含复杂的文件夹检查和处理逻辑

param(
    [string]$SourcePath = "GenOutputs/AsToFix",
    [string]$TargetPath = "output",
    [string]$SourceMarkdownFullPath = "sourceMarkdownFull",
    [string]$MarkdownLibFullPath = "markdownLibFull"
)

# 获取脚本所在目录的父目录的父目录（项目根目录）
$ProjectRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
Write-Host "项目根目录: $ProjectRoot" -ForegroundColor Green

# 构建完整路径
$FullSourcePath = Join-Path $ProjectRoot $SourcePath
$FullTargetPath = Join-Path $ProjectRoot $TargetPath
$FullSourceMarkdownFullPath = Join-Path $ProjectRoot $SourceMarkdownFullPath
$FullMarkdownLibFullPath = Join-Path $ProjectRoot $MarkdownLibFullPath

Write-Host "源路径: $FullSourcePath" -ForegroundColor Cyan
Write-Host "目标路径: $FullTargetPath" -ForegroundColor Cyan
Write-Host "SourceMarkdownFull路径: $FullSourceMarkdownFullPath" -ForegroundColor Cyan
Write-Host "MarkdownLibFull路径: $FullMarkdownLibFullPath" -ForegroundColor Cyan

# 检查源目录是否存在
if (!(Test-Path $FullSourcePath)) {
    Write-Error "源目录不存在: $FullSourcePath"
    exit 1
}

# 注意：目标目录将在需要时创建

# 获取源目录中的第一个文件夹（按字母顺序）
$FirstFolder = Get-ChildItem -Path $FullSourcePath -Directory | Sort-Object Name | Select-Object -First 1

if ($null -eq $FirstFolder) {
    Write-Warning "源目录中没有找到任何文件夹"
    exit 0
}

Write-Host "找到第一个文件夹: $($FirstFolder.Name)" -ForegroundColor Green

# 检查必要文件夹是否存在
$FinalMarkdownModifiedPath = Join-Path $FirstFolder.FullName "finalMarkdownModified"
$SourceMDPath = Join-Path $FirstFolder.FullName "sourceMD"

$HasFinalMarkdownModified = Test-Path $FinalMarkdownModifiedPath
$HasSourceMD = Test-Path $SourceMDPath

Write-Host "检查必要文件夹:" -ForegroundColor Yellow
Write-Host "  finalMarkdownModified 存在: $HasFinalMarkdownModified" -ForegroundColor $(if($HasFinalMarkdownModified) {"Green"} else {"Red"})
Write-Host "  sourceMD 存在: $HasSourceMD" -ForegroundColor $(if($HasSourceMD) {"Green"} else {"Red"})

if ($HasFinalMarkdownModified -and $HasSourceMD) {
    # 两个文件夹都存在，按原操作执行（移动到output）
    Write-Host "✅ 两个必要文件夹都存在，执行移动操作..." -ForegroundColor Green
    
    # 确保目标目录存在并清空内容
    if (Test-Path $FullTargetPath) {
        $ExistingItems = Get-ChildItem -Path $FullTargetPath -Force
        if ($ExistingItems.Count -gt 0) {
            Write-Host "清空目标目录..." -ForegroundColor Yellow
            Remove-Item -Path "$FullTargetPath\*" -Recurse -Force
        }
    } else {
        Write-Host "创建目标目录: $FullTargetPath" -ForegroundColor Yellow
        New-Item -ItemType Directory -Path $FullTargetPath -Force | Out-Null
    }
    
    # 移动文件夹内容到目标目录
    try {
        Write-Host "移动文件夹内容: $($FirstFolder.Name) 到 output 目录..." -ForegroundColor Cyan
        
        # 获取源文件夹中的所有内容
        $SourceItems = Get-ChildItem -Path $FirstFolder.FullName -Force
        
        if ($SourceItems.Count -gt 0) {
            # 移动所有内容到目标目录
            foreach ($Item in $SourceItems) {
                $DestinationPath = Join-Path $FullTargetPath $Item.Name
                Write-Host "  移动: $($Item.Name)" -ForegroundColor DarkCyan
                Move-Item -Path $Item.FullName -Destination $DestinationPath -Force
            }
            
            # 删除空的源文件夹
            Remove-Item -Path $FirstFolder.FullName -Force
            Write-Host "✅ 移动完成！" -ForegroundColor Green
            
            # 显示移动后的结果
            $MovedItems = Get-ChildItem -Path $FullTargetPath -Recurse | Measure-Object
            Write-Host "已移动 $($MovedItems.Count) 个项目到 output 目录" -ForegroundColor Green
        } else {
            Write-Warning "源文件夹为空，删除空文件夹"
            Remove-Item -Path $FirstFolder.FullName -Force
        }
        
        Write-Host "`n✅ 操作完成！文件夹内容已从 AsToFix 移动到 output 目录。" -ForegroundColor Green
    }
    catch {
        Write-Error "移动失败: $_"
        exit 1
    }
} else {
    # 有一个或两个文件夹不存在，执行复杂逻辑
    Write-Host "⚠️  必要文件夹不完整，执行修复逻辑..." -ForegroundColor Yellow
    
    # 构建同名markdown文件路径
    $FolderName = $FirstFolder.Name
    $MarkdownFileName = "$FolderName.md"
    $SourceMarkdownFullFile = Join-Path $FullSourceMarkdownFullPath $MarkdownFileName
    
    Write-Host "检查 sourceMarkdownFull 中是否存在同名文件: $MarkdownFileName" -ForegroundColor Cyan
    
    if (Test-Path $SourceMarkdownFullFile) {
        # sourceMarkdownFull 中存在同名markdown文件，删除源文件夹
        Write-Host "✅ 在 sourceMarkdownFull 中找到同名文件，删除源文件夹..." -ForegroundColor Green
        try {
            Remove-Item -Path $FirstFolder.FullName -Recurse -Force
            Write-Host "✅ 源文件夹 $($FirstFolder.Name) 已删除" -ForegroundColor Green
        }
        catch {
            Write-Error "删除源文件夹失败: $_"
            exit 1
        }
    } else {
        # sourceMarkdownFull 中不存在，从 markdownLibFull 中寻找
        Write-Host "❌ sourceMarkdownFull 中没有找到同名文件" -ForegroundColor Red
        Write-Host "🔍 在 markdownLibFull 中搜索同名文件夹..." -ForegroundColor Cyan
        
        $MarkdownLibFolder = Join-Path $FullMarkdownLibFullPath $FolderName
        
        if (Test-Path $MarkdownLibFolder) {
            Write-Host "✅ 在 markdownLibFull 中找到同名文件夹: $FolderName" -ForegroundColor Green
            
            # 在该文件夹中寻找同名markdown文件
            $LibMarkdownFile = Join-Path $MarkdownLibFolder $MarkdownFileName
            
            if (Test-Path $LibMarkdownFile) {
                Write-Host "✅ 找到同名markdown文件，复制到 sourceMarkdownFull..." -ForegroundColor Green
                try {
                    Copy-Item -Path $LibMarkdownFile -Destination $FullSourceMarkdownFullPath -Force
                    Write-Host "✅ 文件复制完成: $MarkdownFileName" -ForegroundColor Green
                    
                    # 删除源文件夹
                    Remove-Item -Path $FirstFolder.FullName -Recurse -Force
                    Write-Host "✅ 源文件夹 $($FirstFolder.Name) 已删除" -ForegroundColor Green
                }
                catch {
                    Write-Error "文件操作失败: $_"
                    exit 1
                }
            } else {
                Write-Warning "❌ markdownLibFull 中的文件夹里没有找到同名markdown文件: $MarkdownFileName"
                Write-Host "⚠️  保留源文件夹，需要手动处理" -ForegroundColor Yellow
            }
        } else {
            Write-Warning "❌ markdownLibFull 中没有找到同名文件夹: $FolderName"
            Write-Host "⚠️  保留源文件夹，需要手动处理" -ForegroundColor Yellow
        }
    }
    
    # 清理可能创建的空output目录
    if (Test-Path $FullTargetPath) {
        $OutputItems = Get-ChildItem -Path $FullTargetPath -Force
        if ($OutputItems.Count -eq 0) {
            Write-Host "清理空的output目录..." -ForegroundColor Yellow
            Remove-Item -Path $FullTargetPath -Force
            Write-Host "✅ 已清理空的output目录" -ForegroundColor Green
        }
    }
    
    Write-Host "`n✅ 修复逻辑执行完成！" -ForegroundColor Green
}
