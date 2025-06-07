# pdfFolder2Markdown.ps1 使用说明

这个 PowerShell 脚本可以自动检测 input 目录中包含 PDF 文件的子文件夹，并将这些 PDF 转换为 Markdown 格式，保存到 output 目录中对应的文件夹结构中。

## 功能特点

- 🔍 **自动检测**: 递归搜索 input 目录中所有包含 PDF 文件的文件夹
- 📁 **保持结构**: 在 output 目录中保持与 input 相同的文件夹结构
- 🚀 **并行处理**: 支持多进程并行转换，提高效率
- ⏭️ **跳过已转换**: 可选择跳过已经转换过的文件
- 🧪 **模拟运行**: 支持模拟运行模式，查看将要执行的操作
- 📊 **详细日志**: 提供详细的转换进度和统计信息

## 基本用法

### 1. 默认运行（推荐）
```powershell
.\pdfFolder2Markdown.ps1
```

这将使用默认设置：
- 输入目录: `./input`
- 输出目录: `./output`
- 工作进程数: 4
- 输出格式: markdown

### 2. 模拟运行（查看将要执行的操作）
```powershell
.\pdfFolder2Markdown.ps1 -DryRun
```

### 3. 跳过已转换的文件
```powershell
.\pdfFolder2Markdown.ps1 -SkipExisting
```

## 高级用法

### 自定义参数
```powershell
.\pdfFolder2Markdown.ps1 -InputDir "D:\MyPDFs" -OutputDir "D:\MyMarkdown" -Workers 8
```

### 转换为其他格式
```powershell
# 转换为 JSON 格式
.\pdfFolder2Markdown.ps1 -OutputFormat "json"

# 转换为 HTML 格式
.\pdfFolder2Markdown.ps1 -OutputFormat "html"
```

### 组合参数使用
```powershell
.\pdfFolder2Markdown.ps1 -InputDir "./input" -OutputDir "./output" -Workers 6 -SkipExisting -OutputFormat "markdown"
```

## 参数说明

| 参数 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| `-InputDir` | string | "./input" | 输入目录路径 |
| `-OutputDir` | string | "./output" | 输出目录路径 |
| `-Workers` | int | 4 | 并行工作进程数 |
| `-OutputFormat` | string | "markdown" | 输出格式 (markdown/json/html) |
| `-SkipExisting` | switch | false | 跳过已存在的转换文件 |
| `-DryRun` | switch | false | 模拟运行，不实际执行转换 |

## 目录结构示例

### 输入目录结构
```
input/
├── CP/
│   ├── R24-11/
│   │   ├── CP/
│   │   │   ├── file1.pdf
│   │   │   ├── file2.pdf
│   │   │   └── file3.pdf
│   │   └── FO/
│   │       ├── file4.pdf
│   │       └── file5.pdf
│   └── R23-11/
│       └── CP/
│           ├── file6.pdf
│           └── file7.pdf
└── Other/
    ├── docs/
    │   ├── manual.pdf
    │   └── guide.pdf
    └── empty_folder/
```

### 输出目录结构
```
output/
├── CP/
│   ├── R24-11/
│   │   ├── CP/
│   │   │   ├── file1.md
│   │   │   ├── file2.md
│   │   │   └── file3.md
│   │   └── FO/
│   │       ├── file4.md
│   │       └── file5.md
│   └── R23-11/
│       └── CP/
│           ├── file6.md
│           └── file7.md
└── Other/
    └── docs/
        ├── manual.md
        └── guide.md
```

## 运行示例

### 示例 1: 首次运行
```powershell
PS> .\pdfFolder2Markdown.ps1
PDF文件夹转Markdown脚本
输入目录: ./input
输出目录: ./output
工作进程数: 4
输出格式: markdown
========================================
正在搜索包含PDF文件的文件夹...
发现包含 85 个PDF文件的文件夹: E:\...\input\CP\R24-11\CP
发现包含 12 个PDF文件的文件夹: E:\...\input\CP\R24-11\FO
找到 2 个包含PDF文件的文件夹
========================================
处理文件夹 1/2
开始转换文件夹: E:\...\input\CP\R24-11\CP
输出到: E:\...\output\CP\R24-11\CP
执行命令: marker "E:\...\input\CP\R24-11\CP" --workers 4 --output_dir "E:\...\output\CP\R24-11\CP" --output_format markdown
...
```

### 示例 2: 模拟运行
```powershell
PS> .\pdfFolder2Markdown.ps1 -DryRun
PDF文件夹转Markdown脚本
输入目录: ./input
输出目录: ./output
工作进程数: 4
输出格式: markdown
模拟运行模式 - 不会实际执行转换
========================================
...
[模拟运行] marker "E:\...\input\CP\R24-11\CP" --workers 4 --output_dir "E:\...\output\CP\R24-11\CP" --output_format markdown
```

## 注意事项

1. **性能考虑**: 
   - 建议根据您的 CPU 核心数调整 `-Workers` 参数
   - 大量 PDF 文件的转换可能需要较长时间

2. **磁盘空间**: 
   - 确保输出目录有足够的磁盘空间
   - Markdown 文件通常比 PDF 文件小，但仍需要考虑空间需求

3. **内存使用**: 
   - 并行处理会增加内存使用
   - 如果遇到内存不足，可以减少 `-Workers` 数量

4. **错误处理**: 
   - 脚本会记录转换失败的文件夹
   - 可以重新运行脚本处理失败的文件夹

5. **中断恢复**: 
   - 使用 `-SkipExisting` 参数可以在中断后继续转换
   - 脚本会自动跳过已经转换的文件夹

## 故障排除

### 常见问题

1. **"未找到包含PDF文件的文件夹"**
   - 检查输入目录路径是否正确
   - 确认目录中确实包含 PDF 文件

2. **"marker 命令未找到"**
   - 确保已安装 marker 工具
   - 检查 Python 虚拟环境是否已激活

3. **转换失败**
   - 检查 PDF 文件是否损坏
   - 确认有足够的磁盘空间和内存

4. **权限错误**
   - 确保对输入和输出目录有读写权限
   - 以管理员身份运行 PowerShell（如果需要）

### 获取帮助
```powershell
Get-Help .\pdfFolder2Markdown.ps1 -Full
``` 