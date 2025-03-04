import re

def update_markdown_images(markdown_file):
    """
    更新Markdown文件中的图片引用，将build/images替换为build/image_water
    
    参数:
    markdown_file (str): Markdown文件路径
    """
    print(f"正在处理文件: {markdown_file}")
    
    # 读取Markdown文件内容
    with open(markdown_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # 替换图片引用
    pattern = r"<img src='\.\/build\/images\/(.*?)\.png'"
    replacement = r"<img src='./build/image_water/\1.png'"
    
    new_content, count = re.subn(pattern, replacement, content)
    
    if count > 0:
        # 创建备份文件
        backup_file = f"{markdown_file}.bak_images"
        with open(backup_file, 'w', encoding='utf-8') as f:
            f.write(content)
        print(f"已创建备份文件: {backup_file}")
        
        # 写入更新后的内容
        with open(markdown_file, 'w', encoding='utf-8') as f:
            f.write(new_content)
        
        print(f"已成功更新 {markdown_file} 中的图片引用，共替换了 {count} 处")
    else:
        print(f"未找到需要替换的图片引用")

def main():
    # Markdown文件路径
    markdown_file = "AUTOSAR_COM_Based_Transformer_详解.md"
    
    # 更新图片引用
    update_markdown_images(markdown_file)

if __name__ == "__main__":
    main() 