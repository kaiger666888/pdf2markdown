#!/usr/bin/env python
# -*- coding: utf-8 -*-

import os
import re
import base64
from pathlib import Path

def convert_images_to_base64(markdown_file, image_dir):
    """
    将markdown文件中的图片引用替换为Base64格式
    
    Args:
        markdown_file: markdown文件路径
        image_dir: 图片目录路径
    """
    # 检查文件是否存在
    if not os.path.exists(markdown_file):
        print(f"错误: Markdown文件不存在: {markdown_file}")
        return False
    
    if not os.path.exists(image_dir):
        print(f"错误: 图片目录不存在: {image_dir}")
        return False
    
    # 读取markdown文件内容
    with open(markdown_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # 查找所有图片引用
    img_pattern = r'<img src=\'\.\.\/images\/([^\']+)\' alt=\'([^\']+)\' style=\'([^\']+)\' \/>'
    matches = re.findall(img_pattern, content)
    
    print(f"找到 {len(matches)} 个图片引用")
    
    # 逐个处理图片引用
    processed_count = 0
    for match in matches:
        img_file_name, img_alt, img_style = match
        
        # 构建水印图片路径
        water_img_path = os.path.join(image_dir, img_file_name)
        
        if os.path.exists(water_img_path):
            print(f"处理图片: {img_file_name}")
            
            try:
                # 读取图片文件并转换为Base64
                with open(water_img_path, 'rb') as img_file:
                    img_data = img_file.read()
                    img_base64 = base64.b64encode(img_data).decode('utf-8')
                
                # 获取图片MIME类型
                img_ext = os.path.splitext(img_file_name)[1].lower()
                mime_type = {
                    '.png': 'image/png',
                    '.jpg': 'image/jpeg',
                    '.jpeg': 'image/jpeg',
                    '.gif': 'image/gif'
                }.get(img_ext, 'image/png')
                
                # 创建Base64图片引用
                base64_img = f"<img src='data:{mime_type};base64,{img_base64}' alt='{img_alt}' style='{img_style}' />"
                
                # 替换原始图片引用
                original_img = f"<img src='../images/{img_file_name}' alt='{img_alt}' style='{img_style}' />"
                content = content.replace(original_img, base64_img)
                processed_count += 1
            except Exception as e:
                print(f"错误: 处理图片时出错: {str(e)}")
        else:
            print(f"警告: 图片文件不存在: {water_img_path}")
    
    # 保存更新后的内容
    try:
        with open(markdown_file, 'w', encoding='utf-8') as f:
            f.write(content)
        
        print(f"\nMarkdown文件已更新: {markdown_file}")
        print(f"成功处理 {processed_count} 个图片引用")
        return True
    except Exception as e:
        print(f"错误: 保存文件时出错: {str(e)}")
        return False

if __name__ == "__main__":
    markdown_file = "build/AUTOSAR_ComXf_Explanation.md"
    image_dir = "build/image_water"
    convert_images_to_base64(markdown_file, image_dir) 