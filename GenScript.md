用最简单的方式写一个PowerShell脚本,实现以下功能:
遍历[GenOutputs](./GenOutputs/)下的[子文件夹], 在[子文件夹]中的[image_water]文件夹下用
[image_detector](./scripts/diagram_detector.py)中的函数来检测每一个png文件,
如果返回True则将整个[子文件夹]移动到[AsTofix](./GenOutputs/Uploaded/AsToFix/)中.
如果没有找到png文件的话也将整个[子文件夹]移动到[AsTofix](./GenOutputs/Uploaded/AsToFix/)中.
如果所有png文件检测完毕为False,则检查[子文件夹]中的[finalMarkdownModified]文件夹是否存在markdown文件,
且该文件大小大于3kb.如果这两个条件有一条不满足则将整个[子文件夹]移动到[AsTofix](./GenOutputs/Uploaded/AsToFix/)中