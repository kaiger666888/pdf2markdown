完成以下所有步骤:
以下步骤除了我提到的脚本以外,不要再尝试创建或使用其他脚本:
第一步: 结合 [源Markdown] 为 [PlantUML输出文件夹](./output/puml) 中的每个plantUML添加详细的有层级序号的与plantUML关联起来的解释,代码示例.

**大文件处理方法**（当源 Markdown 超过 25000 tokens 时）：
1. 先使用 Grep 搜索与当前 PlantUML 相关的章节标题：
   ```
   Grep(pattern="章节关键词", path="[源Markdown]", output_mode="content", -C=上下文行数)
   ```
2. 根据搜索结果，精确定位并读取相关段落：
   ```
   Read(file_path="[源Markdown]", offset=起始行, limit=行数)
   ```
3. 逐个 PlantUML 处理，每次只加载相关内容，避免超出上下文限制

为每个PlantUML图表元素的解释和代码示例必须严格按照 [AUTOSAR_PlantUML_Explanation_Guide](./AUTOSAR_PlantUML_Explanation_Guide.md) 中规定的格式和方法从[源Markdown]中提取并生成，确保解释与图表元素直接关联而不是放在最后。并按照 [Article_Format_Guide](./Article_Format_Guide.md) 中的格式将对应plantUML和相应解释及所有相关代码示例及ARXML内容示例优美排布到一个 [目标markdown] 文件之中, 放入[目标Markdown文件夹](./output/finalMarkdown/)之中(文件内容超过当前模型上下文最大长度的话可以分段写入); 每完成一个plantUML相关内容的编写就保存一次,然后继续补充下一个plantUML相关内容,直到所有plantUML内容都被添加,最后补充总结.

第二步: 将[目标Markdown]中的plantUML替换成[水印图像输出文件夹](./output/image_water)中的同名图片,并调整其宽度确保与最长文字行宽度一致;若图片不存在则 运行 [imgAddCopyRight.ps1](./imgAddCopyRight.ps1);

