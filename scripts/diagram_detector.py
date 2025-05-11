import cv2
import numpy as np
from sklearn.cluster import KMeans
import os
import sys
import time

def is_diagram(image_path, max_size=800, sample_ratio=0.1, n_clusters=3):
    """
    检测图像是否符合以下特征：
    - 黑色/深色背景
    - 包含绿色和/或红色文本/元素
    
    优化策略:
    - 限制图像最大尺寸提高处理速度
    - 对像素进行抽样减少KMeans计算量
    - 减少聚类数量
    
    符合特征返回True，否则返回False
    """
    # 读取图像
    img = cv2.imread(image_path)
    if img is None:
        return False
    
    # 调整图像大小，限制最大边长
    h, w = img.shape[:2]
    if max(h, w) > max_size:
        scale = max_size / max(h, w)
        new_size = (int(w * scale), int(h * scale))
        img = cv2.resize(img, new_size, interpolation=cv2.INTER_AREA)
    
    # 转换为RGB
    img_rgb = cv2.cvtColor(img, cv2.COLOR_BGR2RGB)
    
    # 加速方法1: 直接检查是否存在大面积黑色区域
    # 如果黑色区域过少，可以提前返回False
    dark_mask = np.all(img_rgb < 50, axis=2)
    dark_ratio = np.sum(dark_mask) / dark_mask.size
    
    # 如果黑色区域少于10%，直接返回False
    if dark_ratio < 0.1:
        return False
    
    # 重塑图像并抽样像素以进行颜色分析
    pixels = img_rgb.reshape(-1, 3)
    pixels_count = pixels.shape[0]
    sample_size = int(pixels_count * sample_ratio)
    
    # 抽样像素(随机索引)
    if pixels_count > sample_size:
        indices = np.random.choice(pixels_count, sample_size, replace=False)
        pixels_sample = pixels[indices]
    else:
        pixels_sample = pixels
    
    # 使用K-means找出主要颜色
    kmeans = KMeans(n_clusters=n_clusters, n_init=1, max_iter=20)
    kmeans.fit(pixels_sample)
    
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