import os
import sys
import re
from pathlib import Path
from markdown_pdf import MarkdownPdf, Section

def convert_md_to_pdf(input_dir, output_dir, image_dir=None):
    """
    将指定目录中的所有Markdown文件转换为PDF文件
    
    Args:
        input_dir: 输入目录路径，包含Markdown文件
        output_dir: 输出目录路径，用于保存PDF文件
        image_dir: 图片目录路径，包含Markdown中引用的图片
    """
    # 确保输出目录存在
    os.makedirs(output_dir, exist_ok=True)
    
    # 获取所有markdown文件
    md_files = list(Path(input_dir).glob('*.md'))
    
    if not md_files:
        print(f"在 {input_dir} 中没有找到Markdown文件")
        return
    
    print(f"找到 {len(md_files)} 个Markdown文件，开始转换...")
    
    # 获取图片文件列表
    image_files = []
    if image_dir and os.path.exists(image_dir):
        image_files = [f.name.lower() for f in Path(image_dir).glob('*.*') if f.suffix.lower() in ['.png', '.jpg', '.jpeg', '.gif', '.svg']]
        print(f"找到 {len(image_files)} 个图片文件")
    
    # 遍历所有markdown文件并转换
    for md_file in md_files:
        try:
            # 读取markdown文件内容
            with open(md_file, 'r', encoding='utf-8') as f:
                markdown_content = f.read()
            
            # 如果提供了图片目录，处理图片路径
            if image_dir:
                # 替换Markdown中的图片路径
                markdown_content = process_image_paths(markdown_content, image_dir, image_files)
            
            # 创建PDF对象
            pdf = MarkdownPdf()
            
            # 设置PDF元数据
            pdf.meta["title"] = md_file.stem
            
            # 添加内容 - 分段处理大文件以避免内存问题
            try:
                # 尝试直接添加整个内容
                pdf.add_section(Section(markdown_content))
            except Exception as e:
                if "malloc" in str(e):
                    print(f"文件 {md_file.name} 太大，尝试分段处理...")
                    # 按段落分割内容
                    paragraphs = re.split(r'\n\s*\n', markdown_content)
                    
                    # 每次处理一部分段落
                    chunk_size = 10  # 每次处理10个段落
                    for i in range(0, len(paragraphs), chunk_size):
                        chunk = '\n\n'.join(paragraphs[i:i+chunk_size])
                        pdf.add_section(Section(chunk))
                        print(f"处理 {md_file.name} 的段落 {i+1}-{min(i+chunk_size, len(paragraphs))}/{len(paragraphs)}")
                else:
                    raise e
            
            # 输出文件路径
            output_file = os.path.join(output_dir, f"{md_file.stem}.pdf")
            
            # 保存PDF
            pdf.save(output_file)
            
            print(f"已转换: {md_file.name} -> {os.path.basename(output_file)}")
            
        except Exception as e:
            print(f"转换 {md_file.name} 时出错: {str(e)}")
    
    print("转换完成！")

def process_image_paths(markdown_content, image_dir, image_files):
    """
    处理Markdown内容中的图片路径，确保它们指向正确的位置
    
    Args:
        markdown_content: Markdown文本内容
        image_dir: 图片目录路径
        image_files: 图片目录中的文件名列表
    
    Returns:
        处理后的Markdown内容
    """
    # 图片正则表达式模式
    # 匹配 ![alt text](image.png) 或 <img src="image.png">
    img_pattern = r'!\[(.*?)\]\((.*?)\)|<img\s+src=[\'"]([^\'"]+)[\'"]'
    
    def replace_image_path(match):
        if match.group(2):  # Markdown 格式 ![alt](path)
            alt_text = match.group(1)
            img_path = match.group(2)
            
            # 获取图片文件名
            img_filename = os.path.basename(img_path)
            
            # 检查图片是否存在（不区分大小写）
            img_exists = img_filename.lower() in image_files
            
            if img_exists:
                # 找到实际的文件名（保持原始大小写）
                for img_file in os.listdir(image_dir):
                    if img_file.lower() == img_filename.lower():
                        # 构建新的图片路径
                        new_img_path = os.path.join(image_dir, img_file)
                        return f'![{alt_text}]({new_img_path})'
            else:
                # 检查是否是Base64编码的图片
                if len(img_filename) > 30 and '.' not in img_filename:
                    # 可能是Base64编码，跳过警告
                    return match.group(0)
                else:
                    print(f"警告: 图片不存在: {img_filename}")
                    return match.group(0)  # 保持原样
        
        elif match.group(3):  # HTML 格式 <img src="path">
            img_path = match.group(3)
            
            # 获取图片文件名
            img_filename = os.path.basename(img_path)
            
            # 检查图片是否存在（不区分大小写）
            img_exists = img_filename.lower() in image_files
            
            if img_exists:
                # 找到实际的文件名（保持原始大小写）
                for img_file in os.listdir(image_dir):
                    if img_file.lower() == img_filename.lower():
                        # 构建新的图片路径
                        new_img_path = os.path.join(image_dir, img_file)
                        return f'<img src="{new_img_path}"'
            else:
                # 检查是否是Base64编码的图片
                if len(img_filename) > 30 and '.' not in img_filename:
                    # 可能是Base64编码，跳过警告
                    return match.group(0)
                else:
                    print(f"警告: 图片不存在: {img_filename}")
                    return match.group(0)  # 保持原样
        
        return match.group(0)  # 默认保持原样
    
    # 替换所有图片路径
    return re.sub(img_pattern, replace_image_path, markdown_content)

if __name__ == "__main__":
    # 默认目录
    input_directory = "preMarkdown/sourceMarkdown"
    output_directory = "preMarkdown/output/pdf"
    image_directory = "preMarkdown/sourceWaterImage"
    
    # 如果命令行提供了参数，则使用命令行参数
    if len(sys.argv) > 1:
        input_directory = sys.argv[1]
    if len(sys.argv) > 2:
        output_directory = sys.argv[2]
    if len(sys.argv) > 3:
        image_directory = sys.argv[3]
    
    # 执行转换
    convert_md_to_pdf(input_directory, output_directory, image_directory)