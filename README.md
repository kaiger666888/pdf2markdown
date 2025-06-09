# Markdown文件上级复制工具

这个批处理脚本可以递归搜索指定文件夹中的所有Markdown文件(.md)，并将每个文件复制到其所在文件夹的上一级目录。

## 使用方法

1. 下载 `copy_markdown_to_parent.bat` 文件
2. 打开命令提示符(CMD)或PowerShell
3. 执行以下命令：

```
copy_markdown_to_parent.bat [文件夹路径]
```

例如：
```
copy_markdown_to_parent.bat C:\Users\username\Documents\MarkdownFiles
```

## 功能特点

- 递归搜索所有子文件夹中的Markdown文件
- 将每个Markdown文件复制到其所在文件夹的上一级目录（而不是统一复制到一个目录）
- 自动检查输入的文件夹路径是否存在
- 智能处理路径末尾是否有反斜杠
- 显示复制进度和结果统计
- 错误处理和提示

## 示例效果

假设有如下目录结构：
```
Root/
  ├── FolderA/
  │     ├── file1.md
  │     └── SubfolderA/
  │           └── file2.md
  └── FolderB/
        └── file3.md
```

执行 `copy_markdown_to_parent.bat Root` 后：
```
Root/
  ├── file2.md       <- 从SubfolderA复制上来
  ├── FolderA/
  │     ├── file1.md
  │     └── SubfolderA/
  │           └── file2.md
  ├── file3.md       <- 从FolderB复制上来
  └── FolderB/
        └── file3.md
```

## 注意事项

- 脚本会复制所有扩展名为`.md`的文件
- 如果目标文件夹中已存在同名文件，将会被覆盖
- 使用管理员权限运行可能需要在某些受保护的系统文件夹中操作
- 如果不同层级的子文件夹中存在同名的Markdown文件，可能会在复制过程中相互覆盖