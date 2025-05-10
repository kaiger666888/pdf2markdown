import cv2
import numpy as np
from sklearn.cluster import KMeans
import os
import sys

def is_diagram(image_path):
    """
    检测图像是否符合以下特征：
    - 黑色/深色背景
    - 包含绿色和/或红色文本/元素
    
    符合特征返回True，否则返回False
    """
    # 读取图像
    img = cv2.imread(image_path)
    if img is None:
        return False
    
    # 转换为RGB
    img_rgb = cv2.cvtColor(img, cv2.COLOR_BGR2RGB)
    
    # 重塑图像以进行颜色分析
    pixels = img_rgb.reshape(-1, 3)
    
    # 使用K-means找出主要颜色
    kmeans = KMeans(n_clusters=5, n_init=10)
    kmeans.fit(pixels)
    
    # 获取主要颜色
    colors = kmeans.cluster_centers_.astype(int)
    
    # 颜色检测标准
    has_dark_background = False
    has_green_text = False
    has_red_text = False
    
    for color in colors:
        # 黑色/深色背景检测
        if np.all(color < 50):
            has_dark_background = True
        
        r, g, b = color
        # 绿色文本检测：G通道值明显高于R和B
        if g > max(r, b) * 1.5 and g > 100:
            has_green_text = True
        
        # 红色文本检测：R通道值明显高于G和B
        if r > max(g, b) * 1.5 and r > 100:
            has_red_text = True
    
    # 判断图像是否符合标准：黑色背景 + (绿色文本 或 红色文本)
    return has_dark_background and (has_green_text or has_red_text)

if __name__ == "__main__":
    # 如果提供了命令行参数，使用它作为图像路径
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
        if os.path.exists(image_path):
            result = is_diagram(image_path)
            # 输出 "true" 或 "false"
            print(str(result).lower())
        else:
            print("false")  # 文件不存在返回false
    else:
        print("用法: python diagram_detector.py 图像路径") 