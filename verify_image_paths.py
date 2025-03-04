import re
import os

def verify_image_paths(markdown_file):
    """
    验证Markdown文件中的图片引用是否指向存在的文件
    
    参数:
    markdown_file (str): Markdown文件路径
    """
    print(f"正在验证文件: {markdown_file}")
    
    # 读取Markdown文件内容
    with open(markdown_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # 匹配所有图片引用
    pattern = r"<img src='(\.\/build\/image_water\/.*?\.(png|jpg))'"
    matches = re.findall(pattern, content)
    
    if not matches:
        print("未找到任何图片引用！")
        return
    
    print(f"找到 {len(matches)} 个图片引用")
    
    # 验证每个图片路径
    all_valid = True
    for match in matches:
        img_path = match[0]
        # 将相对路径转换为绝对路径
        abs_path = os.path.abspath(img_path)
        
        # 检查文件是否存在
        if os.path.exists(abs_path):
            print(f"✓ 图片存在: {img_path}")
        else:
            print(f"✗ 图片不存在: {img_path}")
            all_valid = False
    
    if all_valid:
        print("\n所有图片引用都有效！✓")
    else:
        print("\n存在无效的图片引用！✗")

def main():
    # Markdown文件路径
    markdown_file = "AUTOSAR_COM_详解.md"
    
    # 验证图片路径
    verify_image_paths(markdown_file)

if __name__ == "__main__":
    main() 