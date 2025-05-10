用最简单的方式写一个PowerShell脚本,实现以下功能:
遍历[GenOutputs](./GenOutputs/)下的[子文件夹], 在[子文件夹]中的[image_water]文件夹下用[image_detector](./scripts/diagram_detector.py)中的函数来检测每一个png文件,
如果返回True则将整个[子文件夹]移动到[AsTofix](./GenOutputs/Uploaded/AsToFix/)中.