#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
PlantUML 修复脚本
按照 PlantUML_Repair.md 的要求优化 .puml 文件
"""

import os
import re
import glob
from pathlib import Path

def optimize_plantuml_content(content):
    """
    优化 PlantUML 内容，确保关系线和标签清晰不重叠
    """
    lines = content.split('\n')
    optimized_lines = []
    
    # 检查是否已有 skinparam 设置
    has_skinparam = any('skinparam' in line for line in lines)
    
    # 处理每一行
    for i, line in enumerate(lines):
        # 在 @startuml 后添加全局样式设置
        if line.strip() == '@startuml' and not has_skinparam:
            optimized_lines.append(line)
            optimized_lines.extend([
                '!pragma encoding utf8',
                '',
                'skinparam linetype ortho',
                'skinparam nodesep 0.5',
                'skinparam ranksep 0.8',
                'skinparam defaultFontSize 12',
                'skinparam defaultFontName Arial',
                'skinparam arrowFontSize 10',
                'skinparam noteFontSize 10',
                'skinparam roundcorner 5',
                'skinparam shadowing false',
                'skinparam backgroundColor white',
                'skinparam defaultTextAlignment center',
                'skinparam maxMessageSize 150',
                'skinparam wrapWidth 200',
                ''
            ])
            continue
            
        # 跳过已有的 skinparam 设置
        if line.strip().startswith('skinparam'):
            continue
            
        # 优化关系线，添加更清晰的标签位置
        if '->' in line or '-->' in line or '->>' in line or '-->>' in line:
            # 如果关系线没有标签位置设置，添加默认位置
            if ':' in line and not any(pos in line for pos in ['[left]', '[right]', '[top]', '[bottom]']):
                # 根据关系线的方向选择合适的标签位置
                if '-->' in line:
                    # 对于虚线箭头，使用左侧标签
                    line = re.sub(r':([^:]+):', r':\1[left]:', line)
                elif '->' in line:
                    # 对于实线箭头，使用右侧标签
                    line = re.sub(r':([^:]+):', r':\1[right]:', line)
                

        
        # 优化节点间距和布局
        if 'package' in line or 'rectangle' in line or 'component' in line:
            # 为包和组件添加更好的间距
            if not line.strip().endswith('{') and not line.strip().endswith('}'):
                line = line.rstrip() + ' {'
        
        optimized_lines.append(line)
    
    return '\n'.join(optimized_lines)

def process_puml_files():
    """
    遍历 GenOutputs 中所有以 AUTOSAR 开头的文件夹，处理其中的 .puml 文件
    """
    gen_outputs_path = Path('GenOutputs')
    
    if not gen_outputs_path.exists():
        print("GenOutputs 目录不存在")
        return
    
    # 查找所有以 AUTOSAR 开头的文件夹
    autosar_folders = []
    for item in gen_outputs_path.iterdir():
        if item.is_dir() and item.name.startswith('AUTOSAR'):
            autosar_folders.append(item)
    
    print(f"找到 {len(autosar_folders)} 个 AUTOSAR 文件夹")
    
    total_files = 0
    processed_files = 0
    
    for folder in autosar_folders:
        print(f"\n处理文件夹: {folder.name}")
        
        # 递归查找所有 .puml 文件
        puml_files = list(folder.rglob('*.puml'))
        total_files += len(puml_files)
        
        for puml_file in puml_files:
            try:
                print(f"  处理文件: {puml_file.relative_to(gen_outputs_path)}")
                
                # 读取原文件内容
                with open(puml_file, 'r', encoding='utf-8') as f:
                    content = f.read()
                
                # 优化内容
                optimized_content = optimize_plantuml_content(content)
                
                # 覆盖原文件
                with open(puml_file, 'w', encoding='utf-8') as f:
                    f.write(optimized_content)
                
                processed_files += 1
                
            except Exception as e:
                print(f"  错误处理文件 {puml_file}: {e}")
    
    print(f"\n处理完成！")
    print(f"总共找到 {total_files} 个 .puml 文件")
    print(f"成功处理 {processed_files} 个文件")

if __name__ == '__main__':
    process_puml_files()
