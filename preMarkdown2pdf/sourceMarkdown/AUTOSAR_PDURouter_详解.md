# AUTOSAR PDU Router详解文档

<div style='text-align:center; font-style:italic; color:#666;'>基于AUTOSAR标准的PDU Router模块深度解析</div>

## 目录
- [1. 概述](#1-概述)
- [2. PDU Router架构](#2-pdu-router架构)
  - [2.1. 架构总览](#21-架构总览)
  - [2.2. 组件层次结构](#22-组件层次结构)
  - [2.3. 数据流向](#23-数据流向)
- [3. PDU Router数据流](#3-pdu-router数据流)
  - [3.1. 基本数据流程](#31-基本数据流程)
  - [3.2. I-PDU传输流程](#32-i-pdu传输流程)
  - [3.3. TP I-PDU传输流程](#33-tp-i-pdu传输流程)
- [4. PDU Router接口](#4-pdu-router接口)
  - [4.1. 接口模型](#41-接口模型)
  - [4.2. 上层接口](#42-上层接口)
  - [4.3. 下层接口](#43-下层接口)
  - [4.4. 通用接口](#44-通用接口)
- [5. PDU Router路由路径](#5-pdu-router路由路径)
  - [5.1. 路由路径模型](#51-路由路径模型)
  - [5.2. 路由配置](#52-路由配置)
- [6. PDU Router网关功能](#6-pdu-router网关功能)
  - [6.1. 网关类型](#61-网关类型)
  - [6.2. 通信接口模块间网关](#62-通信接口模块间网关)
  - [6.3. TP模块间网关](#63-tp模块间网关)
- [7. PDU Router状态机](#7-pdu-router状态机)
  - [7.1. 状态转换](#71-状态转换)
  - [7.2. 运行状态](#72-运行状态)
- [8. 总结](#8-总结)

---

## 1. 概述

AUTOSAR PDU Router (PDU路由器) 是AUTOSAR通信栈中的核心组件，负责在不同通信模块之间路由协议数据单元(PDU)。它作为通信服务层和通信硬件抽象层之间的中间件，提供了灵活的路由机制，使得上层应用可以与底层通信协议解耦。

PDU Router支持以下主要功能：
- **PDU路由**：在不同通信接口之间路由PDU
- **多种路由配置**：支持1:1、1:N和N:1的路由配置
- **传输协议支持**：支持直接PDU路由和传输协议(TP)PDU路由
- **动态路由控制**：提供PDU路由的启用和禁用功能
- **配置灵活性**：支持PDU路由路径的动态配置

---

## 2. PDU Router架构

### 2.1. 架构总览

PDU Router在AUTOSAR通信栈中处于中间层位置，连接上层通信服务和下层通信硬件抽象层。下图展示了PDU Router的整体架构及其与其他模块的关系。

<img src='./../sourceWaterImage/AUTOSAR_PDURouter_Architecture.png' alt='AUTOSAR PDU Router架构图' style='width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

### 2.2. 组件层次结构

PDU Router架构图展示了AUTOSAR通信栈的分层结构，主要包含以下几个层次：

1. **通信服务层**：
   - **COM**：负责应用层数据的打包和解包
   - **DCM**：诊断通信管理器，处理诊断相关的通信
   - **IPDU多路复用器**：管理多个PDU的复用和分离
   - **DLT**：诊断日志和跟踪，用于调试和监控

2. **PDU Router层**：
   - **PDU Router引擎**：执行路由操作的核心代码，将源I-PDU ID转换为目标ID，并根据路由路径路由I-PDU
   - **PDU Router路由路径**：静态路由路径描述每个I-PDU的路由属性，可以通过后期构建加载或初始化时选择

3. **通信硬件抽象层**：
   - **通信接口模块**：包括FlexRay接口、CAN接口和LIN接口
   - **传输协议模块**：包括FlexRay TP和CAN TP

4. **底层组件**：
   - **模块状态管理器**：管理通信模块的状态
   - **模块传输协议**：实现底层传输协议
   - **模块接口**：提供与硬件交互的接口
   - **模块驱动**：直接控制硬件
   - **收发器驱动**：控制通信收发器

### 2.3. 数据流向

架构图中的箭头表示数据流向，主要包括：

1. **上层到PDU Router的数据流**：
   - COM、DCM、IPDU多路复用器和DLT向PDU Router发送I-PDU

2. **PDU Router到下层的数据流**：
   - PDU Router向FlexRay接口、CAN接口、LIN接口、FlexRay TP和CAN TP发送I-PDU

3. **通信接口到底层组件的数据流**：
   - 通信接口模块与模块状态管理器和模块接口交互
   - 传输协议模块与模块传输协议交互

4. **传输协议模块到通信接口的数据流**：
   - CAN TP向CAN接口发送N-PDU
   - FlexRay TP向FlexRay接口发送N-PDU

---

## 3. PDU Router数据流

### 3.1. 基本数据流程

PDU Router处理多种数据流场景，包括直接I-PDU传输和TP I-PDU传输。下图展示了这些数据流的序列。

<img src='./../sourceWaterImage/AUTOSAR_PDURouter_DataFlow.png' alt='AUTOSAR PDU Router数据流' style='width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

### 3.2. I-PDU传输流程

I-PDU传输流程主要包括两个方向：

1. **I-PDU传输 (COM到CanIf)**：
   - COM调用`PduR_ComIfTransmit`发送I-PDU
   - PDU Router查找路由路径
   - 如果找到路由路径，PDU Router调用`CanIf_Transmit`发送I-PDU
   - CanIf完成传输后，通过`PduR_CanIfTxConfirmation`通知PDU Router
   - PDU Router调用`Com_TxConfirmation`通知COM传输完成

2. **I-PDU接收 (CanIf到COM)**：
   - CanIf通过`PduR_CanIfRxIndication`通知PDU Router接收到I-PDU
   - PDU Router查找路由路径
   - 如果找到路由路径，PDU Router调用`Com_RxIndication`将I-PDU传递给COM

### 3.3. TP I-PDU传输流程

TP I-PDU传输流程更为复杂，涉及分段传输和缓冲区管理：

1. **TP I-PDU传输 (DCM到CanTp)**：
   - DCM调用`PduR_DcmTpTransmit`发送TP I-PDU
   - PDU Router查找路由路径
   - 如果找到路由路径，PDU Router调用`CanTp_Transmit`发送TP I-PDU
   - CanTp通过`PduR_CanTpCopyTxData`从PDU Router获取数据
   - PDU Router调用`Dcm_CopyTxData`从DCM获取数据
   - 传输完成后，CanTp通过`PduR_CanTpTxConfirmation`通知PDU Router
   - PDU Router调用`Dcm_TxConfirmation`通知DCM传输完成

2. **TP I-PDU接收 (CanTp到DCM)**：
   - CanTp通过`PduR_CanTpStartOfReception`通知PDU Router开始接收TP I-PDU
   - PDU Router查找路由路径
   - 如果找到路由路径，PDU Router调用`Dcm_StartOfReception`通知DCM
   - CanTp通过`PduR_CanTpCopyRxData`向PDU Router传递数据
   - PDU Router调用`Dcm_CopyRxData`向DCM传递数据
   - 接收完成后，CanTp通过`PduR_CanTpRxIndication`通知PDU Router
   - PDU Router调用`Dcm_RxIndication`通知DCM接收完成

---

## 4. PDU Router接口

### 4.1. 接口模型

PDU Router提供了多种接口，用于与上层和下层模块交互。下图展示了PDU Router的接口模型。

<img src='./../sourceWaterImage/AUTOSAR_PDURouter_Interfaces.png' alt='AUTOSAR PDU Router接口模型' style='width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

### 4.2. 上层接口

PDU Router提供以下上层接口：

1. **PduR_<Up>If**：上层通信接口API
   - `PduR_<Up>IfTransmit`：上层模块调用此函数发送I-PDU
   - `PduR_<Up>IfCancelTransmit`：上层模块调用此函数取消I-PDU传输

2. **PduR_<Up>Tp**：上层传输协议API
   - `PduR_<Up>TpTransmit`：上层模块调用此函数发送TP I-PDU
   - `PduR_<Up>TpCancelTransmit`：上层模块调用此函数取消TP I-PDU传输

3. **PduR_<Lo>If**：下层通信接口回调API
   - `PduR_<Lo>IfRxIndication`：下层模块调用此函数指示接收到I-PDU
   - `PduR_<Lo>IfTxConfirmation`：下层模块调用此函数确认I-PDU传输完成
   - `PduR_<Lo>TriggerTransmit`：下层模块调用此函数触发I-PDU传输

4. **PduR_<Lo>Tp**：下层传输协议回调API
   - `PduR_<Lo>TpRxIndication`：下层模块调用此函数指示接收到TP I-PDU
   - `PduR_<Lo>TpTxConfirmation`：下层模块调用此函数确认TP I-PDU传输完成
   - `PduR_<Lo>TpStartOfReception`：下层模块调用此函数指示开始接收TP I-PDU
   - `PduR_<Lo>TpCopyRxData`：下层模块调用此函数复制接收到的TP I-PDU数据
   - `PduR_<Lo>TpCopyTxData`：下层模块调用此函数获取要发送的TP I-PDU数据

### 4.3. 下层接口

PDU Router调用以下下层接口：

1. **<DstLo>_Transmit**：目标下层模块的传输函数
2. **<DstLo>_CancelTransmit**：目标下层模块的取消传输函数
3. **<DstUp>_RxIndication**：目标上层模块的接收指示函数
4. **<DstUp>_TxConfirmation**：目标上层模块的传输确认函数
5. **<DstUp>_TriggerTransmit**：目标上层模块的触发传输函数
6. **<DstUpTp>_RxIndication**：目标上层TP模块的接收指示函数
7. **<DstUpTp>_TxConfirmation**：目标上层TP模块的传输确认函数
8. **<DstUpTp>_StartOfReception**：目标上层TP模块的开始接收函数
9. **<DstUpTp>_CopyRxData**：目标上层TP模块的复制接收数据函数
10. **<DstLoTp>_CopyTxData**：目标下层TP模块的复制发送数据函数

### 4.4. 通用接口

PDU Router还提供以下通用接口：

1. **PduR_Init**：初始化PDU Router
2. **PduR_GetVersionInfo**：获取PDU Router的版本信息
3. **PduR_DisableRouting**：禁用特定路由路径组
4. **PduR_EnableRouting**：启用特定路由路径组

---

## 5. PDU Router路由路径

### 5.1. 路由路径模型

PDU Router的路由路径定义了I-PDU从源到目标的路由方式。下图展示了PDU Router的路由路径模型。

<img src='./../sourceWaterImage/AUTOSAR_PDURouter_RoutingPaths.png' alt='AUTOSAR PDU Router路由路径模型' style='width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

### 5.2. 路由配置


## 完整文章内容请移步我的博客专栏@https://blog.csdn.net/zhangkaidewd/category_12910985.html
## 内有更多相关精彩文章免费阅读! 谢谢您的支持!
