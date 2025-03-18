import os
import re
import shutil
from pathlib import Path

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

def merge_markdown_files():
    """合并markdown文件并处理"""
    # 配置参数
    source_dir = './build/preMarkdown'
    output_dir = './build/finalMarkdown'  # 修改为finalMarkdown目录
    output_name = 'final_markdown'
    
    # 创建输出目录
    os.makedirs(output_dir, exist_ok=True)
    
    # 获取并排序所有markdown文件
    md_files = sorted(
        [f for f in Path(source_dir).glob('*.md') if f.is_file()],
        key=lambda f: extract_number_from_filename(f.name)
    )
    
    if not md_files:
        print(f"错误: 在 {source_dir} 中未找到Markdown文件")
        return None
    
    print(f"找到 {len(md_files)} 个Markdown文件")
    for i, file in enumerate(md_files):
        print(f"  {i+1}. {file.name}")
    
    # 处理流程
    print("\n处理流程开始...")
    
    # 步骤1: 彻底清理标题中的数字前缀
    print("步骤1: 清理标题中的所有数字前缀...")
    cleaned_contents = process_markdown_files(md_files)
    
    # 步骤2: 规范化标题级别
    print("步骤2: 规范化标题级别...")
    normalized_contents = normalize_heading_levels(cleaned_contents)
    
    # 步骤3: 合并所有内容
    print("步骤3: 合并所有文件内容...")
    merged_content = '\n\n'.join(normalized_contents)
    
    # 步骤4: 添加连贯的章节编号
    print("步骤4: 添加连贯的章节编号...")
    numbered_content = add_sequential_numbering(merged_content)
    
    # 步骤5: 修复图片路径
    print("步骤5: 处理图片引用路径...")
    fixed_content = fix_image_paths(numbered_content, source_dir, output_dir)
    
    # 步骤6: 生成目录
    print("步骤6: 生成文档目录...")
    toc = generate_toc(fixed_content)
    
    # 步骤7: 组合最终内容并写入文件
    print("步骤7: 写入最终文件...")
    final_content = toc + fixed_content
    output_file = Path(output_dir) / f"{output_name}.md"  # 直接在output_dir中创建文件
    write_file_content(output_file, final_content)
    
    # 步骤8: 复制图片资源
    print("步骤8: 复制图片资源...")
    images_dir = Path(source_dir).parent / 'images'
    if images_dir.exists() and images_dir.is_dir():
        target_images_dir = Path(output_dir) / 'images'  # 图片也放在finalMarkdown/images中
        os.makedirs(target_images_dir, exist_ok=True)
        
        for img_file in images_dir.glob('*'):
            if img_file.is_file():
                try:
                    target_path = target_images_dir / img_file.name
                    if not target_path.exists():
                        shutil.copy2(img_file, target_path)
                except Exception as e:
                    print(f"复制图片失败 {img_file.name}: {e}")
    
    print(f"\n合并完成! 输出文件: {output_file}")
    return str(output_file)

if __name__ == "__main__":
    print("=== Markdown文件合并工具 ===")
    result = merge_markdown_files()
    if result:
        print(f"文件已成功合并至: {result}")
        print("处理成功!")
    else:
        print("处理失败!") 