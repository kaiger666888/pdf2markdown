# 设置工作目录
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# 检查Python是否安装
try {
    python --version
} catch {
    Write-Host "错误: 未找到Python。请确保已安装Python并添加到系统PATH中。"
    exit 1
}

# 检查必要的Python包
$requiredPackages = @("Pillow", "piexif")
foreach ($package in $requiredPackages) {
    python -c "import $package" 2>$null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "正在安装必要的Python包: $package"
        python -m pip install $package
    }
}
# 创建必要的目录
if (-not (Test-Path "output/images")) {
    Write-Host "错误: output/images 目录不存在。请先运行 PlantUML2Image.ps1 脚本。"
    exit 1
}
if (-not (Test-Path "output/image_water")) {
    New-Item -ItemType Directory -Path "output/image_water" -Force
}

# 处理图片
Write-Host "开始处理图片..."

# 运行Python脚本添加水印
python add_watermark.py

Write-Host "水印处理完成。处理后的图片保存在 output/image_water 目录中。" 