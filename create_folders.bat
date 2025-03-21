@echo off
echo 正在创建文件夹结构...

if not exist "build" (
    mkdir "build"
    echo 已创建build文件夹
) else (
    echo build文件夹已存在
)

if not exist "build\puml" (
    mkdir "build\puml"
    echo 已创建build\puml文件夹
) else (
    echo build\puml文件夹已存在
)

if not exist "build\images" (
    mkdir "build\images"
    echo 已创建build\images文件夹
) else (
    echo build\images文件夹已存在
)

if not exist "build\image_water" (
    mkdir "build\image_water"
    echo 已创建build\image_water文件夹
) else (
    echo build\image_water文件夹已存在
)

if not exist "build\preMarkdown" (
    mkdir "build\preMarkdown"
    echo 已创建build\preMarkdown文件夹
) else (
    echo build\preMarkdown文件夹已存在
)


if not exist "build\finalMarkdown" (
    mkdir "build\finalMarkdown"
    echo 已创建build\finalMarkdown文件夹
) else (
    echo build\finalMarkdown文件夹已存在
)

if not exist "build\finalMarkdownModified" (
    mkdir "build\finalMarkdownModified"
    echo 已创建build\finalMarkdownModified文件夹
) else (
    echo build\finalMarkdownModified文件夹已存在
)


echo 文件夹创建完成！ 