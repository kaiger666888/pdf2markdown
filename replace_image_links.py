import re
import os

def replace_image_links(markdown_file, image_links_dict):
    """
    替换Markdown文件中的本地图片链接为CSDN链接
    
    参数:
    markdown_file (str): Markdown文件路径
    image_links_dict (dict): 图片名称到CSDN链接的映射字典
    """
    print(f"正在处理文件: {markdown_file}")
    
    # 读取Markdown文件内容
    with open(markdown_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    print(f"文件大小: {len(content)} 字节")
    
    # 替换图片链接
    replaced_count = 0
    for image_name, csdn_link in image_links_dict.items():
        # 匹配 <img src='./build/image_water/图片名.png' ... > 格式
        pattern = f"<img src='\\./build/image_water/{image_name}\\.png'"
        replacement = f"<img src='{csdn_link}'"
        
        print(f"查找模式: {pattern}")
        
        # 检查模式是否存在于内容中
        if re.search(pattern, content):
            print(f"找到匹配: {image_name}")
        else:
            print(f"未找到匹配: {image_name}")
        
        new_content, count = re.subn(pattern, replacement, content)
        if count > 0:
            content = new_content
            replaced_count += count
            print(f"替换了 {count} 处 {image_name} 的图片链接")
    
    # 创建备份文件
    backup_file = f"{markdown_file}.bak3"
    with open(backup_file, 'w', encoding='utf-8') as f:
        with open(markdown_file, 'r', encoding='utf-8') as original:
            f.write(original.read())
    print(f"已创建备份文件: {backup_file}")
    
    # 写入更新后的内容
    with open(markdown_file, 'w', encoding='utf-8') as f:
        f.write(content)
    
    print(f"已成功更新 {markdown_file} 中的图片链接，共替换了 {replaced_count} 处")

def main():
    # Markdown文件路径
    markdown_file = "AUTOSAR_COM_详解.md"
    
    # 图片名称到CSDN链接的映射
    image_links_dict = {
        'COM_Architecture': 'https://img-blog.csdnimg.cn/替换为实际链接',
        'COM_Interface_Definition': 'https://img-blog.csdnimg.cn/替换为实际链接',
        'COM_Configuration_Model': 'https://img-blog.csdnimg.cn/替换为实际链接',
        'COM_State_Machine': 'https://img-blog.csdnimg.cn/替换为实际链接',
        'COM_Interaction_Model': 'https://img-blog.csdnimg.cn/替换为实际链接',
        'COM_Signal_Processing': 'https://img-blog.csdnimg.cn/替换为实际链接',
        'COM_Error_Handling': 'https://img-blog.csdnimg.cn/替换为实际链接',
        'COM_Error_Handling_Activities': 'https://img-blog.csdnimg.cn/替换为实际链接',
        'COM_Timeout_Monitoring': 'https://img-blog.csdnimg.cn/替换为实际链接',
        'COM_Error_Notification': 'https://img-blog.csdnimg.cn/替换为实际链接',
        'COM_Sequence_Diagram': 'https://img-blog.csdnimg.cn/替换为实际链接'
    }
    
    # 替换图片链接
    replace_image_links(markdown_file, image_links_dict)

if __name__ == "__main__":
    main() 