import re

def list_images_in_markdown(markdown_file):
    """
    列出Markdown文件中引用的所有图片
    
    参数:
    markdown_file (str): Markdown文件路径
    
    返回:
    list: 图片名称列表（不含扩展名）
    """
    # 读取Markdown文件内容
    with open(markdown_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # 匹配 <img src='./image_water/图片名.jpg' ... > 格式
    pattern = r"<img src='\.\/image_water\/(.*?)\.jpg'"
    image_names = re.findall(pattern, content)
    
    # 去重
    unique_images = list(dict.fromkeys(image_names))
    
    return unique_images

def main():
    # Markdown文件路径
    markdown_file = "AUTOSAR_COM_详解.md"
    
    # 获取图片名称列表
    image_names = list_images_in_markdown(markdown_file)
    
    # 打印图片名称列表
    print(f"在 {markdown_file} 中引用的图片：")
    for i, name in enumerate(image_names, 1):
        print(f"{i}. {name}")
    
    # 生成image_links_dict模板
    print("\n将以下代码复制到replace_image_links.py中的image_links_dict：")
    print("image_links_dict = {")
    for name in image_names:
        print(f"    '{name}': 'https://img-blog.csdnimg.cn/替换为实际链接',")
    print("}")

if __name__ == "__main__":
    main() 