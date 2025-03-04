import re
import os

def restore_local_images(markdown_file):
    """
    恢复Markdown文件中的本地图片引用，将CSDN链接替换回本地路径
    
    参数:
    markdown_file (str): Markdown文件路径
    """
    print(f"正在处理文件: {markdown_file}")
    
    # 读取Markdown文件内容
    with open(markdown_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # 图片名称和对应的替换模式
    image_mapping = {
        'COM_Architecture': ('架构', './build/image_water/COM_Architecture.png'),
        'COM_Interface_Definition': ('接口定义', './build/image_water/COM_Interface_Definition.png'),
        'COM_Configuration_Model': ('配置模型', './build/image_water/COM_Configuration_Model.png'),
        'COM_State_Machine': ('状态机', './build/image_water/COM_State_Machine.png'),
        'COM_Interaction_Model': ('交互模型', './build/image_water/COM_Interaction_Model.png'),
        'COM_Signal_Processing': ('信号处理流程', './build/image_water/COM_Signal_Processing.png'),
        'COM_Error_Handling': ('错误处理机制', './build/image_water/COM_Error_Handling.png'),
        'COM_Error_Handling_Activities': ('错误检测流程', './build/image_water/COM_Error_Handling_Activities.png'),
        'COM_Timeout_Monitoring': ('超时监控流程', './build/image_water/COM_Timeout_Monitoring.png'),
        'COM_Error_Notification': ('错误通知流程', './build/image_water/COM_Error_Notification.png'),
        'COM_Sequence_Diagram': ('典型操作序列', './build/image_water/COM_Sequence_Diagram.png')
    }
    
    # 替换图片链接
    replaced_count = 0
    for image_file, (alt_text, local_path) in image_mapping.items():
        # 匹配 <img src='https://img-blog.csdnimg.cn/替换为实际链接' alt='AUTOSAR COM模块xxx' ... > 格式
        pattern = f"<img src='https://img-blog.csdnimg.cn/替换为实际链接' alt='AUTOSAR COM模块{alt_text}'"
        replacement = f"<img src='{local_path}' alt='AUTOSAR COM模块{alt_text}'"
        
        new_content, count = re.subn(pattern, replacement, content)
        if count > 0:
            content = new_content
            replaced_count += count
            print(f"替换了 {count} 处 {image_file} 的图片链接")
    
    # 创建备份文件
    backup_file = f"{markdown_file}.bak_restore"
    with open(backup_file, 'w', encoding='utf-8') as f:
        with open(markdown_file, 'r', encoding='utf-8') as original:
            f.write(original.read())
    print(f"已创建备份文件: {backup_file}")
    
    # 写入更新后的内容
    with open(markdown_file, 'w', encoding='utf-8') as f:
        f.write(content)
    
    print(f"已成功恢复 {markdown_file} 中的本地图片引用，共替换了 {replaced_count} 处")

def main():
    # Markdown文件路径
    markdown_file = "AUTOSAR_COM_详解.md"
    
    # 恢复本地图片引用
    restore_local_images(markdown_file)

if __name__ == "__main__":
    main()