在[forRepair](./scripts/forRepair/)中创建以下ps1脚本:
1. 将[ToFix](./GenOutputs/AsToFix/)中的第一个文件夹移动,并重命名为[output](./output). 
2. 通过[diagram_detector](./scripts/diagram_detector.py)检测[image_water](./output/image_water/)中的png格式的图片,记录修复检测结果为true的图片名称(不包含扩展名). 
3. 分别从这些图片中寻找错误原因,分别修复在[puml](./output/puml/)中同名的puml格式的plantUML文件.
4. 运行 [PlantUML2Image.ps1](./PlantUML2Image.ps1) 若执行过程出现Error则回到上一步,继续尝试修复plantUML,直到能成功生成所有图片.
5. 运行 [imgAddCopyRight.ps1](./imgAddCopyRight.ps1)
6. 通过[diagram_detector](./scripts/diagram_detector.py)检测[image_water](./output/image_water/)中的png格式的图片,若有返回结果为true的图片则回到第2步继续执行.否则运行[rename_output](./rename_output_files.ps1)