# 设置输入和输出目录
$finalMarkdownDir = "output/finalMarkdown"
$finalMarkdownModifiedDir = "output/finalMarkdownModified"
$preMarkdownDir = "output/preMarkdown"

# 确保输出目录存在
if (!(Test-Path $preMarkdownDir)) {
    mkdir $preMarkdownDir
}

# 处理finalMarkdown目录中的文件
Get-ChildItem -Path $finalMarkdownDir -Filter "*.md" | ForEach-Object {
    $content = Get-Content $_.FullName -Raw
    $lines = $content -split "`n"
    $newContent = $lines[0..([math]::Floor($lines.Count * 2/3))] -join "`n"
    $newContent += "`n`n## 完整文章内容请移步我的博客->https://kaiger666.blog.csdn.net/"
    $newContent += "`n## 内有更多相关精彩文章免费阅读! !"
    $newContent | Out-File -FilePath "$preMarkdownDir/$($_.Name)" -Encoding UTF8
}

# 处理finalMarkdownModified目录中的文件
Get-ChildItem -Path $finalMarkdownModifiedDir -Filter "*.md" | ForEach-Object {
    $content = Get-Content $_.FullName -Raw
    $lines = $content -split "`n"
    $newContent = $lines[0..([math]::Floor($lines.Count * 2/3))] -join "`n"
    $newContent += "`n`n## 完整文章内容请移步我的博客->https://kaiger666.blog.csdn.net/"
    $newContent += "`n## 内有更多相关精彩文章免费阅读! !"
    $newContent | Out-File -FilePath "$preMarkdownDir/$($_.Name)" -Encoding UTF8
}

Write-Host "处理完成" 