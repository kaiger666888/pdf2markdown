1. 依据[toFixImages](./output/toFixImages)中的同名图片的错误类型,修复[toFixPuml](./output/toFixPuml)中的plantuml.之后将修复好的puml文件复制到[puml](./output/puml)中覆盖原来的文件.
2. 运行[PlantUML2Image.ps1](./PlantUML2Image.ps1) 若执行过程出现Error则回到上一步,继续尝试修复plantUML,直到能成功生成所有图片.
3. 运行[check_output_images](./scripts/diagram_detector.py)检测[images](./output/images/)中的png格式的图片,若有返回结果为true的图片则回到第1步继续执行.若没有则结束当前会话.