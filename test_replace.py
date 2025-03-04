import re
import os
import shutil

def test_replace():
    """
    测试替换效果，不实际修改原文件
    """
    # Markdown文件路径
    markdown_file = "AUTOSAR_COM_详解.md"
    test_file = "test_output.md"
    
    # 复制原文件
    shutil.copy2(markdown_file, test_file)
    
    # 测试用的图片链接字典
    image_links_dict = {
        'COM_Architecture': 'https://img-blog.csdnimg.cn/test_link_1',
        'COM_Interface_Definition': 'https://img-blog.csdnimg.cn/test_link_2',
    }
    
    # 读取测试文件内容
    with open(test_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # 替换图片链接
    for image_name, csdn_link in image_links_dict.items():
        # 匹配 <img src='./image_water/图片名.jpg' ... > 格式
        pattern = f"<img src='\\./image_water/{image_name}\\.jpg'"
        replacement = f"<img src='{csdn_link}'"
        content = re.sub(pattern, replacement, content)
    
    # 写入更新后的内容
    with open(test_file, 'w', encoding='utf-8') as f:
        f.write(content)
    
    print(f"测试替换已完成，请查看 {test_file} 文件")
    
    # 查找并打印替换的部分
    with open(test_file, 'r', encoding='utf-8') as f:
        test_content = f.read()
    
    for image_name, csdn_link in image_links_dict.items():
        if csdn_link in test_content:
            print(f"成功替换 {image_name} 的链接")
            # 找到替换后的行
            pattern = f"<img src='{csdn_link}'.*?>"
            matches = re.findall(pattern, test_content, re.DOTALL)
            for match in matches:
                print(f"  替换后: {match[:100]}...")
        else:
            print(f"未能替换 {image_name} 的链接")

if __name__ == "__main__":
    test_replace() 