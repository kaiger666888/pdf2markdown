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

# 创建水印处理脚本
$watermarkScript = @'
from PIL import Image, ImageDraw, ImageFont
import os
import math
import random
import piexif
from datetime import datetime
from PIL.ExifTags import TAGS

def create_rotated_watermark(img_size, text, font, angle, opacity=0.25):
    txt_img = Image.new('RGBA', img_size, (255, 255, 255, 0))
    txt_draw = ImageDraw.Draw(txt_img)
    
    text_bbox = txt_draw.textbbox((0, 0), text, font=font)
    text_width = text_bbox[2] - text_bbox[0]
    text_height = text_bbox[3] - text_bbox[1]
    
    x = (img_size[0] - text_width) // 2
    y = (img_size[1] - text_height) // 2
    
    txt_draw.text((x, y), text, font=font, fill=(0, 0, 0, int(255 * opacity)))
    rotated_txt = txt_img.rotate(angle, expand=False, fillcolor=(255, 255, 255, 0))
    
    return rotated_txt, text_width, text_height

def add_copyright_metadata(image_path, output_path, copyright_info="© CSDN@KaiGer666"):
    """添加版权信息到图片元数据"""
    try:
        # 尝试读取现有的EXIF数据
        exif_dict = piexif.load(image_path)
    except:
        # 如果没有EXIF数据，创建一个新的
        exif_dict = {"0th": {}, "Exif": {}, "GPS": {}, "1st": {}, "thumbnail": None}
    
    # 添加版权信息
    exif_dict["0th"][piexif.ImageIFD.Copyright] = copyright_info.encode('utf-8')
    
    # 添加创建时间
    current_time = datetime.now().strftime("%Y:%m:%d %H:%M:%S")
    exif_dict["0th"][piexif.ImageIFD.DateTime] = current_time
    exif_dict["Exif"][piexif.ExifIFD.DateTimeOriginal] = current_time
    exif_dict["Exif"][piexif.ExifIFD.DateTimeDigitized] = current_time
    
    # 添加作者信息
    exif_dict["0th"][piexif.ImageIFD.Artist] = "张凯".encode('utf-8')
    
    # 添加软件信息
    exif_dict["0th"][piexif.ImageIFD.Software] = "WatermarkPro".encode('utf-8')
    
    # 添加图片描述
    exif_dict["0th"][piexif.ImageIFD.ImageDescription] = "Protected by copyright".encode('utf-8')
    
    # 转换EXIF数据为二进制
    exif_bytes = piexif.dump(exif_dict)
    
    return exif_bytes

def add_watermark(image_path, output_path, watermark_text="CSDN@KaiGer666", copyright_info="© CSDN@KaiGer666"):
    img = Image.open(image_path).convert('RGBA')
    width, height = img.size
    
    font_size = int(min(width, height) * 0.08)
    
    try:
        font = ImageFont.truetype("msyh.ttc", font_size)
    except:
        try:
            font = ImageFont.truetype("arial.ttf", font_size)
        except:
            font = ImageFont.load_default()
    
    watermark = Image.new('RGBA', img.size, (255, 255, 255, 0))
    test_watermark, text_width, text_height = create_rotated_watermark(img.size, watermark_text, font, 0, 0.25)
    
    fixed_angle = 15
    
    rotated_width = int(abs(text_width * math.cos(math.radians(fixed_angle))) + abs(text_height * math.sin(math.radians(fixed_angle))))
    rotated_height = int(abs(text_width * math.sin(math.radians(fixed_angle))) + abs(text_height * math.cos(math.radians(fixed_angle))))
    
    spacing_x = int(rotated_width * 1.2)
    spacing_y = int(rotated_height * 1.2)
    
    cols = width // spacing_x + 2
    rows = height // spacing_y + 2
    
    start_x = (width - (cols - 1) * spacing_x) // 2
    start_y = (height - (rows - 1) * spacing_y) // 2
    
    positions = []
    
    for row in range(rows):
        for col in range(cols):
            x = start_x + col * spacing_x
            y = start_y + row * spacing_y
            
            if row % 2 == 1:
                x += spacing_x // 2
            
            if -rotated_width//2 < x < width + rotated_width//2 and -rotated_height//2 < y < height + rotated_height//2:
                positions.append((int(x), int(y)))
    
    for x, y in positions:
        rotated, _, _ = create_rotated_watermark(img.size, watermark_text, font, fixed_angle, opacity=0.25)
        temp = Image.new('RGBA', img.size, (255, 255, 255, 0))
        temp.paste(rotated, (x, y), rotated)
        watermark = Image.alpha_composite(watermark, temp)
    
    result = Image.alpha_composite(img, watermark)
    
    # 准备保存为JPG并添加元数据
    result_rgb = result.convert('RGB')
    
    # 添加版权元数据
    try:
        exif_bytes = add_copyright_metadata(image_path, output_path, copyright_info)
        result_rgb.save(output_path, "JPEG", quality=95, exif=exif_bytes)
        print(f"已处理并添加版权信息: {os.path.basename(image_path)}")
    except Exception as e:
        # 如果添加元数据失败，仍然保存图片但不包含元数据
        result.save(output_path, "PNG")
        print(f"已处理(无元数据): {os.path.basename(image_path)} - {str(e)}")

def main():
    if not os.path.exists("image_water"):
        os.makedirs("image_water")
    
    copyright_info = "© CSDN@KaiGer666 " + datetime.now().strftime("%Y")
    watermark_text = "CSDN@KaiGer666"
    
    for filename in os.listdir("images"):
        if filename.endswith((".png", ".jpg", ".jpeg")):
            input_path = os.path.join("images", filename)
            # 使用jpg格式以支持EXIF
            output_path = os.path.join("image_water", os.path.splitext(filename)[0] + ".jpg")
            add_watermark(input_path, output_path, watermark_text, copyright_info)

if __name__ == "__main__":
    main()
'@

# 创建Python脚本文件
$watermarkScript | Out-File -Encoding utf8 "add_watermark.py"

# 创建必要的目录
if (-not (Test-Path "images")) {
    New-Item -ItemType Directory -Path "images"
}
if (-not (Test-Path "image_water")) {
    New-Item -ItemType Directory -Path "image_water"
}

# 处理图片
Write-Host "开始处理图片..."

# 运行Python脚本添加水印
python add_watermark.py

Write-Host "水印处理完成。处理后的图片保存在 image_water 目录中。" 