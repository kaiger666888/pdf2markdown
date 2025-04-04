# zip_image_water.ps1
# 功能: 将output/image_water目录下的文件打包成zip,以目录中PDF文件名命名

# 定义路径
$sourceDir = ".\output\image_water"
$outputDir = ".\output"

# 确保源目录存在
if (-not (Test-Path $sourceDir)) {
    Write-Host "错误: 目录 $sourceDir 不存在!"
    exit 1
}

# 查找PDF文件
$pdfFiles = Get-ChildItem -Path $sourceDir -Filter "*.pdf"

if ($pdfFiles.Count -eq 0) {
    Write-Host "错误: 在 $sourceDir 目录中未找到PDF文件!"
    exit 1
}

if ($pdfFiles.Count -gt 1) {
    Write-Host "警告: 在 $sourceDir 目录中找到多个PDF文件,将使用第一个PDF文件的名称!"
}

# 获取第一个PDF文件的名称(不含扩展名)
$pdfBaseName = [System.IO.Path]::GetFileNameWithoutExtension($pdfFiles[0].Name)

# 创建zip文件名
$zipFileName = "$outputDir\$pdfBaseName.zip"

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
    Write-Host "zip文件命名基于PDF文件: $($pdfFiles[0].Name)"
} catch {
    Write-Host "创建zip文件时出错: $_"
    exit 1
} 