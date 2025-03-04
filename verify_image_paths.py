import re
import os

def verify_image_paths(markdown_file):
    """
    验证Markdown文件中的图片引用是否都指向build/image_water目录，并且文件存在
    
    参数:
    markdown_file (str): Markdown文件路径
    """
    print(f"正在验证文件: {markdown_file}")
    
    # 检查文件是否存在
    if not os.path.exists(markdown_file):
        print(f"错误: 文件 {markdown_file} 不存在")
        return
    
    # 读取Markdown文件内容
    try:
        with open(markdown_file, 'r', encoding='utf-8') as f:
            content = f.read()
        print(f"成功读取文件，内容长度: {len(content)} 字节")
    except Exception as e:
        print(f"读取文件时出错: {e}")
        return
    
    # 查找所有图片引用，使用精确的正则表达式
    pattern = r"<img src='\.\/build\/image_water\/(.*?)\.png'"
    matches = re.findall(pattern, content)
    
    if matches:
        print(f"找到 {len(matches)} 个图片引用:")
        
        # 验证每个图片引用
        all_valid = True
        for image_name in matches:
            image_path = f"./build/image_water/{image_name}.png"
            # 将相对路径转换为绝对路径
            abs_path = os.path.abspath(image_path.replace('./', ''))
            
            # 检查文件是否存在
            if os.path.exists(abs_path):
                print(f"✓ 图片存在: {image_path}")
            else:
                print(f"✗ 图片不存在: {image_path}")
                all_valid = False
        
        if all_valid:
            print("所有图片引用都有效")
        else:
            print("存在无效的图片引用")
    else:
        print("未找到图片引用，尝试使用不同的正则表达式")
        
        # 尝试使用更宽松的正则表达式
        pattern2 = r"<img src=['\"].*?image_water.*?['\"]"
        matches2 = re.findall(pattern2, content)
        if matches2:
            print(f"使用宽松的正则表达式找到 {len(matches2)} 个图片引用:")
            for i, match in enumerate(matches2[:5]):  # 只显示前5个
                print(f"  {i+1}. {match}")
            if len(matches2) > 5:
                print(f"  ... 还有 {len(matches2) - 5} 个")
        else:
            print("使用宽松的正则表达式也未找到图片引用")
            
            # 检查内容中是否包含关键字
            if "image_water" in content:
                print("内容中包含 'image_water' 关键字")
            else:
                print("内容中不包含 'image_water' 关键字")

def main():
    # Markdown文件路径
    markdown_file = "AUTOSAR_COM_Based_Transformer_详解.md"
    
    # 验证图片引用
    verify_image_paths(markdown_file)

if __name__ == "__main__":
    main() 