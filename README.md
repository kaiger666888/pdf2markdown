# PDF转Markdown工具

这是一个基于marker-pdf的PDF转Markdown工具，可以将PDF文件转换为Markdown格式。

## 使用方法

1. 将需要转换的PDF文件放入`input`目录
2. 运行`setup.ps1`脚本
3. 转换后的Markdown文件将保存在`output/test/[PDF文件名]`目录下

## 配置说明

可以通过修改`config.yaml`文件来调整转换参数：

```yaml
conversion:
  # 基本参数
  batch_size: 1           # 批处理大小，影响内存使用量，较小的值适合低内存设备
  workers: 1              # 并行处理的工作线程数，建议设置为CPU核心数
  languages: "chi_sim"    # 文档语言，中文设置为chi_sim，英文设置为eng
  output_format: "markdown"  # 输出格式，可选markdown、html或json
  
  # 高级选项
  force_ocr: false        # 是否强制使用OCR，即使PDF包含文本
  strip_existing_ocr: false  # 是否移除PDF中已有的OCR文本
```

## 手动转换命令

如果需要手动转换单个PDF文件，可以使用以下命令：

```powershell
marker_single "PDF文件路径" --output_dir "输出目录路径" --languages chi_sim --layout_batch_size 1 --output_format markdown
```

## 注意事项

1. 转换过程可能需要较长时间，取决于PDF文件的大小和复杂度
2. 对于包含复杂表格和图片的PDF文件，转换效果可能不尽如人意
3. 如果转换失败，可以尝试调整`batch_size`参数或启用`force_ocr`选项 