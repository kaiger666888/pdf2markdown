# zip_image_water_md.ps1
# 功能: 将output/image_water目录下的文件打包成zip,以目录中Markdown文件名命名
# 作者: Claude
# 日期: 2025-01-24
# 用途: Markdown源文件流程的配套脚本

# 定义路径
$sourceDir = ".\output\image_water"
$outputDir = ".\output"

# 确保源目录存在
if (-not (Test-Path $sourceDir)) {
    Write-Host "错误: 目录 $sourceDir 不存在!"
    exit 1
}

# 查找Markdown文件
$mdFiles = Get-ChildItem -Path $sourceDir -Filter "*.md"

if ($mdFiles.Count -eq 0) {
    Write-Host "错误: 在 $sourceDir 目录中未找到Markdown文件!"
    exit 1
}

if ($mdFiles.Count -gt 1) {
    Write-Host "警告: 在 $sourceDir 目录中找到多个Markdown文件,将使用第一个Markdown文件的名称!"
}

# 获取第一个Markdown文件的名称(不含扩展名)
$mdBaseName = [System.IO.Path]::GetFileNameWithoutExtension($mdFiles[0].Name)

# 创建zip文件名
$zipFileName = "$outputDir\$mdBaseName.zip"

# 如果zip文件已存在,则删除
if (Test-Path $zipFileName) {
    Remove-Item $zipFileName -Force
    Write-Host "已删除现有zip文件: $zipFileName"
}

# 使用PowerShell 5.0+中的压缩功能创建zip文件
try {
    Compress-Archive -Path "$sourceDir\*" -DestinationPath $zipFileName -CompressionLevel Optimal
    Write-Host "成功创建zip文件: $zipFileName"
    Write-Host "包含文件来自目录: $sourceDir"
    Write-Host "zip文件命名基于Markdown文件: $($mdFiles[0].Name)"
} catch {
    Write-Host "创建zip文件时出错: $_"
    exit 1
}
