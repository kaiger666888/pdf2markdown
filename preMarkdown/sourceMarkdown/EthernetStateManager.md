# AUTOSAR 以太网状态管理器详解

<div style='text-align:center; font-style:italic; color:#666;'>AUTOSAR通信栈以太网状态管理组件详细解析</div>

## 目录
- [AUTOSAR 以太网状态管理器详解](#autosar-以太网状态管理器详解)
  - [目录](#目录)
  - [1. 概述](#1-概述)
    - [1.1. 以太网状态管理器的作用](#11-以太网状态管理器的作用)
    - [1.2. 以太网状态管理器在AUTOSAR中的位置](#12-以太网状态管理器在autosar中的位置)
  - [2. 架构设计](#2-架构设计)
    - [2.1. 模块架构](#21-模块架构)
    - [2.2. 接口定义](#22-接口定义)
    - [2.3. 依赖关系](#23-依赖关系)
  - [3. 状态机设计](#3-状态机设计)
    - [3.1. 状态定义](#31-状态定义)
    - [3.2. 状态转换](#32-状态转换)
    - [3.3. 事件处理](#33-事件处理)
  - [4. 通信序列](#4-通信序列)
    - [4.1. 初始化序列](#41-初始化序列)
    - [4.2. 启动通信序列](#42-启动通信序列)
    - [4.3. 链路断开处理序列](#43-链路断开处理序列)
    - [4.4. 关闭通信序列](#44-关闭通信序列)
  - [5. 配置参数](#5-配置参数)
    - [5.1. 主要配置参数](#51-主要配置参数)
    - [5.2. 配置示例](#52-配置示例)
  - [6. 错误处理](#6-错误处理)
    - [6.1. 错误类型](#61-错误类型)
    - [6.2. 错误报告机制](#62-错误报告机制)
  - [7. 总结](#7-总结)
    - [7.1. 优势与特点](#71-优势与特点)
    - [7.2. 应用场景](#72-应用场景)

---

## 1. 概述

### 1.1. 以太网状态管理器的作用

**以太网状态管理器(EthSM)**是AUTOSAR通信栈中的关键组件，负责管理以太网网络通信的状态。它作为通信管理器(ComM)与以太网硬件之间的桥梁，协调控制器和收发器的状态，确保以太网通信的正确建立和关闭。

EthSM的主要职责包括：

- 管理以太网网络的通信状态
- 协调控制器和收发器的状态
- 处理链路状态变化
- 与TCP/IP栈交互
- 向通信管理器报告状态变化

### 1.2. 以太网状态管理器在AUTOSAR中的位置

在AUTOSAR分层架构中，**EthSM**位于**ECU抽象层**，与其他总线状态管理器(如CanSM、LinSM等)处于同一层次。它向上与通信服务层的**通信管理器(ComM)**和**TCP/IP栈(TcpIp)**交互，向下与**以太网接口(EthIf)**交互，后者进一步与微控制器抽象层的**以太网驱动(Eth)**和**以太网收发器驱动(EthTrcv)**通信。

EthSM还与系统服务层的多个模块交互，包括：

- **ECU状态管理器(EcuM)**：负责初始化EthSM
- **BSW模式管理器(BswM)**：接收EthSM的状态通知
- **默认错误跟踪器(DET)**：用于开发阶段的错误检测
- **诊断事件管理器(DEM)**：用于生产阶段的错误报告

---

## 2. 架构设计

### 2.1. 模块架构

以下是AUTOSAR以太网状态管理器的架构图，展示了EthSM与其他AUTOSAR模块的关系：

<img src='./build/../sourceWaterImage/EthernetStateManager_Architecture.png' alt='AUTOSAR以太网状态管理器架构图' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

**图2.1 AUTOSAR以太网状态管理器架构图**

架构图展示了EthSM在AUTOSAR通信栈中的位置及其与其他模块的接口关系。EthSM位于ECU抽象层，连接上层的通信服务和下层的硬件抽象。

### 2.2. 接口定义

EthSM提供和使用的主要接口包括：

- `EthSM_RequestComMode`：由ComM调用，请求更改通信模式
- `ComM_BusSM_ModeIndication`：由EthSM调用，向ComM报告模式变更
- `TcpIp_RequestComMode`：由EthSM调用，请求TCP/IP模式变更
- `EthSM_TcpIpModeIndication`：由TcpIp调用，通知TCP/IP模式变更
- `EthIf_SetControllerMode`：由EthSM调用，设置控制器模式
- `EthSM_TrcvLinkStateChg`：由EthIf调用，通知收发器链路状态变更
- `BswM_EthSM_CurrentState`：由EthSM调用，向BswM报告当前状态
- `EthSM_Init`：由EcuM调用，初始化EthSM模块
- `EthSM_MainFunction`：由SchM调用，执行EthSM的周期性任务

### 2.3. 依赖关系

EthSM依赖于以下模块：

- **ComM**：提供通信模式管理
- **TcpIp**：提供TCP/IP协议栈功能
- **EthIf**：提供以太网控制器和收发器的抽象接口
- **BswM**：接收EthSM状态通知并协调系统行为
- **EcuM**：负责初始化EthSM
- **SchM**：调度EthSM的周期性任务
- **DET**：用于开发阶段的错误检测
- **DEM**：用于生产阶段的错误报告

---

## 3. 状态机设计

### 3.1. 状态定义

AUTOSAR以太网状态管理器实现了一个状态机，用于管理以太网通信的不同状态。以下是状态机图：

<img src='./build/../sourceWaterImage/EthernetStateManager_StateMachine.png' alt='AUTOSAR以太网状态管理器状态机图' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

**图3.1 AUTOSAR以太网状态管理器状态机图**

EthSM状态机定义了以下六个主要状态：

1. **ETHSM_STATE_OFFLINE**：
   - 控制器状态：DOWN
   - 收发器状态：DOWN
   - 链路状态：DOWN
   - TCP/IP状态：OFFLINE
   - ComM状态：NO_COMMUNICATION

2. **ETHSM_STATE_WAIT_TRCVLINK**：
   - 控制器状态：ACTIVE
   - 收发器状态：ACTIVE
   - 链路状态：DOWN
   - TCP/IP状态：OFFLINE
   - ComM状态：NO_COMMUNICATION

3. **ETHSM_STATE_WAIT_ONLINE**：
   - 控制器状态：ACTIVE
   - 收发器状态：ACTIVE
   - 链路状态：ACTIVE
   - TCP/IP状态：OFFLINE
   - ComM状态：NO_COMMUNICATION

4. **ETHSM_STATE_ONLINE**：
   - 控制器状态：ACTIVE
   - 收发器状态：ACTIVE
   - 链路状态：ACTIVE
   - TCP/IP状态：ONLINE
   - ComM状态：FULL_COMMUNICATION

5. **ETHSM_STATE_ONHOLD**：
   - 控制器状态：ACTIVE
   - 收发器状态：ACTIVE
   - 链路状态：DOWN
   - TCP/IP状态：ONLINE
   - ComM状态：FULL_COMMUNICATION

6. **ETHSM_STATE_WAIT_OFFLINE**：
   - 控制器状态：ACTIVE
   - 收发器状态：ACTIVE
   - 链路状态：ACTIVE
   - TCP/IP状态：ONLINE
   - ComM状态：FULL_COMMUNICATION

### 3.2. 状态转换

状态机中的主要转换包括：

1. **初始化**：
   - 系统启动时，EthSM初始化为OFFLINE状态

2. **启动通信**：
   - OFFLINE → WAIT_TRCVLINK：收到ComM的FULL_COMMUNICATION请求
   - WAIT_TRCVLINK → WAIT_ONLINE：收发器链路建立(LINK_STATE_ACTIVE)
   - WAIT_ONLINE → ONLINE：TCP/IP栈上线(TCPIP_STATE_ONLINE)

3. **链路断开**：
   - ONLINE → ONHOLD：收发器链路断开(LINK_STATE_DOWN)
   - ONHOLD → ONLINE：收发器链路恢复(LINK_STATE_ACTIVE)

4. **关闭通信**：
   - ONLINE → WAIT_OFFLINE：收到ComM的NO_COMMUNICATION请求
   - WAIT_OFFLINE → OFFLINE：TCP/IP栈下线(TCPIP_STATE_OFFLINE)

### 3.3. 事件处理

EthSM状态机响应以下主要事件：

- `EthSM_RequestComMode`：由ComM调用，请求更改通信模式
- `EthSM_TrcvLinkStateChg`：由EthIf调用，通知收发器链路状态变更
- `EthSM_TcpIpModeIndication`：由TcpIp调用，通知TCP/IP模式变更

每个事件触发特定的状态转换和相应的动作，如设置控制器模式、请求TCP/IP模式变更、通知BswM当前状态等。

---

## 4. 通信序列

### 4.1. 初始化序列

以下是AUTOSAR以太网状态管理器的通信序列图，展示了不同模块之间的交互：

<img src='./build/../sourceWaterImage/EthernetStateManager_Sequence.png' alt='AUTOSAR以太网状态管理器通信序列图' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

**图4.1 AUTOSAR以太网状态管理器通信序列图**

初始化序列描述了系统启动时EthSM的初始化过程：

1. ComM调用`EthSM_RequestComMode(COMM_NO_COMMUNICATION)`
2. EthSM调用`EthIf_SetControllerMode(ETH_MODE_DOWN)`
3. EthIf调用`Eth_SetControllerMode(ETH_MODE_DOWN)`

## 完整文章内容请移步我的博客专栏@https://blog.csdn.net/zhangkaidewd/category_12910985.html
## 内有更多相关精彩文章免费阅读! 谢谢您的支持!
