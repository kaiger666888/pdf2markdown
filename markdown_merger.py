import os
import re
import shutil
from pathlib import Path
import argparse

def extract_number_from_filename(filename):
    """从文件名中提取数字以用于排序"""
    match = re.match(r'^(\d+)_', filename)
    if match:
        return int(match.group(1))
    return float('inf')  # 如果没有数字，放到最后

def read_file_content(file_path):
    """读取文件内容"""
    with open(file_path, 'r', encoding='utf-8') as file:
        return file.read()

def write_file_content(file_path, content):
    """写入文件内容"""
    with open(file_path, 'w', encoding='utf-8') as file:
        file.write(content)

def clean_heading(heading_text):
    """清理标题中的重复编号模式"""
    # 匹配类似"1.2.3 1.2.3 标题"的模式
    # 使用更精确的正则表达式匹配重复编号
    pattern = r'^(\d+(?:\.\d+)*)\s+\1\s+'
    match = re.match(pattern, heading_text)
    if match:
        # 只保留一个编号
        clean_text = match.group(1) + " " + heading_text[len(match.group(0)):]
        return clean_text
    return heading_text

def process_markdown_files(files):
    """预处理所有markdown文件：处理标题中的重复编号模式"""
    processed_contents = []
    
    for file_path in files:
        content = read_file_content(file_path)
        lines = content.split('\n')
        processed_lines = []
        
        for line in lines:
            # 检查是否是标题行
            heading_match = re.match(r'^(#{1,6})\s+(.*?)$', line)
            if heading_match:
                level = heading_match.group(1)  # 标题级别，如 "#", "##" 等
                text = heading_match.group(2)   # 标题文本
                
                # 处理标题中的重复编号模式
                clean_text = clean_heading(text)
                processed_lines.append(f"{level} {clean_text}")
            else:
                processed_lines.append(line)
        
        processed_contents.append('\n'.join(processed_lines))
    
    return processed_contents

def normalize_heading_levels(contents):
    """规范化所有文件的标题级别：确保最高级别标题是H1"""
    normalized_contents = []
    
    for content in contents:
        lines = content.split('\n')
        min_level = float('inf')
        
        # 找出当前文档中最高的标题级别
        for line in lines:
            heading_match = re.match(r'^(#{1,6})\s+', line)
            if heading_match:
                level = len(heading_match.group(1))
                min_level = min(min_level, level)
        
        # 如果没有找到标题，直接添加原内容
        if min_level == float('inf'):
            normalized_contents.append(content)
            continue
        
        # 计算需要调整的级别
        level_adjustment = 1 - min_level  # 确保最高级别是H1
        
        # 调整所有标题的级别
        normalized_lines = []
        for line in lines:
            heading_match = re.match(r'^(#{1,6})\s+(.*?)$', line)
            if heading_match and level_adjustment != 0:
                level = len(heading_match.group(1))
                new_level = max(1, level + level_adjustment)  # 确保级别至少为1
                normalized_lines.append('#' * new_level + ' ' + heading_match.group(2))
            else:
                normalized_lines.append(line)
        
        normalized_contents.append('\n'.join(normalized_lines))
    
    return normalized_contents

def add_sequential_numbering(content):
    """为所有标题添加连贯的章节编号"""
    lines = content.split('\n')
    numbered_lines = []
    
    # 用于跟踪不同级别标题的计数
    counters = [0, 0, 0, 0, 0, 0]  # 支持6级标题
    
    for line in lines:
        heading_match = re.match(r'^(#{1,6})\s+(.*?)$', line)
        if heading_match:
            level = len(heading_match.group(1))
            text = heading_match.group(2)
            
            # 移除所有可能的旧编号，避免混合编号
            if level <= 3:
                # 移除形如"1."、"1.1"或"1.1.1"的编号，以及重复编号
                text = re.sub(r'^\d+\.\s+\d+\.\s+', '', text)  # 移除"12. 13."格式
                text = re.sub(r'^\d+\.\s+', '', text)          # 移除单个编号"1."
                text = re.sub(r'^\d+\.\d+\.\d+\s+', '', text)  # 移除"1.1.1"格式
                text = re.sub(r'^\d+\.\d+\s+', '', text)       # 移除"1.1"格式
            
            # 更新当前级别的计数器
            counters[level-1] += 1
            
            # 重置所有更低级别的计数器
            for i in range(level, 6):
                counters[i] = 0
            
            # 生成新的章节编号
            if level == 1:
                number = f"{counters[0]}. "
            elif level == 2:
                number = f"{counters[0]}.{counters[1]} "
            elif level == 3:
                number = f"{counters[0]}.{counters[1]}.{counters[2]} "
            else:
                number = ""  # 对于4级及以上的标题不添加编号
            
            # 添加编号后的标题
            if level <= 3:  # 只为1-3级标题添加编号
                numbered_lines.append(f"{'#' * level} {number}{text}")
            else:
                numbered_lines.append(line)
        else:
            numbered_lines.append(line)
    
    return '\n'.join(numbered_lines)

def create_clean_anchor(text):
    """为锚点创建标准化的ID"""
    # 我们使用完全清理后的文本来创建锚点ID
    # 这确保了锚点ID的一致性
    
    # 首先移除所有编号
    clean_text = re.sub(r'^\d+\.\s+', '', text)
    clean_text = re.sub(r'^\d+\.\d+\s+', '', clean_text)
    clean_text = re.sub(r'^\d+\.\d+\.\d+\s+', '', clean_text)
    clean_text = re.sub(r'^\d+\.\s+\d+\.\s+', '', clean_text)
    
    # 转为小写
    anchor = clean_text.lower()
    # 将非字母数字字符替换为连字符
    anchor = re.sub(r'[^a-z0-9\s\-]', '', anchor)
    # 将空格替换为连字符
    anchor = re.sub(r'\s+', '-', anchor)
    # 移除多余的连字符
    anchor = re.sub(r'-+', '-', anchor)
    # 移除开头和结尾的连字符
    anchor = anchor.strip('-')
    
    return anchor

def generate_toc(content):
    """为文档生成目录"""
    lines = content.split('\n')
    toc_lines = ["# 目录\n"]
    
    # 预处理：收集所有标题及其原始ID
    headings = []
    for line in lines:
        heading_match = re.match(r'^(#{1,6})\s+(.*?)$', line)
        if heading_match:
            level = len(heading_match.group(1))
            title = heading_match.group(2)
            if level <= 4:  # 只收集1-4级标题
                # 提取原始标题的编号部分，用于构建正确的链接锚点
                match = re.match(r'^(\d+\.(?:\d+\.?)*)\s+(.*?)$', title)
                if match:
                    number = match.group(1)
                    heading_text = match.group(2)
                    headings.append((level, f"{number} {heading_text}", create_clean_anchor(heading_text)))
                else:
                    headings.append((level, title, create_clean_anchor(title)))
    
    # 生成目录
    for level, title, anchor in headings:
        indent = '  ' * (level - 1)
        toc_lines.append(f"{indent}- [{title}](#{anchor})")
    
    return '\n'.join(toc_lines) + "\n\n---\n\n"

def fix_image_paths(content, source_dir, output_dir):
    """修复文档中的图片路径"""
    image_pattern = r'!\[(.*?)\]\((.*?)\)'
    
    def replace_path(match):
        alt_text = match.group(1)
        image_path = match.group(2)
        
        # 不处理网络图片链接
        if image_path.startswith(('http://', 'https://')):
            return match.group(0)
        
        # 查找图片的可能位置
        images_dir = Path(source_dir).parent / 'images'
        possible_paths = [
            Path(source_dir) / image_path,
            images_dir / Path(image_path).name,
            Path(image_path)
        ]
        
        # 查找实际存在的图片位置
        found_path = None
        for path in possible_paths:
            if path.exists():
                found_path = path
                break
        
        if found_path:
            # 创建目标目录并复制图片
            target_dir = Path(output_dir) / 'images'
            os.makedirs(target_dir, exist_ok=True)
            
            try:
                target_path = target_dir / found_path.name
                shutil.copy2(found_path, target_path)
                print(f"已复制图片: {found_path.name}")
            except Exception as e:
                print(f"复制图片失败: {e}")
            
            # 返回新的图片引用
            return f"![{alt_text}](images/{found_path.name})"
        
        # 未找到图片则保持原状
        print(f"警告: 未找到图片 {image_path}")
        return match.group(0)
    
    return re.sub(image_pattern, replace_path, content)

def clean_title_numbers(markdown_text):
    """
    清理标题中的所有数字前缀，如 "1.2 标题" -> "标题"
    """
    # 匹配标题行（# 开头）中的数字和点的组合并删除
    # 例如：## 1.2.3 标题 -> ## 标题
    pattern = r'(#+)\s+(?:\d+\.)*\d+\.?\s+'
    return re.sub(pattern, r'\1 ', markdown_text)

def normalize_header_levels(markdown_text, base_level=1):
    """
    规范化标题级别，使顶级标题从指定的base_level开始
    """
    lines = markdown_text.split('\n')
    min_level = 6  # Markdown支持的最大标题级别是6
    
    # 首先找到文档中的最小标题级别（即#最少的标题）
    for line in lines:
        if line.startswith('#'):
            level = len(re.match(r'^(#+)', line).group(1))
            min_level = min(min_level, level)
    
    # 如果最小级别已经等于base_level，无需调整
    if min_level == base_level:
        return markdown_text
    
    # 计算需要调整的级别差
    level_diff = min_level - base_level
    
    # 调整所有标题的级别
    new_lines = []
    for line in lines:
        if line.startswith('#'):
            level = len(re.match(r'^(#+)', line).group(1))
            new_level = max(1, level - level_diff)  # 确保级别至少为1
            new_lines.append('#' * new_level + line[level:])
        else:
            new_lines.append(line)
    
    return '\n'.join(new_lines)

def add_section_numbers(markdown_text):
    """
    为标题添加章节编号，如 "## 标题" -> "## 1.1 标题"
    """
    lines = markdown_text.split('\n')
    section_counters = [0] * 6  # 支持6级标题
    result_lines = []
    
    for line in lines:
        # 检查是否是标题行
        header_match = re.match(r'^(#+)\s+(.*)', line)
        if header_match:
            level = len(header_match.group(1))
            title = header_match.group(2)
            
            # 重置当前级别后面的所有计数器
            for i in range(level, 6):
                section_counters[i] = 0
            
            # 增加当前级别的计数器
            section_counters[level-1] += 1
            
            # 构建章节编号
            section_number = '.'.join(str(section_counters[i]) for i in range(level))
            
            # 添加章节编号到标题
            result_lines.append(f"{header_match.group(1)} {section_number} {title}")
        else:
            result_lines.append(line)
    
    return '\n'.join(result_lines)

def update_image_paths(content, image_dir):
    """
    更新Markdown文件中的图片路径，将它们指向image_dir目录
    """
    def replace_path(match):
        alt_text = match.group(1)
        path = match.group(2)
        if not path.startswith(('http://', 'https://')):
            # 获取图片文件名
            img_filename = Path(path).name
            # 构建新路径
            new_path = f"{image_dir}/{img_filename}"
            return f"![{alt_text}]({new_path})"
        return match.group(0)
    
    image_pattern = r'!\[(.*?)\]\((.*?)\)'
    return re.sub(image_pattern, replace_path, content)

def merge_markdown_files():
    """合并markdown文件并处理"""
    parser = argparse.ArgumentParser(description='Markdown文件合并工具')
    parser.add_argument('-i', '--input_dir', type=str, help='输入Markdown文件目录路径')
    parser.add_argument('-o', '--output_file', type=str, help='输出合并后的Markdown文件路径')
    args = parser.parse_args()

    input_dir = args.input_dir if args.input_dir else 'markdown'
    output_file = args.output_file if args.output_file else 'merged.md'

    print("=== Markdown文件合并工具 ===")
    
    # 获取目录中所有markdown文件并按名称排序
    md_files = []
    for file in Path(input_dir).glob('*.md'):
        md_files.append(file)
    md_files.sort(key=lambda x: x.name)  # 按文件名排序
    
    if not md_files:
        print(f"错误: 在 {input_dir} 目录中没有找到任何markdown文件")
        return
    
    print(f"找到 {len(md_files)} 个Markdown文件")
    for i, file in enumerate(md_files, 1):
        print(f"  {i}. {file.name}")
    
    print("\n处理流程开始...")
    content_list = []
    image_pattern = r'!\[(.*?)\]\((.*?)\)'
    img_paths = set()
    
    for md_file in md_files:
        with open(md_file, 'r', encoding='utf-8') as f:
            content = f.read()
            
            # 提取图片路径
            for match in re.findall(image_pattern, content):
                img_path = match[1]
                if not img_path.startswith(('http://', 'https://')):
                    img_paths.add(img_path)
            
            content_list.append(content)
    
    # 合并处理
    print("步骤1: 清理标题中的所有数字前缀...")
    merged_content = '\n\n'.join(content_list)
    merged_content = clean_title_numbers(merged_content)
    
    print("步骤2: 规范化标题级别...")
    merged_content = normalize_header_levels(merged_content)
    
    print("步骤3: 合并所有文件内容...")
    
    print("步骤4: 添加连贯的章节编号...")
    merged_content = add_section_numbers(merged_content)
    
    print("步骤5: 处理图片引用路径...")
    image_dir = Path(output_file).parent / 'images'
    image_dir.mkdir(exist_ok=True)
    
    # 复制所有图片到输出目录
    for img_path in img_paths:
        if Path(img_path).exists():
            src_path = Path(img_path)
            # 保持相对结构，或者直接平铺到images目录
            dest_path = image_dir / src_path.name
            try:
                shutil.copy2(src_path, dest_path)
                print(f"已复制图片: {src_path.name}")
            except Exception as e:
                print(f"复制图片失败 {src_path}: {e}")
    
    # 替换图片路径
    merged_content = update_image_paths(merged_content, 'images')
    
    print("步骤6: 生成文档目录...")
    toc = generate_toc(merged_content)
    merged_content = f"{toc}\n\n---\n\n{merged_content}"
    
    print("步骤7: 写入最终文件...")
    output_path = Path(output_file)
    output_dir = output_path.parent
    if not output_dir.exists():
        output_dir.mkdir(parents=True, exist_ok=True)
    
    # 写入合并后的内容到最终文件
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write(merged_content)
    
    print("步骤8: 复制图片资源...")
    
    # 可选：创建一个带有嵌入图片的版本
    with_images_file = output_dir / 'final_markdown.md'
    with open(with_images_file, 'w', encoding='utf-8') as f:
        f.write(merged_content)
    
    print("\n合并完成! 输出文件: " + str(with_images_file))
    
    print(f"文件已成功合并至: {with_images_file}")
    print("处理成功!")

if __name__ == "__main__":
    merge_markdown_files() 