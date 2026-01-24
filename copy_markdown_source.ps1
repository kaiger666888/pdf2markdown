# 脚本功能: 将output/sourceMD中的Markdown源文件复制到output/image_water目录
# 作者: Claude
# 日期: 2025-01-24
# 用途: Markdown源文件流程的配套脚本

# 确保目录存在
$sourceMDPath = ".\output\sourceMD"
$destinationPath = ".\output\image_water"

if (-not (Test-Path $sourceMDPath)) {
    Write-Error "源Markdown目录不存在: $sourceMDPath"
    exit 1
}

if (-not (Test-Path $destinationPath)) {
    # 如果目标目录不存在，自动创建
    New-Item -ItemType Directory -Path $destinationPath -Force | Out-Null
    Write-Host "已创建目标目录: $destinationPath"
}

# 获取output/sourceMD中的所有markdown文件
$markdownFiles = Get-ChildItem -Path $sourceMDPath -Filter "*.md"

if ($markdownFiles.Count -eq 0) {
    Write-Warning "在 $sourceMDPath 中没有找到markdown文件"
    exit 0
}

# 遍历每个markdown文件，复制到目标目录
$copiedCount = 0

foreach ($mdFile in $markdownFiles) {
    # 复制Markdown文件到目标目录
    Copy-Item -Path $mdFile.FullName -Destination $destinationPath -Force
    Write-Output "已复制: $($mdFile.Name) 到 $destinationPath"
    $copiedCount++
}

Write-Output "处理完成。复制了 $copiedCount 个Markdown源文件。"
