# AUTOSAR COM Based Transformer详解文档

<div style='text-align:center; font-style:italic; color:#666;'>基于AUTOSAR规范的COM Based Transformer模块分析与图解</div>

## 目录
- [1. 概述](#1-概述)
- [2. 架构概览](#2-架构概览)
  - [2.1. COM Based Transformer在AUTOSAR架构中的位置](#21-com-based-transformer在autosar架构中的位置)
    - [2.1.1. 架构层次](#211-架构层次)
    - [2.1.2. 数据流程](#212-数据流程)
    - [2.1.3. 主要功能](#213-主要功能)
- [3. 配置模型](#3-配置模型)
  - [3.1. COM Based Transformer的配置结构](#31-com-based-transformer的配置结构)
    - [3.1.1. 核心配置类](#311-核心配置类)
    - [3.1.2. 信号组相关类](#312-信号组相关类)
    - [3.1.3. 关键配置关系](#313-关键配置关系)
    - [3.1.4. 配置特点](#314-配置特点)
- [4. 模块架构](#4-模块架构)
  - [4.1. COM Based Transformer的内部结构](#41-com-based-transformer的内部结构)
    - [4.1.1. 内部组件](#411-内部组件)
    - [4.1.2. 外部接口](#412-外部接口)
    - [4.1.3. 模块功能](#413-模块功能)
    - [4.1.4. 模块限制](#414-模块限制)
- [5. 操作序列](#5-操作序列)
  - [5.1. COM Based Transformer的数据处理流程](#51-com-based-transformer的数据处理流程)
    - [5.1.1. 发送操作流程](#511-发送操作流程)
    - [5.1.2. 接收操作流程](#512-接收操作流程)
- [6. 状态机](#6-状态机)
  - [6.1. COM Based Transformer的状态转换](#61-com-based-transformer的状态转换)
    - [6.1.1. 主要状态](#611-主要状态)
    - [6.1.2. 状态转换](#612-状态转换)
    - [6.1.3. 子状态](#613-子状态)
    - [6.1.4. 错误代码](#614-错误代码)
- [7. 总结](#7-总结)
  - [7.1. 主要特点](#71-主要特点)
  - [7.2. 应用场景](#72-应用场景)

---

## 1. 概述

**AUTOSAR COM Based Transformer**是AUTOSAR架构中的一个关键组件，它提供了在RTE中链接任意转换器进行数据发送和接收的功能。当目标总线系统使用带有打包数据表示的固定通信矩阵时，COM Based Transformer提供了必要的序列化和反序列化功能。

本文档通过一系列PlantUML图表详细解析了COM Based Transformer的架构、配置、功能和行为，帮助开发人员更好地理解和使用这一模块。

---

## 2. 架构概览

### 2.1. COM Based Transformer在AUTOSAR架构中的位置

<img src='../build/../sourceWaterImage/AUTOSAR_ComXf_Overview.png' alt='AUTOSAR COM Based Transformer架构概览' style='max-width:100%; width:700px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

上图展示了COM Based Transformer在AUTOSAR架构中的位置和主要交互关系。

#### 2.1.1. 架构层次
- **应用层**：包含应用软件组件(SWC)，负责业务逻辑的实现
- **RTE层**：运行时环境(RTE，Runtime Environment)，负责执行配置的转换器链
- **基础软件层**：
  - **通信服务**：包含COM Based Transformer和COM模块
  - **通信栈**：包含PDU路由和通信驱动

#### 2.1.2. 数据流程
1. **数据传输请求**：应用SWC通过`Rte_Write_a`接口发起数据传输请求
2. **数据序列化**：RTE调用`ComXf_<transformerId>`进行数据序列化
3. **序列化后的数组**：序列化后的数据传递给COM模块
4. **PDU传输**：COM模块通过通信栈发送PDU
5. **PDU接收**：接收方通信栈接收PDU
6. **接收数组**：接收到的数据传递给COM Based Transformer
7. **数据反序列化**：COM Based Transformer将数据反序列化
8. **数据传递**：反序列化后的数据传递给接收方SWC

#### 2.1.3. 主要功能
- **COM Based Transformer功能**：
  - 序列化/反序列化数据
  - 基于通信矩阵的固定数据映射
  - 仅支持信号组通信
  - 必须作为转换器链中的第一个转换器

- **RTE职责**：
  - 执行配置的转换器链
  - 在发送方序列化数据
  - 在接收方反序列化数据

---

## 3. 配置模型

### 3.1. COM Based Transformer的配置结构

<img src='../build/../sourceWaterImage/AUTOSAR_ComXf_ConfigModel.png' alt='AUTOSAR COM Based Transformer配置模型' style='max-width:100%; width:700px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

上图展示了COM Based Transformer的配置模型和类关系。

#### 3.1.1. 核心配置类
- **`TransformationTechnology`**：
  - `protocol`：字符串，设置为"COM-Based"
  - `version`：字符串，设置为"1.0.0"
  - `transformerClass`：枚举类型，设置为`serializer`

- **`BufferProperties`**：
  - `headerLength`：整数，定义转换器在数据前添加的头部长度(以位为单位)
  - `inPlace`：布尔值，如果设置，转换器使用输入缓冲区作为输出缓冲区
  - `hasInternalState`：布尔值，定义转换器是否有内部状态
  - `needsOriginalData`：布尔值，指定此转换器是否获取SWC的原始数据访问权限

- **`DataTransformation`**：
  - `dataTransformationKind`：枚举类型
  - `executeDespieteDataUnavailability`：布尔值，指定在没有输入数据时是否执行转换器链

#### 3.1.2. 信号组相关类
- **`ISignalGroup`**：交互层的信号组，引用多个`ISignal`
- **`SystemSignalGroup`**：VFB级别定义的系统信号组
- **`ComSignalGroup`**：COM模块中的信号组表示
- **`ComIPdu`**：COM模块处理的PDU (Protocol Data Unit)

#### 3.1.3. 关键配置关系
- `TransformationTechnology`包含一个`BufferProperties`
- `DataTransformation`引用一个或多个`TransformationTechnology`作为`transformerChain`
- `ISignalGroup`可选地引用一个`DataTransformation`作为`comBasedSignalGroupTransformation`
- `ISignalGroup`引用一个`SystemSignalGroup`
- `ComSignalGroup`映射到一个`SystemSignalGroup`
- `ComIPdu`包含多个`ComSignalGroup`

#### 3.1.4. 配置特点
- 当`ComSignalGroupArrayAccess=true`时：
  - 定义信号组长度
  - 定义信号组在IPdu中的起始位置

- `DataTransformation`表示转换器链，COM Based Transformer必须是链中的第一个转换器

---

## 4. 模块架构

### 4.1. COM Based Transformer的内部结构

<img src='../build/../sourceWaterImage/AUTOSAR_ComXf_Architecture.png' alt='AUTOSAR COM Based Transformer模块架构' style='max-width:100%; width:700px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

上图展示了COM Based Transformer的内部模块架构和组件关系。

#### 4.1.1. 内部组件
- **初始化模块**：负责模块的初始化和反初始化
- **序列化模块**：负责数据序列化
- **反序列化模块**：负责数据反序列化
- **版本信息模块**：提供模块版本信息

- **功能组件**：
  - **数据映射处理**：处理数据映射关系
  - **信号组处理**：处理信号组相关操作
  - **缓冲区管理**：管理数据缓冲区

#### 4.1.2. 外部接口
- **初始化接口**：
  - `ComXf_Init`：初始化函数
  - `ComXf_DeInit`：反初始化函数

- **转换接口**：
  - `ComXf_<transformerId>`：序列化函数
  - `ComXf_Inv_<transformerId>`：反序列化函数

- **信息接口**：
  - `ComXf_GetVersionInfo`：获取版本信息

- **COM模块接口**：
  - `Com_SendSignalGroupArray`：发送信号组数组
  - `Com_ReceiveSignalGroupArray`：接收信号组数组

#### 4.1.3. 模块功能
- **序列化模块功能**：
  - 将结构化数据序列化为线性字节数组
  - 根据通信矩阵配置进行数据映射
  - 处理信号组中的间隙

- **反序列化模块功能**：
  - 将线性字节数组反序列化为结构化数据
  - 支持接收更大的数组表示并忽略末尾附加的数据元素

#### 4.1.4. 模块限制
- 仅支持信号组类型
- 仅支持固定大小的数据类型
- 不支持客户端-服务器通信
- 不支持外部触发通信

---


## 完整文章内容请移步我的博客专栏@https://blog.csdn.net/zhangkaidewd/category_12910985.html
## 内有更多相关精彩文章免费阅读! 谢谢您的支持!
