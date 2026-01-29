@echo off
setlocal enabledelayedexpansion

:: 检查是否提供了文件夹路径
if "%~1"=="" (
    echo 错误：请提供一个文件夹路径作为参数。
    echo 用法: %~nx0 [文件夹路径]
    exit /b 1
)

:: 获取文件夹路径
set "folder_path=%~1"

:: 检查文件夹是否存在
if not exist "%folder_path%" (
    echo 错误：文件夹 "%folder_path%" 不存在。
    exit /b 1
)

:: 移除路径末尾的反斜杠（如果有）
if "%folder_path:~-1%"=="\" set "folder_path=%folder_path:~0,-1%"

echo 正在递归搜索并将每个Markdown文件复制到其所在文件夹的上一层...

:: 计数器
set "copied=0"

:: 递归查找所有 markdown 文件
for /R "%folder_path%" %%F in (*.md) do (
    :: 获取文件所在目录
    set "file_dir=%%~dpF"
    
    :: 移除路径末尾的反斜杠
    set "file_dir=!file_dir:~0,-1!"
    
    :: 获取文件所在目录的父目录
    for %%I in ("!file_dir!\.") do set "parent_dir=%%~dpI"
    set "parent_dir=!parent_dir:~0,-1!"
    
    echo 正在复制: %%~nxF 到 !parent_dir!\
    copy "%%F" "!parent_dir!\" >nul 2>&1
    if !errorlevel! equ 0 (
        set /a copied+=1
    ) else (
        echo 警告: 无法复制 %%~nxF
    )
)

:: 显示结果
echo.
echo 操作完成！已成功复制 !copied! 个 Markdown 文件到各自的上层目录

endlocal 