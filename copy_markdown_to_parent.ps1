<#
.SYNOPSIS
    递归复制 Markdown 文件到各自的上层目录

.DESCRIPTION
    此脚本会递归搜索指定文件夹中的所有 Markdown 文件，
    并将每个文件复制到其所在文件夹的上一层目录。

.PARAMETER FolderPath
    要搜索的文件夹路径（必需）

.EXAMPLE
    .\copy_markdown_to_parent.ps1 -FolderPath "output"

.EXAMPLE
    .\copy_markdown_to_parent.ps1 "output"
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory=$true, Position=0)]
    [ValidateScript({
        if (-not (Test-Path $_)) {
            throw "文件夹不存在: $_"
        }
        $true
    })]
    [string]$FolderPath
)

# 设置错误处理
$ErrorActionPreference = "Stop"

Write-Host "正在递归搜索并将每个Markdown文件复制到其所在文件夹的上一层..." -ForegroundColor Cyan

# 计数器
$copied = 0
$failed = 0
$files = @()

try {
    # 递归查找所有 markdown 文件
    $files = Get-ChildItem -Path $FolderPath -Filter "*.md" -Recurse -File

    if ($files.Count -eq 0) {
        Write-Host "`n未找到任何 Markdown 文件。" -ForegroundColor Yellow
        exit 0
    }

    foreach ($file in $files) {
        $fileDir = $file.Directory.FullName
        $parentDir = Split-Path -Path $fileDir -Parent

        # 跳过无法确定父目录的情况
        if (-not $parentDir) {
            Write-Warning "跳过 $($file.Name)：无法确定父目录"
            $failed++
            continue
        }

        Write-Host "正在复制: $($file.Name) -> $parentDir\" -ForegroundColor Gray

        try {
            # 复制文件，如果目标已存在则覆盖
            Copy-Item -Path $file.FullName -Destination "$parentDir\" -Force
            $copied++
        }
        catch {
            Write-Warning "无法复制 $($file.Name): $($_.Exception.Message)"
            $failed++
        }
    }

    # 显示结果
    Write-Host "`n========================================" -ForegroundColor Green
    Write-Host "操作完成！" -ForegroundColor Green
    Write-Host "  成功复制: $copied 个文件" -ForegroundColor Green
    if ($failed -gt 0) {
        Write-Host "  失败: $failed 个文件" -ForegroundColor Red
    }
    Write-Host "========================================`n" -ForegroundColor Green

    exit 0
}
catch {
    Write-Error "发生错误: $($_.Exception.Message)"
    exit 1
}
