import re
import os

def update_image_paths(markdown_file):
    """
    更新Markdown文件中的图片路径，将./image_water/改为./build/image_water/
    
    参数:
    markdown_file (str): Markdown文件路径
    """
    print(f"正在处理文件: {markdown_file}")
    
    # 读取Markdown文件内容
    with open(markdown_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # 替换图片路径
    pattern = r"<img src='\.\/image_water\/(.*?)'"
    replacement = r"<img src='./build/image_water/\1'"
    
    new_content, count = re.subn(pattern, replacement, content)
    
    if count > 0:
        # 创建备份文件
        backup_file = f"{markdown_file}.bak_paths"
        with open(backup_file, 'w', encoding='utf-8') as f:
            with open(markdown_file, 'r', encoding='utf-8') as original:
                f.write(original.read())
        print(f"已创建备份文件: {backup_file}")
        
        # 写入更新后的内容
        with open(markdown_file, 'w', encoding='utf-8') as f:
            f.write(new_content)
        
        print(f"已成功更新 {markdown_file} 中的图片路径，共替换了 {count} 处")
    else:
        print(f"未找到需要替换的图片路径")

def main():
    # Markdown文件路径
    markdown_file = "AUTOSAR_COM_详解.md"
    
    # 更新图片路径
    update_image_paths(markdown_file)

if __name__ == "__main__":
    main() 