import re

def remove_duplicate_images(markdown_file):
    """
    删除Markdown文件中重复的图片引用，只保留指向build/image_water目录的引用
    
    参数:
    markdown_file (str): Markdown文件路径
    """
    print(f"正在处理文件: {markdown_file}")
    
    # 读取Markdown文件内容
    with open(markdown_file, 'r', encoding='utf-8') as f:
        lines = f.readlines()
    
    # 查找并删除指向build/images目录的图片引用行
    new_lines = []
    removed_count = 0
    i = 0
    
    while i < len(lines):
        line = lines[i]
        # 检查当前行是否包含指向build/images的图片引用
        if "<img src='./build/images/" in line and i + 1 < len(lines):
            next_line = lines[i + 1]
            # 检查下一行是否包含指向build/image_water的相同图片引用
            if "<img src='./build/image_water/" in next_line:
                # 提取当前图片的名称
                current_match = re.search(r"<img src='\.\/build\/images\/(.*?)\.png'", line)
                next_match = re.search(r"<img src='\.\/build\/image_water\/(.*?)\.png'", next_line)
                
                if current_match and next_match and current_match.group(1) == next_match.group(1):
                    # 找到重复的图片引用，跳过当前行，保留下一行
                    removed_count += 1
                    i += 1  # 跳过当前行
                    new_lines.append(next_line)  # 添加下一行
                    i += 1  # 继续处理后面的行
                    continue
        
        new_lines.append(line)
        i += 1
    
    if removed_count > 0:
        # 创建备份文件
        backup_file = f"{markdown_file}.bak_remove_duplicates"
        with open(backup_file, 'w', encoding='utf-8') as f:
            f.writelines(lines)
        print(f"已创建备份文件: {backup_file}")
        
        # 写入更新后的内容
        with open(markdown_file, 'w', encoding='utf-8') as f:
            f.writelines(new_lines)
        
        print(f"已成功删除 {markdown_file} 中的重复图片引用，共删除了 {removed_count} 处")
    else:
        print(f"未找到需要删除的重复图片引用")

def main():
    # Markdown文件路径
    markdown_file = "AUTOSAR_COM_Based_Transformer_详解.md"
    
    # 删除重复的图片引用
    remove_duplicate_images(markdown_file)

if __name__ == "__main__":
    main() 