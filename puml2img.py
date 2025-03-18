import os
import re
import sys
from pathlib import Path
from PIL import Image  # 需要安装pillow库: pip install pillow
import shutil

def get_max_line_width(markdown_content):
    """获取Markdown文档中最长行的字符宽度"""
    lines = markdown_content.split('\n')
    max_width = 0
    for line in lines:
        # 只考虑实际文本内容行，忽略图片链接和其他特殊格式
        if not line.startswith('```') and not line.startswith('!') and not line.startswith('<'):
            max_width = max(max_width, len(line))
    return max_width

def convert_puml_to_images(markdown_file=None, image_dir=None, output_file=None):
    """
    完整的PlantUML转图片流程：
    1. 替换PlantUML为图片引用
    2. 根据图片大小设置适当宽度
    3. 修复图片路径中的空格
    
    Args:
        markdown_file: 输入Markdown文件路径
        image_dir: 图片目录路径
        output_file: 输出Markdown文件路径
    """
    # 如果未提供参数，使用默认值
    if not markdown_file:
        markdown_file = "build/AUTOSAR_OS_解析_最终版/AUTOSAR_OS_解析_最终版.md"
    if not image_dir:
        image_dir = "build/image_water"
    if not output_file:
        output_file = "build/AUTOSAR_OS_解析_最终版/AUTOSAR_OS_解析_最终版_完成.md"
    
    print(f"=== PlantUML转图片工具 ===")
    print(f"处理文件: {markdown_file}")
    print(f"图片目录: {image_dir}")
    print(f"输出文件: {output_file}")
    
    # 确保目录存在
    output_dir = Path(output_file).parent
    if not os.path.exists(output_dir):
        os.makedirs(output_dir, exist_ok=True)
        print(f"创建输出目录: {output_dir}")
    
    # 读取Markdown文件内容
    try:
        with open(markdown_file, 'r', encoding='utf-8') as file:
            content = file.read()
        print(f"成功读取输入文件，大小: {len(content)} 字节")
    except Exception as e:
        print(f"错误: 无法读取输入文件: {e}")
        return
    
    # 获取文档最长行宽度
    max_line_width = get_max_line_width(content)
    # 估算每个字符的平均宽度（以像素为单位）
    char_width_pixels = 12
    estimated_content_width = max_line_width * char_width_pixels
    
    print(f"文档最长行宽度: {max_line_width}字符 (估算像素宽度: {estimated_content_width}px)")
    
    # 创建images目录
    images_output_dir = output_dir / "images"
    images_output_dir.mkdir(exist_ok=True)
    print(f"图片输出目录: {images_output_dir}")
    
    # 创建图片文件名到路径的映射
    image_mapping = {}
    image_sizes = {}  # 存储图片尺寸
    image_dir_path = Path(image_dir)
    
    # 检查图片目录是否存在
    if not os.path.exists(image_dir):
        print(f"错误: 图片目录不存在: {image_dir}")
        return
    
    # 处理图片：重命名文件（替换空格为下划线）并复制到输出目录
    rename_mapping = {}
    image_files = list(image_dir_path.glob('*.png'))
    print(f"在图片目录中找到 {len(image_files)} 个PNG文件")
    
    for img_file in image_files:
        # 获取图片尺寸
        try:
            with Image.open(img_file) as img:
                width, height = img.size
                image_sizes[img_file.stem] = (width, height)
                print(f"图片: {img_file.name}, 尺寸: {width}x{height}px")
        except Exception as e:
            print(f"无法读取图片尺寸 {img_file.name}: {e}")
            image_sizes[img_file.stem] = (0, 0)  # 设置默认尺寸
        
        # 处理文件名中的空格
        if ' ' in img_file.name:
            new_name = img_file.name.replace(' ', '_')
            dest_path = images_output_dir / new_name
            
            # 复制到输出目录
            if not dest_path.exists():
                shutil.copy2(img_file, dest_path)
                print(f"复制并重命名图片: {img_file.name} → {new_name}")
            
            rename_mapping[img_file.name] = new_name
            image_mapping[img_file.stem] = f"images/{new_name}"
        else:
            # 直接复制
            dest_path = images_output_dir / img_file.name
            if not dest_path.exists():
                shutil.copy2(img_file, dest_path)
                print(f"复制图片: {img_file.name}")
            
            image_mapping[img_file.stem] = f"images/{img_file.name}"
    
    # 定义正则表达式模式以匹配PlantUML代码块
    pattern = r'```\s*\n@startuml\s+(.*?)\n([\s\S]*?)@enduml\s*\n```'
    
    # 检查是否有PlantUML代码块
    puml_blocks = re.findall(pattern, content, re.DOTALL)
    print(f"在文档中找到 {len(puml_blocks)} 个PlantUML代码块")
    for i, (title, _) in enumerate(puml_blocks[:3], 1):
        print(f"  示例 {i}: {title.strip()}")
    
    # 替换PlantUML代码块为图片引用
    replaced_count = 0
    
    def replace_puml_block(match):
        nonlocal replaced_count
        diagram_title = match.group(1).strip()
        
        # 根据标题查找对应的图片
        for img_name, img_path in image_mapping.items():
            # 标准化标题和图片名进行比较
            if re.sub(r'\s+', ' ', diagram_title.lower()) == re.sub(r'\s+', ' ', img_name.lower()):
                # 获取图片尺寸
                img_width, img_height = image_sizes.get(img_name, (0, 0))
                
                replaced_count += 1
                
                # 如果图片宽度超过文档内容宽度，则调整为100%宽度
                if img_width > estimated_content_width:
                    print(f"替换PlantUML: {diagram_title} → {img_path} (调整宽度)")
                    return f'![{diagram_title}]({img_path}){{width=100%}}\n\n'
                else:
                    print(f"替换PlantUML: {diagram_title} → {img_path} (原始尺寸)")
                    return f'![{diagram_title}]({img_path})\n\n'
        
        # 如果找不到匹配的图片，保留原始代码块
        print(f"警告: 未找到匹配'{diagram_title}'的图片")
        return match.group(0)
    
    # 替换所有PlantUML代码块
    new_content = re.sub(pattern, replace_puml_block, content, flags=re.DOTALL)
    
    # 检查是否有替换成功
    if replaced_count == 0:
        print("警告: 没有替换任何PlantUML代码块。可能是因为:")
        print("  1. 正则表达式没有匹配到PlantUML代码块")
        print("  2. 找不到对应的图片文件")
    
    # 保存最终文件
    try:
        with open(output_file, 'w', encoding='utf-8') as file:
            file.write(new_content)
        print(f"\n完成! 替换了 {replaced_count} 个PlantUML代码块")
        print(f"已生成文件: {output_file}")
    except Exception as e:
        print(f"错误: 无法写入输出文件: {e}")

if __name__ == "__main__":
    # 处理命令行参数
    if len(sys.argv) > 1:
        markdown_file = sys.argv[1]
        image_dir = sys.argv[2] if len(sys.argv) > 2 else None
        output_file = sys.argv[3] if len(sys.argv) > 3 else None
        convert_puml_to_images(markdown_file, image_dir, output_file)
    else:
        # 无参数时使用默认值
        convert_puml_to_images() 