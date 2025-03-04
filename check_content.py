def check_content(markdown_file):
    """
    检查Markdown文件中的内容
    
    参数:
    markdown_file (str): Markdown文件路径
    """
    print(f"正在检查文件: {markdown_file}")
    
    # 读取Markdown文件内容
    with open(markdown_file, 'r', encoding='utf-8') as f:
        lines = f.readlines()
    
    # 检查每一行
    for i, line in enumerate(lines):
        if "image_water" in line:
            print(f"行 {i+1}: {line.strip()}")

def main():
    # Markdown文件路径
    markdown_file = "AUTOSAR_COM_Based_Transformer_详解.md"
    
    # 检查内容
    check_content(markdown_file)

if __name__ == "__main__":
    main() 