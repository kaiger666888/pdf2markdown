# 生成PlantUML图表
$pumlFiles = Get-ChildItem -Path "build/puml" -Filter "*.puml"

# 确保输出目录存在
if (-not (Test-Path -Path "build/images")) {
    New-Item -Path "build/images" -ItemType Directory -Force | Out-Null
}

foreach ($file in $pumlFiles) {
    Write-Host "正在处理 $($file.Name)..."
    java -jar plantuml.jar -charset UTF-8 -o "../images" "build/puml/$($file.Name)"
}

Write-Host "所有PlantUML图表已生成完成！图片已保存到build/images目录。" 