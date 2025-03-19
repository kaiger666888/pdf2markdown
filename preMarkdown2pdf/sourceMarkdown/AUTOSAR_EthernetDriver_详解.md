# AUTOSAR以太网驱动详解

<div style='text-align:center; font-style:italic; color:#666;'>AUTOSAR通信栈以太网驱动层详细解析</div>

## 目录
- [1. 概述](#1-概述)
  - [1.1. 以太网驱动的作用](#11-以太网驱动的作用)
  - [1.2. 以太网驱动在AUTOSAR中的位置](#12-以太网驱动在autosar中的位置)
- [2. 架构设计](#2-架构设计)
  - [2.1. 以太网驱动架构](#21-以太网驱动架构)
  - [2.2. 组件关系](#22-组件关系)
- [3. 状态管理](#3-状态管理)
  - [3.1. 状态机](#31-状态机)
  - [3.2. 状态转换](#32-状态转换)
- [4. API接口](#4-api接口)
  - [4.1. 主要API](#41-主要api)
  - [4.2. 数据类型](#42-数据类型)
- [5. 操作流程](#5-操作流程)
  - [5.1. 初始化流程](#51-初始化流程)
  - [5.2. 数据传输流程](#52-数据传输流程)
  - [5.3. 数据接收流程](#53-数据接收流程)
- [6. 配置模型](#6-配置模型)
  - [6.1. 配置结构](#61-配置结构)
  - [6.2. 配置参数](#62-配置参数)
- [7. 总结](#7-总结)
  - [7.1. 优势与特点](#71-优势与特点)
  - [7.2. 应用场景](#72-应用场景)

---

## 1. 概述

### 1.1. 以太网驱动的作用

**以太网驱动(Ethernet Driver, Eth)**是AUTOSAR基础软件中的一个重要模块，属于微控制器抽象层(MCAL)的通信驱动部分。它的主要作用是为上层软件提供对以太网控制器硬件的抽象访问接口，使上层软件能够以统一的方式访问不同的以太网控制器硬件。

以太网驱动模块负责以下核心功能：

- 初始化和配置以太网控制器硬件
- 管理以太网控制器的工作模式
- 提供数据传输和接收功能
- 提供物理地址(MAC地址)管理功能
- 提供对MII(媒体独立接口)的访问功能
- 提供统计计数器访问功能
- 支持时间戳功能

通过以太网驱动，AUTOSAR软件能够实现高速的以太网通信，支持现代汽车中的高带宽应用需求，如诊断、软件更新、多媒体流和高级驾驶辅助系统(ADAS)等。

### 1.2. 以太网驱动在AUTOSAR中的位置

在AUTOSAR分层架构中，以太网驱动位于微控制器抽象层，直接与硬件交互。它向上为ECU抽象层中的以太网接口(EthIf)模块提供服务，向下控制以太网控制器硬件。

以太网驱动是AUTOSAR以太网通信栈的基础部分，它与以太网接口(EthIf)、以太网收发器驱动(EthTrcv)、以太网交换机驱动(EthSwitch)和以太网状态管理器(EthSM)等模块一起构成完整的以太网通信解决方案。

---

## 2. 架构设计

### 2.1. 以太网驱动架构

以太网驱动在AUTOSAR架构中的位置及其与其他模块的关系如下图所示：

<img src='../sourceWaterImage/Ethernet_Driver_Architecture.png' alt='AUTOSAR 以太网驱动架构' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

#### 2.1.1. 架构层次说明

1. **应用层**：包含应用软件组件(SWC)，这些组件通过RTE与基础软件通信
   
2. **运行时环境(RTE)**：连接应用层和基础软件层，提供标准化的通信接口

3. **基础软件层**：包含多个子层
   - **服务层**：包括通信服务、Socket适配器和PDU路由器等模块
   - **ECU抽象层**：包含以太网接口(EthIf)模块，为服务层提供统一的以太网访问接口
   - **微控制器抽象层**：包含以太网驱动(Eth)、以太网收发器驱动(EthTrcv)和以太网交换机驱动等模块
   - **复杂驱动层**：包含以太网状态管理器(EthSM)等模块
   - **微控制器驱动**：包含默认错误跟踪器(DET)等模块

4. **硬件层**：包括以太网控制器、以太网收发器和以太网交换机等硬件组件

### 2.2. 组件关系

以太网驱动与其他组件的主要交互关系如下：

1. **与以太网接口(EthIf)的关系**：
   - 以太网接口调用以太网驱动的API进行控制器初始化、模式设置、数据传输和接收等操作
   - 以太网驱动向以太网接口提供统一的接口，隐藏不同控制器硬件的差异

2. **与以太网收发器驱动(EthTrcv)的关系**：
   - 以太网驱动通过MII接口与以太网收发器驱动交互
   - 以太网驱动可以读写以太网收发器的寄存器

3. **与以太网交换机驱动的关系**：
   - 当以太网控制器连接到交换机时，以太网驱动需要与交换机驱动协作
   - 以太网驱动可能需要对数据帧进行特殊处理，以适应交换机的要求

4. **与默认错误跟踪器(DET)的关系**：
   - 以太网驱动在检测到错误时，会向DET报告错误
   - DET负责记录和处理这些错误

5. **与硬件的关系**：
   - 以太网驱动直接控制以太网控制器硬件
   - 负责初始化、配置控制器，以及管理数据传输和接收

---

## 3. 状态管理

### 3.1. 状态机

以太网驱动模块实现了一个状态机来管理其生命周期和操作模式。下图展示了以太网驱动的状态机：

<img src='../sourceWaterImage/Ethernet_Driver_StateMachine.png' alt='AUTOSAR 以太网驱动状态机' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

#### 3.1.1. 主要状态说明

1. **ETH_STATE_UNINIT（未初始化状态）**：
   - 模块上电后的初始状态
   - 在此状态下，模块未初始化，不能执行任何操作
   - 只有调用`Eth_Init()`函数才能离开此状态

2. **ETH_STATE_INIT（初始化状态）**：
   - 模块已初始化，可以执行所有API操作
   - 在此状态下，控制器可以处于两种模式之一：ETH_MODE_DOWN或ETH_MODE_ACTIVE
   - 控制器模式可以通过`Eth_SetControllerMode()`函数进行切换

### 3.2. 状态转换

以太网驱动状态机的主要转换包括：

1. **初始化转换**：
   - 从ETH_STATE_UNINIT到ETH_STATE_INIT的转换通过调用`Eth_Init()`函数实现
   - 此转换包括初始化控制器、配置缓冲区等操作

2. **控制器模式转换**：
   - 在ETH_STATE_INIT状态下，控制器可以在ETH_MODE_DOWN和ETH_MODE_ACTIVE之间切换
   - 从ETH_MODE_DOWN到ETH_MODE_ACTIVE的转换通过调用`Eth_SetControllerMode(ETH_MODE_ACTIVE)`实现
   - 从ETH_MODE_ACTIVE到ETH_MODE_DOWN的转换通过调用`Eth_SetControllerMode(ETH_MODE_DOWN)`实现

3. **模式特性**：
   - **ETH_MODE_DOWN**：控制器禁用，不能发送或接收数据，所有挂起的传输和接收请求被忽略
   - **ETH_MODE_ACTIVE**：控制器启用，可以发送和接收数据

---

## 4. API接口

### 4.1. 主要API

以太网驱动模块提供了一组标准化的API接口，用于初始化、配置和操作以太网控制器。下图展示了以太网驱动的主要API和数据类型：

<img src='../sourceWaterImage/Ethernet_Driver_API.png' alt='AUTOSAR 以太网驱动API接口' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

#### 4.1.1. 核心API功能分类

1. **初始化和配置API**：
   - `Eth_Init()`：初始化以太网驱动模块和控制器
   - `Eth_SetControllerMode()`：设置控制器模式（启用或禁用）
   - `Eth_GetControllerMode()`：获取当前控制器模式

2. **物理地址管理API**：
   - `Eth_SetPhysAddr()`：设置控制器的物理地址（MAC地址）
   - `Eth_GetPhysAddr()`：获取控制器的物理地址
   - `Eth_UpdatePhysAddrFilter()`：更新物理地址过滤器

3. **MII访问API**：
   - `Eth_WriteMii()`：写入MII寄存器
   - `Eth_ReadMii()`：读取MII寄存器

4. **数据传输和接收API**：
   - `Eth_Transmit()`：发送以太网帧
   - `Eth_Receive()`：接收以太网帧

5. **统计计数器API**：
   - `Eth_GetCounterValues()`：获取统计计数器值
   - `Eth_GetRxStats()`：获取接收统计信息
   - `Eth_GetTxStats()`：获取发送统计信息
   - `Eth_GetTxErrorCounterValues()`：获取发送错误计数器值

6. **时间戳API**：
   - `Eth_GetCurrentTime()`：获取当前时间
   - `Eth_EnableEgressTimeStamp()`：启用出口时间戳
   - `Eth_GetEgressTimeStamp()`：获取出口时间戳
   - `Eth_GetIngressTimeStamp()`：获取入口时间戳
   - `Eth_SetCorrectionTime()`：设置时间校正值

7. **其他API**：
   - `Eth_MainFunction()`：周期性处理函数
   - `Eth_GetVersionInfo()`：获取版本信息

### 4.2. 数据类型

以太网驱动模块定义了多种数据类型，用于API参数和返回值：

1. **Eth_ModeType**：控制器模式枚举类型
   - ETH_MODE_DOWN：控制器禁用
   - ETH_MODE_ACTIVE：控制器启用

2. **Eth_RxStatusType**：接收状态枚举类型
   - ETH_RECEIVED：已接收帧，无更多帧
   - ETH_NOT_RECEIVED：未接收到帧
   - ETH_RECEIVED_MORE_DATA_AVAILABLE：已接收帧，有更多帧可用
   - ETH_RECEIVED_FRAMES_LOST：已接收帧，但有帧丢失

3. **Eth_FilterActionType**：过滤器操作枚举类型
   - ETH_ADD_TO_FILTER：添加到过滤器
   - ETH_REMOVE_FROM_FILTER：从过滤器中移除

4. **Eth_TimeStampQualType**：时间戳质量枚举类型
   - ETH_VALID：有效
   - ETH_INVALID：无效
   - ETH_UNCERTAIN：不确定

5. **Eth_TimeStampType**：时间戳结构类型
   - seconds：秒部分（32位）
   - secondsHi：秒部分高位（16位）
   - nanoseconds：纳秒部分

---

## 5. 操作流程

### 5.1. 初始化流程

以太网驱动的典型操作序列如下图所示：

<img src='../sourceWaterImage/Ethernet_Driver_Sequence.png' alt='AUTOSAR 以太网驱动操作序列' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

#### 5.1.1. 初始化阶段

初始化阶段是以太网驱动操作的第一步，主要包括以下步骤：

1. **ECU管理器调用初始化函数**：
   - ECU管理器(EcuM)调用`Eth_Init(ConfigPtr)`函数
   - 传入配置指针，指向以太网驱动的配置数据

2. **参数检查**：
   - 以太网驱动检查配置参数的有效性
   - 如果参数无效，向默认错误跟踪器(DET)报告错误

3. **控制器初始化**：
   - 如果参数有效，以太网驱动初始化以太网控制器
   - 配置控制器参数，如中断、帧长度等

4. **缓冲区初始化**：
   - 初始化传输和接收缓冲区

## 完整文章内容请移步我的博客专栏@https://blog.csdn.net/zhangkaidewd/category_12910985.html
## 内有更多相关精彩文章免费阅读! 谢谢您的支持!
