# ConvertImgToBase64.ps1
# 将markdown文件中的图片引用替换为Base64格式的图片

# 设置PowerShell使用UTF-8编码
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$PSDefaultParameterValues['Out-File:Encoding'] = 'utf8'

# 配置参数
$markdownFile = "build/AUTOSAR_ComXf_Explanation.md"  # markdown文件路径
$imageDir = "build/image_water"  # 图片目录
$tempFile = "build/AUTOSAR_ComXf_Explanation_temp.md"  # 临时文件

# 检查文件是否存在
if (-not (Test-Path -Path $markdownFile)) {
    Write-Host "错误: Markdown文件不存在: $markdownFile" -ForegroundColor Red
    exit 1
}

if (-not (Test-Path -Path $imageDir)) {
    Write-Host "错误: 图片目录不存在: $imageDir" -ForegroundColor Red
    exit 1
}

# 读取markdown文件内容
$content = Get-Content -Path $markdownFile -Encoding UTF8 -Raw

# 查找所有图片引用
$imgPattern = '<img src=''\.\.\/images\/([^'']+)'' alt=''([^'']+)'' style=''([^'']+)'' \/>'
$matches = [regex]::Matches($content, $imgPattern)

Write-Host "找到 $($matches.Count) 个图片引用" -ForegroundColor Cyan

# 逐个处理图片引用
$processedCount = 0
foreach ($match in $matches) {
    $imgFileName = $match.Groups[1].Value
    $imgAlt = $match.Groups[2].Value
    $imgStyle = $match.Groups[3].Value
    
    # 构建水印图片路径
    $waterImgPath = Join-Path -Path $imageDir -ChildPath $imgFileName
    
    if (Test-Path -Path $waterImgPath) {
        Write-Host "处理图片: $imgFileName" -ForegroundColor Green
        
        try {
            # 读取图片文件并转换为Base64
            $imgBytes = [System.IO.File]::ReadAllBytes($waterImgPath)
            $imgBase64 = [System.Convert]::ToBase64String($imgBytes)
            
            # 获取图片MIME类型
            $imgExt = [System.IO.Path]::GetExtension($imgFileName).ToLower()
            $mimeType = switch ($imgExt) {
                ".png" { "image/png" }
                ".jpg" { "image/jpeg" }
                ".jpeg" { "image/jpeg" }
                ".gif" { "image/gif" }
                default { "image/png" }
            }
            
            # 创建Base64图片引用
            $base64Img = "<img src='data:$mimeType;base64,$imgBase64' alt='$imgAlt' style='$imgStyle' />"
            
            # 替换原始图片引用
            $content = $content.Replace($match.Value, $base64Img)
            $processedCount++
        } catch {
            Write-Host "错误: 处理图片时出错: $($_.Exception.Message)" -ForegroundColor Red
        }
    } else {
        Write-Host "警告: 图片文件不存在: $waterImgPath" -ForegroundColor Yellow
    }
}

# 保存更新后的内容
try {
    $content | Set-Content -Path $tempFile -Encoding UTF8
    
    # 如果临时文件创建成功，则替换原文件
    if (Test-Path -Path $tempFile) {
        Copy-Item -Path $tempFile -Destination $markdownFile -Force
        Remove-Item -Path $tempFile -Force
    }
    
    Write-Host "`nMarkdown文件已更新: $markdownFile" -ForegroundColor Green
    Write-Host "成功处理 $processedCount 个图片引用" -ForegroundColor Green
} catch {
    Write-Host "错误: 保存文件时出错: $($_.Exception.Message)" -ForegroundColor Red
} 