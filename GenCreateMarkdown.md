完成以下所有步骤:
以下步骤除了我提到的脚本以外,不要再尝试创建或使用其他脚本:
第一步: 结合 [源Markdown] 为 [PlantUML输出文件夹](./output/puml) 中的每个plantUML添加详细的有层级序号的与plantUML关联起来的解释. 并按照 [Article_Format_Guide](./Article_Format_Guide.md) 中的格式将对应plantUML和相应解释优美排布到一个 [目标markdown] 文件之中, 放入[目标Markdown文件夹](./output/finalMarkdown/)之中; 每完成一个plantUML相关内容的编写就保存一次,然后继续补充下一个plantUML相关内容,直到所有plantUML内容都被添加,最后补充总结.
第二步: 去除 [目标markdown] 文件中的重复行;
第三步: 运行 [PlantUML2Image.ps1](./PlantUML2Image.ps1) 将[PlantUML输出文件夹](./output/puml)
中的plantUML转化为同名图片放到[图像输出文件夹](./output/images)中
第四步: 运行 [imgAddCopyRight.ps1](./imgAddCopyRight.ps1) 为[图像输出文件夹](./output/images)中的图片添加水印和版权信息生成同名图片放入[水印图像输出文件夹](./output/image_water)中; 
第五步: 将[目标Markdown]中的plantUML替换成[水印图像输出文件夹](./output/image_water)中的同名图片,并调整其宽度确保与最长文字行宽度一致;
第六步: 按照[GenReviewMarkdown](./GenReviewMarkdown.md)执行
