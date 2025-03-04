import re

def fix_markdown(markdown_file):
    """
    修复Markdown文件中的图片引用，删除指向build/images的引用，只保留指向build/image_water的引用
    
    参数:
    markdown_file (str): Markdown文件路径
    """
    print(f"正在处理文件: {markdown_file}")
    
    # 读取Markdown文件内容
    with open(markdown_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # 查找所有图片引用
    images_pattern = re.compile(r"<img src='\.\/build\/images\/.*?\.png'.*?\/>\s*\n\s*<img src='\.\/build\/image_water\/.*?\.png'.*?\/>\s*\n")
    matches = images_pattern.findall(content)
    
    if matches:
        print(f"找到 {len(matches)} 对重复的图片引用")
        
        # 创建备份文件
        backup_file = f"{markdown_file}.bak_fix"
        with open(backup_file, 'w', encoding='utf-8') as f:
            f.write(content)
        print(f"已创建备份文件: {backup_file}")
        
        # 对每对重复的图片引用，只保留指向build/image_water的引用
        for match in matches:
            # 提取指向build/image_water的引用行
            water_img_line = re.search(r"<img src='\.\/build\/image_water\/.*?\.png'.*?\/>\s*\n", match)
            if water_img_line:
                # 替换整个匹配为只保留指向build/image_water的引用行
                content = content.replace(match, water_img_line.group(0))
        
        # 写入更新后的内容
        with open(markdown_file, 'w', encoding='utf-8') as f:
            f.write(content)
        
        print(f"已成功修复 {markdown_file} 中的图片引用")
    else:
        print(f"未找到需要修复的图片引用")

def main():
    # Markdown文件路径
    markdown_file = "AUTOSAR_COM_Based_Transformer_详解.md"
    
    # 修复图片引用
    fix_markdown(markdown_file)

if __name__ == "__main__":
    main() 