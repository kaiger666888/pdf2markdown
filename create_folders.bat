@echo off
echo 正在创建文件夹结构...

if not exist "output" (
    mkdir "output"
    echo 已创建output文件夹
) else (
    echo output文件夹已存在
)

if not exist "output\puml" (
    mkdir "output\puml"
    echo 已创建output\puml文件夹
) else (
    echo output\puml文件夹已存在
)

if not exist "output\sourceMD" (
    mkdir "output\sourceMD"
    echo 已创建output\sourceMD文件夹
) else (
    echo output\sourceMD文件夹已存在
)

if not exist "output\images" (
    mkdir "output\images"
    echo 已创建output\images文件夹
) else (
    echo output\images文件夹已存在
)

if not exist "output\image_water" (
    mkdir "output\image_water"
    echo 已创建output\image_water文件夹
) else (
    echo output\image_water文件夹已存在
)

if not exist "output\preMarkdown" (
    mkdir "output\preMarkdown"
    echo 已创建output\preMarkdown文件夹
) else (
    echo output\preMarkdown文件夹已存在
)


if not exist "output\finalMarkdown" (
    mkdir "output\finalMarkdown"
    echo 已创建output\finalMarkdown文件夹
) else (
    echo output\finalMarkdown文件夹已存在
)

if not exist "output\finalMarkdownModified" (
    mkdir "output\finalMarkdownModified"
    echo 已创建output\finalMarkdownModified文件夹
) else (
    echo output\finalMarkdownModified文件夹已存在
)


echo 文件夹创建完成！ 