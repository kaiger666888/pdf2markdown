# AUTOSAR 通信栈类型 (CommunicationStackTypes) 详解

<div style='text-align:center; font-style:italic; color:#666;'>AUTOSAR 通信栈类型规范的可视化解析与说明</div>

## 目录
- [1. 概述](#1-概述)
- [2. 通信栈类型数据模型](#2-通信栈类型数据模型)
  - [2.1. 数据类型概览](#21-数据类型概览)
  - [2.2. 主要数据类型详解](#22-主要数据类型详解)
    - [2.2.1. PduIdType](#221-pduidtype)
    - [2.2.2. PduLengthType](#222-pdulengthtype)
    - [2.2.3. PduInfoType](#223-pduinfotype)
    - [2.2.4. 其他重要数据类型](#224-其他重要数据类型)
- [3. 通信栈类型依赖关系](#3-通信栈类型依赖关系)
  - [3.1. 模块依赖结构](#31-模块依赖结构)
  - [3.2. 依赖关系详解](#32-依赖关系详解)
- [4. 通信栈PDU传输流程](#4-通信栈pdu传输流程)
  - [4.1. PDU发送流程](#41-pdu发送流程)
  - [4.2. PDU接收流程](#42-pdu接收流程)
- [5. 规范要求](#5-规范要求)
- [6. 总结](#6-总结)

---

## 1. 概述

AUTOSAR (AUTomotive Open System ARchitecture) 通信栈类型规范定义了在AUTOSAR通信栈中使用的各种数据类型。这些类型在多个基础软件模块之间共享，确保了整个通信栈中数据结构的一致性和互操作性。

通信栈类型规范主要包含在`ComStack_Types.h`和`ComStack_Cfg.h`两个头文件中，其中：
- **ComStack_Types.h**：包含通用的数据类型定义
- **ComStack_Cfg.h**：包含特定于ECU的配置参数

本文档通过图表直观展示AUTOSAR通信栈类型的数据模型、依赖关系和传输流程，帮助读者更好地理解AUTOSAR通信栈的工作原理。

> 原始规范说明：
> 
> 本文档规定了AUTOSAR通信栈类型头文件。它包含了在基础软件通信栈的多个模块之间使用的所有类型，以及所有平台和编译器独立的基础软件模块的所有类型。
> 
> 强烈建议这些通信栈类型文件在AUTOSAR社区内保持唯一，以保证类型的唯一性，并避免从供应商A更换到供应商B时的类型变更。

---

## 2. 通信栈类型数据模型

### 2.1. 数据类型概览

以下UML类图展示了AUTOSAR通信栈中定义的主要数据类型及其关系：

![AUTOSAR通信栈类型数据模型](build/../sourceWaterImage/AUTOSAR_SWS_CommunicationStackTypes.png)

### 2.2. 主要数据类型详解

#### 2.2.1. PduIdType

**PduIdType** 是AUTOSAR通信栈中最基础的数据类型之一，用于唯一标识PDU (Protocol Data Unit)。

- **定义**：根据ECU配置，可以是`uint8`或`uint16`类型
- **范围**：从0开始的连续整数，上限取决于模块处理的PDU数量
- **配置规则**：
  - 如果没有软件模块处理超过256个PDU，则可以设置为`uint8`
  - 如果至少有一个软件模块处理超过256个PDU，则必须全局设置为`uint16`
- **使用场景**：
  - 在软件模块内部作为PDU的唯一标识符
  - 在模块间交互时作为引用目标模块中对应PDU的标识符
  - 用于表索引，实现高效的PDU查找和处理

> **SWS_Comtype_00030**: PduIdType应从ECU配置中派生。如果没有软件模块处理超过256个PDU，则可以设置为uint8，否则必须全局设置为uint16。

#### 2.2.2. PduLengthType

**PduLengthType** 用于表示PDU的长度信息，以字节为单位。

- **定义**：根据ECU配置，可以是`uint8`、`uint16`或`uint32`类型
- **范围**：从0开始的整数，上限取决于ECU发送的最大PDU长度
- **配置规则**：
  - 如果不使用分段传输，长度取决于底层通信系统的最大有效载荷大小
  - 如果使用分段传输，则取决于分段N-PDU的最大长度（通常使用`uint16`）
- **使用场景**：
  - 指定PDU中有效载荷的字节长度
  - 在缓冲区分配和数据传输中确定所需的内存空间

> **SWS_Comtype_00031**: PduLengthType应从ECU配置中派生。如果没有软件模块处理超过256字节的PDU，则可以设置为uint8；如果没有软件模块处理超过65535字节的PDU，则可以设置为uint16；否则必须全局设置为uint32。

#### 2.2.3. PduInfoType

**PduInfoType** 是一个结构体，用于存储PDU的基本信息。

- **组成元素**：
  - **SduDataPtr**：指向SDU（Service Data Unit，即有效载荷数据）的指针
  - **MetaDataPtr**：指向元数据的指针，包含如CAN ID、socket ID、诊断地址等信息
  - **SduLength**：SDU的字节长度，类型为PduLengthType
- **使用场景**：
  - 在通信栈的各层之间传递PDU信息
  - 在数据发送和接收过程中携带完整的PDU数据和元数据

> **SWS_Comtype_00032**: PduInfoType结构体应包含SduDataPtr（指向SDU数据的指针）、MetaDataPtr（指向元数据的指针）和SduLength（SDU的字节长度）。

#### 2.2.4. 其他重要数据类型

1. **TpDataStateType**：枚举类型，用于表示传输协议（TP）缓冲区的状态
   - **TP_DATACONF (0x00)**：表示已复制的数据已确认，可以从TP缓冲区中移除
   - **TP_DATARETRY (0x01)**：表示API调用应重新复制数据，用于从错误中恢复
   - **TP_CONFPENDING (0x02)**：表示之前复制的数据必须保留在TP中

2. **RetryInfoType**：结构体，用于存储关于TP缓冲区处理的信息
   - **TpDataState**：TP缓冲区的状态，类型为TpDataStateType
   - **TxTpDataCnt**：从当前位置的偏移量，指定要重传的字节数

3. **BufReq_ReturnType**：枚举类型，用于存储缓冲区请求的结果
   - **BUFREQ_OK (0x00)**：缓冲区请求成功完成
   - **BUFREQ_E_NOT_OK (0x01)**：缓冲区请求不成功
   - **BUFREQ_E_BUSY (0x02)**：暂时没有可用的缓冲区
   - **BUFREQ_E_OVFL (0x03)**：无法提供所需长度的缓冲区

4. **NetworkHandleType**：用于存储通信通道的标识符
   - 类型为`uint8`
   - 范围为0..255

5. **IcomConfigIdType** 和 **IcomSwitch_ErrorType**：用于伪网络（Pretended Networking）功能
   - **IcomConfigIdType**：定义配置ID，0为默认配置，大于0的ID标识伪网络的配置
   - **IcomSwitch_ErrorType**：定义激活或停用伪网络时可能发生的错误

---

## 3. 通信栈类型依赖关系

### 3.1. 模块依赖结构

以下组件图展示了CommunicationStackTypes与其他AUTOSAR模块的依赖关系：

![AUTOSAR通信栈类型依赖关系图](build/../sourceWaterImage/AUTOSAR_SWS_CommunicationStackTypes_Dependencies.png)

### 3.2. 依赖关系详解

#### 3.2.1. 基础类型依赖

通信栈类型建立在AUTOSAR基础类型之上：

- **StandardTypes.h**：包含标准类型定义，是通信栈类型的直接依赖
- **PlatformTypes.h**：定义平台相关的基本类型，如uint8、uint16等
- **Compiler.h**：提供编译器抽象，确保代码在不同编译器下的一致性

这种分层结构确保了类型定义的一致性和可移植性，避免了重复包含头文件的问题。

> **SWS_Comtype_00015**: 许多通信栈类型依赖于适当的ECU配置，ComStack_Cfg.h文件应根据ECU配置生成。

#### 3.2.2. 上层模块依赖

通信栈类型被AUTOSAR通信栈的各层模块使用：

1. **通信服务层**：
   - **COM**：负责信号的打包和解包
   - **PDU Router**：负责PDU的路由
   - **IPDU Multiplexer**：负责I-PDU的复用
   - **DCM**：诊断通信管理器

2. **传输协议层**：
   - **CAN TP**：CAN传输协议
   - **FlexRay TP**：FlexRay传输协议
   - **J1939 TP**：J1939传输协议

3. **网络接口层**：
   - **CAN Interface**：CAN接口
   - **FlexRay Interface**：FlexRay接口
   - **Ethernet Interface**：以太网接口

这些模块都依赖于ComStack_Types.h中定义的数据类型，确保了整个通信栈中数据结构的一致性。

#### 3.2.3. 配置依赖

ComStack_Cfg.h包含特定于ECU的配置参数，这些参数在生成阶段根据ECU配置确定：

- **PduIdType**的具体类型（uint8或uint16）
- **PduLengthType**的具体类型（uint8、uint16或uint32）

## 完整文章内容请移步我的博客专栏@https://blog.csdn.net/zhangkaidewd/category_12910985.html
## 内有更多相关精彩文章免费阅读! 谢谢您的支持!
