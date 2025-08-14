1. 通过[diagram_detector](./scripts/diagram_detector.py)检测[images](./output/images/)中的png格式的图片,记录修复检测结果为true的图片名称(不包含扩展名). 
2. 分别从这些图片中寻找错误原因,分别修复在[puml](./output/puml/)中同名的puml格式的plantUML文件.
3. 运行 [PlantUML2Image.ps1](./PlantUML2Image.ps1) 若执行过程出现Error则回到上一步,继续尝试修复plantUML,直到能成功生成所有图片.
4.  通过[diagram_detector](./scripts/diagram_detector.py)检测[images](./output/images/)中的png格式的图片,若有返回结果为true的图片则回到第2步继续执行.若没有则结束当前会话.