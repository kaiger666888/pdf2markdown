# PDF文件夹转Markdown脚本
# 自动检测input目录中包含PDF文件的子文件夹，并转换为Markdown

param(
    [string]$InputDir = "./input",
    [string]$OutputDir = "./output",
    [int]$Workers = 4,
    [string]$OutputFormat = "markdown",
    [switch]$SkipExisting = $false,
    [switch]$DryRun = $false
)

# 确保输入目录存在
if (-not (Test-Path $InputDir)) {
    Write-Error "输入目录不存在: $InputDir"
    exit 1
}

# 创建输出目录（如果不存在）
if (-not (Test-Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
    Write-Host "创建输出目录: $OutputDir" -ForegroundColor Green
}

# 递归查找包含PDF文件的文件夹
function Find-PdfFolders {
    param([string]$Path)
    
    $pdfFolders = @()
    
    # 获取当前目录中的PDF文件
    $pdfFiles = Get-ChildItem -Path $Path -Filter "*.pdf" -File
    
    if ($pdfFiles.Count -gt 0) {
        $pdfFolders += $Path
        Write-Host "发现包含 $($pdfFiles.Count) 个PDF文件的文件夹: $Path" -ForegroundColor Cyan
    }
    
    # 递归检查子目录
    $subDirs = Get-ChildItem -Path $Path -Directory
    foreach ($subDir in $subDirs) {
        $pdfFolders += Find-PdfFolders -Path $subDir.FullName
    }
    
    return $pdfFolders
}

# 获取相对路径
function Get-RelativePath {
    param(
        [string]$FullPath,
        [string]$BasePath
    )
    
    $basePath = (Resolve-Path $BasePath).Path
    $fullPath = (Resolve-Path $FullPath).Path
    
    return $fullPath.Substring($basePath.Length).TrimStart('\', '/')
}

# 转换PDF文件夹
function Convert-PdfFolder {
    param(
        [string]$PdfFolderPath,
        [string]$OutputFolderPath
    )
    
    # 创建输出文件夹（如果不存在）
    if (-not (Test-Path $OutputFolderPath)) {
        New-Item -ItemType Directory -Path $OutputFolderPath -Force | Out-Null
        Write-Host "创建输出文件夹: $OutputFolderPath" -ForegroundColor Green
    }
    
    # 检查是否跳过已存在的文件
    if ($SkipExisting) {
        $pdfFiles = Get-ChildItem -Path $PdfFolderPath -Filter "*.pdf" -File
        $existingMdFiles = Get-ChildItem -Path $OutputFolderPath -Filter "*.md" -File
        
        if ($existingMdFiles.Count -ge $pdfFiles.Count) {
            Write-Host "跳过已转换的文件夹: $PdfFolderPath" -ForegroundColor Yellow
            return
        }
    }
    
    Write-Host "开始转换文件夹: $PdfFolderPath" -ForegroundColor Green
    Write-Host "输出到: $OutputFolderPath" -ForegroundColor Green
    
    if ($DryRun) {
        Write-Host "[模拟运行] marker `"$PdfFolderPath`" --workers $Workers --output_dir `"$OutputFolderPath`" --output_format $OutputFormat" -ForegroundColor Magenta
    } else {
        try {
            # 执行marker转换命令
            $markerCmd = "marker `"$PdfFolderPath`" --workers $Workers --output_dir `"$OutputFolderPath`" --output_format $OutputFormat"
            
            if ($SkipExisting) {
                $markerCmd += " --skip_existing"
            }
            
            Write-Host "执行命令: $markerCmd" -ForegroundColor Blue
            Invoke-Expression $markerCmd
            
            if ($LASTEXITCODE -eq 0) {
                Write-Host "成功转换文件夹: $PdfFolderPath" -ForegroundColor Green
            } else {
                Write-Error "转换失败: $PdfFolderPath (退出代码: $LASTEXITCODE)"
            }
        } catch {
            Write-Error "转换过程中发生错误: $($_.Exception.Message)"
        }
    }
    
    Write-Host "----------------------------------------" -ForegroundColor Gray
}

# 主程序
Write-Host "PDF文件夹转Markdown脚本" -ForegroundColor Yellow
Write-Host "输入目录: $InputDir" -ForegroundColor Cyan
Write-Host "输出目录: $OutputDir" -ForegroundColor Cyan
Write-Host "工作进程数: $Workers" -ForegroundColor Cyan
Write-Host "输出格式: $OutputFormat" -ForegroundColor Cyan

if ($DryRun) {
    Write-Host "模拟运行模式 - 不会实际执行转换" -ForegroundColor Magenta
}

Write-Host "========================================" -ForegroundColor Yellow

# 查找包含PDF文件的文件夹
Write-Host "正在搜索包含PDF文件的文件夹..." -ForegroundColor Yellow
$pdfFolders = Find-PdfFolders -Path $InputDir

if ($pdfFolders.Count -eq 0) {
    Write-Host "未找到包含PDF文件的文件夹" -ForegroundColor Red
    exit 0
}

Write-Host "找到 $($pdfFolders.Count) 个包含PDF文件的文件夹" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Yellow

# 转换每个文件夹
$totalFolders = $pdfFolders.Count
$currentFolder = 0

foreach ($pdfFolder in $pdfFolders) {
    $currentFolder++
    Write-Host "处理文件夹 $currentFolder/$totalFolders" -ForegroundColor Yellow
    
    # 计算相对路径
    $relativePath = Get-RelativePath -FullPath $pdfFolder -BasePath $InputDir
    $outputFolderPath = Join-Path $OutputDir $relativePath
    
    # 转换文件夹
    Convert-PdfFolder -PdfFolderPath $pdfFolder -OutputFolderPath $outputFolderPath
}

Write-Host "========================================" -ForegroundColor Yellow
Write-Host "所有文件夹处理完成！" -ForegroundColor Green

# 显示统计信息
Write-Host "统计信息:" -ForegroundColor Yellow
Write-Host "- 处理的文件夹数量: $totalFolders" -ForegroundColor Cyan
Write-Host "- 输入目录: $InputDir" -ForegroundColor Cyan
Write-Host "- 输出目录: $OutputDir" -ForegroundColor Cyan 