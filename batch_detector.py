import os
import sys
from scripts.diagram_detector import is_diagram
import argparse
import json

def scan_directory(directory_path, recursive=True):
    """
    扫描目录，查找所有符合条件的图像
    
    参数:
        directory_path: 要扫描的目录路径
        recursive: 是否递归扫描子目录
    
    返回:
        符合条件的图像路径列表
    """
    matched_images = []
    total_images = 0
    
    # 定义要处理的图像扩展名
    image_extensions = ('.png', '.jpg', '.jpeg')
    
    # 遍历目录
    if recursive:
        for root, _, files in os.walk(directory_path):
            for file in files:
                if file.lower().endswith(image_extensions):
                    total_images += 1
                    file_path = os.path.join(root, file)
                    
                    # 检测图像是否符合条件
                    if is_diagram(file_path):
                        matched_images.append(file_path)
    else:
        # 只处理当前目录，不递归
        for file in os.listdir(directory_path):
            file_path = os.path.join(directory_path, file)
            if os.path.isfile(file_path) and file.lower().endswith(image_extensions):
                total_images += 1
                
                # 检测图像是否符合条件
                if is_diagram(file_path):
                    matched_images.append(file_path)
    
    return matched_images, total_images

def main():
    parser = argparse.ArgumentParser(description="批量检测黑色背景+绿色/红色文本的图表图像")
    parser.add_argument("directory", help="要扫描的目录路径")
    parser.add_argument("--output", "-o", help="结果输出文件（JSON格式）")
    parser.add_argument("--no-recursive", "-n", action="store_true", help="不递归扫描子目录")
    
    args = parser.parse_args()
    
    if not os.path.exists(args.directory) or not os.path.isdir(args.directory):
        print(f"错误: 目录不存在: {args.directory}")
        sys.exit(1)
    
    # 扫描目录查找符合条件的图像
    matches, total = scan_directory(args.directory, not args.no_recursive)
    
    # 计算匹配图像的百分比
    percentage = (len(matches) / total * 100) if total > 0 else 0
    
    # 构建结果报告
    result = {
        "总图像数": total,
        "匹配图像数": len(matches),
        "匹配百分比": f"{percentage:.2f}%",
        "匹配图像": matches
    }
    
    # 输出结果
    if args.output:
        # 将结果保存到JSON文件
        with open(args.output, 'w', encoding='utf-8') as f:
            json.dump(result, f, ensure_ascii=False, indent=2)
        print(f"结果已保存到: {args.output}")
    else:
        # 打印结果到控制台
        print(f"扫描目录: {args.directory}")
        print(f"总图像数: {total}")
        print(f"匹配图像数: {len(matches)}")
        print(f"匹配百分比: {percentage:.2f}%")
        
        if len(matches) > 0:
            print("\n符合条件的图像:")
            for image_path in matches:
                print(f"  {image_path}")

if __name__ == "__main__":
    main() 