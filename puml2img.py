import os
import re
import sys
import argparse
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
    
    # 定义正则表达式模式以匹配PlantUML代码块，改进后更加灵活
    pattern = r'```(?:plantuml)?\s*\n@startuml(?:\s+(\w+))?\n([\s\S]*?)@enduml\s*\n```'
    
    # 添加更多调试信息
    print(f"使用正则模式: {pattern}")
    
    # 检查是否有PlantUML代码块
    puml_blocks = re.findall(pattern, content, re.DOTALL)
    print(f"在文档中找到 {len(puml_blocks)} 个PlantUML代码块")
    for i, (title, _) in enumerate(puml_blocks[:3], 1):
        print(f"  示例 {i}: {title if title else '未命名'}")
    
    # 替换PlantUML代码块为图片引用
    replaced_count = 0
    
    def replace_puml_block(match):
        nonlocal replaced_count
        # 获取标题，如果没有则提取代码中的标题行
        diagram_name = match.group(1)
        diagram_code = match.group(2)
        
        # 如果第一组匹配为空，尝试从代码中提取标题
        if not diagram_name or diagram_name.strip() == "":
            # 尝试从代码中找到title命令
            title_match = re.search(r'title\s+(.*?)\n', diagram_code)
            if title_match:
                diagram_name = title_match.group(1).strip()
            else:
                # 否则尝试使用文件标识符
                file_match = re.search(r'@startuml\s+(\w+)', match.group(0))
                if file_match and file_match.group(1):
                    diagram_name = file_match.group(1).strip()
        
        # 如果仍然没有找到名称，尝试找回完整的文件名
        if not diagram_name:
            # 看看是不是DIO_Driver类型
            dio_match = re.search(r'DIO_Driver_(\w+)', diagram_code)
            if dio_match:
                diagram_name = f"DIO_Driver_{dio_match.group(1)}"
        
        # 如果还是没名字，使用默认值
        if not diagram_name:
            diagram_name = "Untitled_Diagram"
            
        print(f"找到图表: {diagram_name}")
        
        # 根据名称查找对应的图片
        for img_name, img_path in image_mapping.items():
            if img_name.lower() == diagram_name.lower():
                # 精确匹配
                img_width, img_height = image_sizes.get(img_name, (0, 0))
                replaced_count += 1
                print(f"精确匹配 - 替换PlantUML: {diagram_name} → {img_path}")
                if img_width > estimated_content_width:
                    return f'![{diagram_name}]({img_path}){{width=100%}}\n\n'
                else:
                    return f'![{diagram_name}]({img_path})\n\n'
            elif diagram_name.lower() in img_name.lower() or img_name.lower() in diagram_name.lower():
                # 部分匹配
                img_width, img_height = image_sizes.get(img_name, (0, 0))
                replaced_count += 1
                print(f"部分匹配 - 替换PlantUML: {diagram_name} → {img_path}")
                if img_width > estimated_content_width:
                    return f'![{diagram_name}]({img_path}){{width=100%}}\n\n'
                else:
                    return f'![{diagram_name}]({img_path})\n\n'
        
        # 直接尝试替换所有可能的DIO Driver图片，因为我们知道只有几个图片
        for img_name, img_path in image_mapping.items():
            if "DIO_Driver" in img_name:
                if "Architecture" in img_name and ("Architecture" in diagram_code or "架构" in diagram_code):
                    img_width, img_height = image_sizes.get(img_name, (0, 0))
                    replaced_count += 1
                    print(f"关键词匹配(Architecture) - 替换PlantUML → {img_path}")
                    if img_width > estimated_content_width:
                        return f'![AUTOSAR DIO Driver - 架构图]({img_path}){{width=100%}}\n\n'
                    else:
                        return f'![AUTOSAR DIO Driver - 架构图]({img_path})\n\n'
                elif "Components" in img_name and ("Component" in diagram_code or "组件" in diagram_code):
                    img_width, img_height = image_sizes.get(img_name, (0, 0))
                    replaced_count += 1
                    print(f"关键词匹配(Components) - 替换PlantUML → {img_path}")
                    if img_width > estimated_content_width:
                        return f'![AUTOSAR DIO Driver - 组件图]({img_path}){{width=100%}}\n\n'
                    else:
                        return f'![AUTOSAR DIO Driver - 组件图]({img_path})\n\n'
                elif "Sequence" in img_name and ("Sequence" in diagram_code or "序列" in diagram_code):
                    img_width, img_height = image_sizes.get(img_name, (0, 0))
                    replaced_count += 1
                    print(f"关键词匹配(Sequence) - 替换PlantUML → {img_path}")
                    if img_width > estimated_content_width:
                        return f'![AUTOSAR DIO Driver - 序列图]({img_path}){{width=100%}}\n\n'
                    else:
                        return f'![AUTOSAR DIO Driver - 序列图]({img_path})\n\n'
                elif "Class" in img_name and ("Class" in diagram_code or "类" in diagram_code):
                    img_width, img_height = image_sizes.get(img_name, (0, 0))
                    replaced_count += 1
                    print(f"关键词匹配(Class) - 替换PlantUML → {img_path}")
                    if img_width > estimated_content_width:
                        return f'![AUTOSAR DIO Driver - 类图]({img_path}){{width=100%}}\n\n'
                    else:
                        return f'![AUTOSAR DIO Driver - 类图]({img_path})\n\n'
        
        # 如果找不到匹配的图片，保留原始代码块
        print(f"警告: 未找到匹配'{diagram_name}'的图片")
        return match.group(0)
    
    # 替换所有PlantUML代码块
    new_content = re.sub(pattern, replace_puml_block, content, flags=re.DOTALL)
    
    # 检查是否有替换成功
    if replaced_count == 0:
        print("警告: 没有替换任何PlantUML代码块。可能是因为:")
        print("  1. 正则表达式没有匹配到PlantUML代码块")
        print("  2. 找不到对应的图片文件")
        
        # 直接添加所有图片，作为备选方案
        print("尝试直接将所有图片添加到文档末尾...")
        image_section = "\n\n## 附录：DIO Driver相关图表\n\n"
        for img_name, img_path in image_mapping.items():
            image_section += f"### {img_name}\n\n![{img_name}]({img_path})\n\n"
        
        new_content += image_section
        replaced_count = len(image_mapping)
    
    # 保存最终文件
    try:
        with open(output_file, 'w', encoding='utf-8') as file:
            file.write(new_content)
        print(f"\n完成! 替换了 {replaced_count} 个PlantUML代码块或添加了{replaced_count}张图片")
        print(f"已生成文件: {output_file}")
    except Exception as e:
        print(f"错误: 无法写入输出文件: {e}")

def main():
    # 使用argparse处理命令行参数
    parser = argparse.ArgumentParser(description='将Markdown中的PlantUML代码转换为图片引用')
    parser.add_argument('-i', '--input', help='输入Markdown文件路径', required=True)
    parser.add_argument('-img', '--image-dir', help='图片目录路径', required=True)
    parser.add_argument('-o', '--output', help='输出Markdown文件路径', required=True)
    
    args = parser.parse_args()
    
    # 调用转换函数
    convert_puml_to_images(args.input, args.image_dir, args.output)

if __name__ == "__main__":
    main() 