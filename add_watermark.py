from PIL import Image, ImageDraw, ImageFont
import os
import math
import random

def create_rotated_watermark(img_size, text, font, angle, opacity=0.25):
    # 创建一个与原图同样大小的透明图层
    txt_img = Image.new('RGBA', img_size, (255, 255, 255, 0))
    txt_draw = ImageDraw.Draw(txt_img)
    
    # 获取文本大小
    text_bbox = txt_draw.textbbox((0, 0), text, font=font)
    text_width = text_bbox[2] - text_bbox[0]
    text_height = text_bbox[3] - text_bbox[1]
    
    # 计算中心点
    x = (img_size[0] - text_width) // 2
    y = (img_size[1] - text_height) // 2
    
    # 绘制文本
    txt_draw.text((x, y), text, font=font, fill=(0, 0, 0, int(255 * opacity)))
    
    # 旋转文本图层
    rotated_txt = txt_img.rotate(angle, expand=False, fillcolor=(255, 255, 255, 0))
    
    return rotated_txt, text_width, text_height

def add_watermark(image_path, output_path, watermark_text="CSDN@KaiGer666"):
    # 打开图片
    img = Image.open(image_path).convert('RGBA')
    width, height = img.size
    
    # 减小字体大小
    font_size = int(min(width, height) * 0.08)  # 从0.12减小到0.08
    
    try:
        font = ImageFont.truetype("msyh.ttc", font_size)
    except:
        try:
            font = ImageFont.truetype("arial.ttf", font_size)
        except:
            font = ImageFont.load_default()
    
    # 创建水印图层
    watermark = Image.new('RGBA', img.size, (255, 255, 255, 0))
    
    # 获取水印尺寸
    test_watermark, text_width, text_height = create_rotated_watermark(img.size, watermark_text, font, 0, 0.25)
    
    # 设置固定角度（15度）
    fixed_angle = 15
    
    # 计算旋转后的水印尺寸（考虑旋转后的占用空间）
    rotated_width = int(abs(text_width * math.cos(math.radians(fixed_angle))) + abs(text_height * math.sin(math.radians(fixed_angle))))
    rotated_height = int(abs(text_width * math.sin(math.radians(fixed_angle))) + abs(text_height * math.cos(math.radians(fixed_angle))))
    
    # 调整水印间距（确保不重叠）
    spacing_x = int(rotated_width * 1.2)  # 留出20%的间距
    spacing_y = int(rotated_height * 1.2)  # 留出20%的间距
    
    # 计算网格
    cols = width // spacing_x + 2
    rows = height // spacing_y + 2
    
    # 计算起始位置（居中对齐）
    start_x = (width - (cols - 1) * spacing_x) // 2
    start_y = (height - (rows - 1) * spacing_y) // 2
    
    # 生成网格位置
    positions = []
    
    for row in range(rows):
        for col in range(cols):
            # 基础位置计算
            x = start_x + col * spacing_x
            y = start_y + row * spacing_y
            
            # 奇数行错开半个间距
            if row % 2 == 1:
                x += spacing_x // 2
            
            # 如果位置在图片范围内或部分可见，则添加到位置列表
            if -rotated_width//2 < x < width + rotated_width//2 and -rotated_height//2 < y < height + rotated_height//2:
                positions.append((int(x), int(y)))
    
    # 添加水印（不再随机打乱位置）
    for x, y in positions:
        # 创建单个旋转水印
        rotated, _, _ = create_rotated_watermark(img.size, watermark_text, font, fixed_angle, opacity=0.25)
        
        # 将旋转后的水印叠加到水印图层
        temp = Image.new('RGBA', img.size, (255, 255, 255, 0))
        temp.paste(rotated, (x, y), rotated)
        watermark = Image.alpha_composite(watermark, temp)
    
    # 将水印叠加到原图
    result = Image.alpha_composite(img, watermark)
    
    # 保存结果
    result.save(output_path, 'PNG')

def main():
    # 创建输出目录
    if not os.path.exists("image_water"):
        os.makedirs("image_water")
    
    # 处理images目录下的所有png文件
    for filename in os.listdir("images"):
        if filename.endswith(".png"):
            input_path = os.path.join("images", filename)
            output_path = os.path.join("image_water", filename)
            add_watermark(input_path, output_path)
            print(f"已处理: {filename}")

if __name__ == "__main__":
    main() 