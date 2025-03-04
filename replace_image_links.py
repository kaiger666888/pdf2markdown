import re
import os

def replace_image_links(markdown_file, image_links_dict):
    """
    替换Markdown文件中的本地图片链接为CSDN图片链接
    
    参数:
    markdown_file (str): Markdown文件路径
    image_links_dict (dict): 图片名称到CSDN链接的映射字典
    """
    # 读取Markdown文件内容
    with open(markdown_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # 替换图片链接
    replaced_count = 0
    for image_name, csdn_link in image_links_dict.items():
        # 匹配 <img src='./image_water/图片名.jpg' ... > 格式
        pattern = f"<img src='\\./image_water/{image_name}\\.jpg'"
        replacement = f"<img src='{csdn_link}'"
        new_content, count = re.subn(pattern, replacement, content)
        if count > 0:
            content = new_content
            replaced_count += count
            print(f"替换了 {count} 处 {image_name} 的图片链接")
    
    # 创建备份文件
    backup_file = f"{markdown_file}.bak"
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
    
    # 图片名称到CSDN链接的映射字典
    # 格式: '图片名称（不含扩展名）': 'CSDN图片链接'
    image_links_dict = {
        # 请在上传图片后填写这里
        # 例如: 'COM_Architecture': 'https://img-blog.csdnimg.cn/xxx.jpg',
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
        'COM_Sequence_Diagram': 'https://img-blog.csdnimg.cn/替换为实际链接',
    }
    
    # 检查是否有图片链接需要替换
    if not image_links_dict:
        print("请先上传图片到CSDN并填写image_links_dict字典")
        return
    
    # 检查是否所有链接都已更新
    all_updated = True
    for image_name, link in image_links_dict.items():
        if link == 'https://img-blog.csdnimg.cn/替换为实际链接':
            print(f"警告: 图片 '{image_name}' 的链接尚未更新")
            all_updated = False
    
    if not all_updated:
        user_input = input("有图片链接尚未更新，是否继续？(y/n): ")
        if user_input.lower() != 'y':
            print("操作已取消")
            return
    
    # 替换图片链接
    replace_image_links(markdown_file, image_links_dict)

if __name__ == "__main__":
    main() 