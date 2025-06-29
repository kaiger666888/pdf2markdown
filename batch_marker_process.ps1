# 批量处理 input 文件夹中所有 PDF 文件的脚本
# 使用 marker 工具将 PDF 转换为 Markdown

param(
    [int]$Workers = 4,
    [string]$InputDir = "./input",
    [string]$OutputDir = "./output"
)

Write-Host "开始批量处理 PDF 文件..." -ForegroundColor Green
Write-Host "输入目录: $InputDir" -ForegroundColor Yellow
Write-Host "输出目录: $OutputDir" -ForegroundColor Yellow
Write-Host "工作进程数: $Workers" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan

# 创建输出目录
if (!(Test-Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir -Force
    Write-Host "创建输出目录: $OutputDir" -ForegroundColor Green
}

# 统计变量
$totalFolders = 0
$processedFolders = 0
$skippedFolders = 0
$errorFolders = @()

# 递归查找包含 PDF 文件的文件夹
function Find-PDFFolders {
    param([string]$Path)
    
    $pdfFolders = @()
    $folders = Get-ChildItem -Path $Path -Directory -Recurse
    
    foreach ($folder in $folders) {
        $pdfFiles = Get-ChildItem -Path $folder.FullName -Filter "*.pdf" -File
        if ($pdfFiles.Count -gt 0) {
            $pdfFolders += $folder
        }
    }
    
    return $pdfFolders
}

# 查找所有包含 PDF 文件的文件夹
Write-Host "正在扫描包含 PDF 文件的文件夹..." -ForegroundColor Yellow
$pdfFolders = Find-PDFFolders -Path $InputDir
$totalFolders = $pdfFolders.Count

Write-Host "找到 $totalFolders 个包含 PDF 文件的文件夹" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan

if ($totalFolders -eq 0) {
    Write-Host "未找到任何包含 PDF 文件的文件夹！" -ForegroundColor Red
    exit 1
}

# 处理每个文件夹
foreach ($folder in $pdfFolders) {
    $relativePath = $folder.FullName.Replace((Get-Location).Path + "\", "").Replace("\", "/")
    $pdfCount = (Get-ChildItem -Path $folder.FullName -Filter "*.pdf" -File).Count
    
    Write-Host "处理文件夹: $relativePath ($pdfCount 个 PDF 文件)" -ForegroundColor Cyan
    
    try {
        # 创建对应的输出子目录
        $relativeOutput = $relativePath.Replace($InputDir.TrimStart("./"), $OutputDir.TrimStart("./"))
        if (!(Test-Path $relativeOutput)) {
            New-Item -ItemType Directory -Path $relativeOutput -Force | Out-Null
        }
        
        # 运行 marker 命令
        $command = "marker `"$relativePath`" --workers $Workers --output_dir `"$relativeOutput`""
        Write-Host "执行命令: $command" -ForegroundColor Gray
        
        Invoke-Expression $command
        
        if ($LASTEXITCODE -eq 0) {
            $processedFolders++
            Write-Host "✓ 成功处理: $relativePath" -ForegroundColor Green
        } else {
            $skippedFolders++
            $errorFolders += $relativePath
            Write-Host "✗ 处理失败: $relativePath (退出代码: $LASTEXITCODE)" -ForegroundColor Red
        }
    }
    catch {
        $skippedFolders++
        $errorFolders += $relativePath
        Write-Host "✗ 处理异常: $relativePath - $($_.Exception.Message)" -ForegroundColor Red
    }
    
    Write-Host "进度: $($processedFolders + $skippedFolders)/$totalFolders" -ForegroundColor Yellow
    Write-Host "----------------------------------------" -ForegroundColor DarkGray
}

# 输出总结
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "处理完成！" -ForegroundColor Green
Write-Host "总文件夹数: $totalFolders" -ForegroundColor Yellow
Write-Host "成功处理: $processedFolders" -ForegroundColor Green
Write-Host "失败/跳过: $skippedFolders" -ForegroundColor Red

if ($errorFolders.Count -gt 0) {
    Write-Host "失败的文件夹:" -ForegroundColor Red
    foreach ($errorFolder in $errorFolders) {
        Write-Host "  - $errorFolder" -ForegroundColor Red
    }
}

Write-Host "输出文件保存在: $OutputDir" -ForegroundColor Green 