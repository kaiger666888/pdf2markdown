# 脚本功能: 提取output/sourceMD中markdown文件的文件名，并将pdfLib中同名的PDF文件复制到output/image_water目录
# 作者: Claude
# 日期: 2024-04-04

# 确保目录存在
$sourceMDPath = ".\output\sourceMD"
$sourcePDFPath = ".\pdfLib"
$destinationPath = ".\output\image_water"

if (-not (Test-Path $sourceMDPath)) {
    Write-Error "源Markdown目录不存在: $sourceMDPath"
    exit 1
}

if (-not (Test-Path $sourcePDFPath)) {
    Write-Error "源PDF目录不存在: $sourcePDFPath"
    exit 1
}

if (-not (Test-Path $destinationPath)) {
    Write-Error "目标目录不存在: $destinationPath"
    exit 1
}

# 获取output/sourceMD中的所有markdown文件
$markdownFiles = Get-ChildItem -Path $sourceMDPath -Filter "*.md"

if ($markdownFiles.Count -eq 0) {
    Write-Warning "在 $sourceMDPath 中没有找到markdown文件"
    exit 0
}

# 遍历每个markdown文件，查找对应的PDF文件并复制
$copiedCount = 0
$notFoundCount = 0

foreach ($mdFile in $markdownFiles) {
    # 获取不带扩展名的文件名
    $baseName = [System.IO.Path]::GetFileNameWithoutExtension($mdFile.Name)
    
    # 在pdfLib中查找同名的PDF文件
    $pdfFile = Get-ChildItem -Path $sourcePDFPath -Filter "$baseName.pdf" -ErrorAction SilentlyContinue
    
    if ($pdfFile) {
        # 复制PDF文件到目标目录
        Copy-Item -Path $pdfFile.FullName -Destination $destinationPath -Force
        Write-Output "已复制: $($pdfFile.Name) 到 $destinationPath"
        $copiedCount++
    } else {
        Write-Warning "未找到与 $($mdFile.Name) 对应的PDF文件"
        $notFoundCount++
    }
}

Write-Output "处理完成。复制了 $copiedCount 个文件，未找到 $notFoundCount 个文件。" 