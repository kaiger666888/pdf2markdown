import re
import os

def update_csdn_links(markdown_file, links_dict):
    """
    更新Markdown文件中的CSDN图片链接
    
    参数:
    markdown_file (str): Markdown文件路径
    links_dict (dict): 图片名称到实际CSDN链接的映射字典
    """
    print(f"正在处理文件: {markdown_file}")
    
    # 读取Markdown文件内容
    with open(markdown_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # 替换图片链接
    replaced_count = 0
    for image_name, actual_link in links_dict.items():
        # 匹配 <img src='https://img-blog.csdnimg.cn/替换为实际链接' ... > 格式
        pattern = f"<img src='https://img-blog.csdnimg.cn/替换为实际链接' alt='AUTOSAR COM模块{image_name}'"
        replacement = f"<img src='{actual_link}' alt='AUTOSAR COM模块{image_name}'"
        
        new_content, count = re.subn(pattern, replacement, content)
        if count > 0:
            content = new_content
            replaced_count += count
            print(f"替换了 {count} 处 {image_name} 的CSDN链接")
    
    # 创建备份文件
    backup_file = f"{markdown_file}.bak4"
    with open(backup_file, 'w', encoding='utf-8') as f:
        with open(markdown_file, 'r', encoding='utf-8') as original:
            f.write(original.read())
    print(f"已创建备份文件: {backup_file}")
    
    # 写入更新后的内容
    with open(markdown_file, 'w', encoding='utf-8') as f:
        f.write(content)
    
    print(f"已成功更新 {markdown_file} 中的CSDN链接，共替换了 {replaced_count} 处")

def main():
    # Markdown文件路径
    markdown_file = "AUTOSAR_COM_详解.md"
    
    # 图片名称到实际CSDN链接的映射
    # 请将下面的链接替换为实际上传到CSDN后获得的链接
    links_dict = {
        '架构': 'https://img-blog.csdnimg.cn/实际链接1',
        '接口定义': 'https://img-blog.csdnimg.cn/实际链接2',
        '配置模型': 'https://img-blog.csdnimg.cn/实际链接3',
        '状态机': 'https://img-blog.csdnimg.cn/实际链接4',
        '交互模型': 'https://img-blog.csdnimg.cn/实际链接5',
        '信号处理流程': 'https://img-blog.csdnimg.cn/实际链接6',
        '错误处理机制': 'https://img-blog.csdnimg.cn/实际链接7',
        '错误检测流程': 'https://img-blog.csdnimg.cn/实际链接8',
        '超时监控流程': 'https://img-blog.csdnimg.cn/实际链接9',
        '错误通知流程': 'https://img-blog.csdnimg.cn/实际链接10',
        '典型操作序列': 'https://img-blog.csdnimg.cn/实际链接11'
    }
    
    # 更新CSDN链接
    update_csdn_links(markdown_file, links_dict)

if __name__ == "__main__":
    main() 