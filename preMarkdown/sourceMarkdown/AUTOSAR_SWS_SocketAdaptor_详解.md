# AUTOSAR Socket Adaptor (SoAd) 模块详解

<div style='text-align:center; font-style:italic; color:#666;'>AUTOSAR通信栈核心组件详细解析</div>

## 目录

- [1. 概述](#1-概述)
- [2. 架构设计](#2-架构设计)
  - [2.1. SoAd模块架构](#21-soad模块架构)
  - [2.2. 配置模型](#22-配置模型)
- [3. 功能实现](#3-功能实现)
  - [3.1. 数据流](#31-数据流)
  - [3.2. 状态机](#32-状态机)
  - [3.3. 操作序列](#33-操作序列)
- [4. 总结](#4-总结)

---

## 1. 概述

**Socket Adaptor (SoAd)** 是AUTOSAR通信栈中的关键组件，它在AUTOSAR PDU路由层和TCP/IP协议栈之间提供了一个适配层。SoAd模块负责管理Socket连接，并将上层应用的PDU（协议数据单元）映射到底层的Socket通信。

SoAd模块支持以下主要功能：

- 在AUTOSAR PDU和TCP/IP Socket之间建立映射
- 管理Socket连接的建立和维护
- 支持PDU路由和多路复用
- 提供IF-PDU和TP-PDU两种API
- 支持路由组管理
- 支持TCP和UDP协议
- 支持IPv4和IPv6

作为通信栈的中间层，SoAd模块向上为各种AUTOSAR应用模块（如诊断、网络管理、服务发现等）提供服务，向下与TCP/IP模块交互，实现网络通信功能。

---

## 2. 架构设计

### 2.1. SoAd模块架构

<img src='../sourceWaterImage/SoAd_Architecture.png' alt='AUTOSAR SoAd模块架构' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

#### 2.1.1. 架构概述

**SoAd模块架构**图展示了Socket Adaptor在AUTOSAR通信栈中的位置和内部组件结构。该架构图清晰地描述了SoAd模块如何连接上层应用模块和底层TCP/IP协议栈。

架构图主要包含以下几个部分：

1. **上层模块**：
   - **PDU Router (PduR)**：负责在不同通信接口间路由PDU
   - **UDP Network Management (UdpNm)**：基于UDP的网络管理
   - **Service Discovery (Sd)**：服务发现模块
   - **XCP on Ethernet (Xcp)**：通过以太网实现的XCP协议
   - **Diagnostics over IP (DoIP)**：基于IP的诊断协议

2. **Socket Adaptor (SoAd)**：核心适配层，包含以下内部组件：
   - **PDU路由**：负责PDU的路由和分发
   - **Socket连接管理**：管理Socket连接的生命周期
   - **PDU Header处理**：处理PDU头部信息
   - **路由组管理**：管理PDU路由组

3. **TCP/IP协议栈**：
   - **TCP/IP模块**：实现TCP/IP协议族
   - **以太网驱动**：与硬件交互的驱动层

4. **接口定义**：
   - **IF-PDU API**：用于非分段PDU传输的接口
   - **TP-PDU API**：用于分段PDU传输的接口
   - **控制API**：用于控制Socket连接和路由组
   - **Socket API**：与TCP/IP模块交互的接口
   - **以太网接口**：与硬件交互的接口

#### 2.1.2. 关键特性

SoAd模块架构具有以下关键特性：

- **模块化设计**：清晰的组件划分，便于维护和扩展
- **标准化接口**：提供标准的AUTOSAR接口，确保互操作性
- **双向通信**：支持上行和下行数据流
- **多协议支持**：同时支持TCP和UDP协议
- **灵活配置**：通过配置可以适应不同的应用场景

#### 2.1.3. 接口交互

架构图中的箭头表示模块间的交互关系：

- 上层模块通过IF-PDU API、TP-PDU API和控制API与SoAd交互
- SoAd通过Socket API与TCP/IP模块交互
- TCP/IP模块通过以太网接口与硬件交互

这种分层设计使得各模块职责明确，同时提供了良好的扩展性和可维护性。

### 2.2. 配置模型

<img src='../sourceWaterImage/SoAd_ConfigurationModel.png' alt='AUTOSAR SoAd模块配置模型' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

#### 2.2.1. 配置模型概述

**SoAd配置模型**图展示了Socket Adaptor模块的配置结构，描述了各配置参数之间的关系。这个模型定义了如何配置SoAd模块以满足不同的应用需求。

配置模型主要包含以下几个部分：

1. **SoAd**：顶层配置容器
   - 包含一个`SoAdGeneral`配置
   - 包含多个`SoAdBswModules`引用
   - 包含多个Socket连接组和路由配置

2. **SoAdGeneral**：通用配置
   - 错误检测开关
   - 版本信息API开关
   - 路由组配置

3. **Socket连接配置**：
   - **`SoAdSocketConnectionGroup`**：Socket连接组
   - **`SoAdSocketConnection`**：单个Socket连接配置
   - **`SoAdSocketProtocol`**：协议选择(TCP/UDP)
   - **`SoAdSocketRemoteAddress`**：远程地址配置

4. **路由配置**：
   - **`SoAdSocketRoute`**：Socket到PDU的路由
   - **`SoAdPduRoute`**：PDU到Socket的路由
   - **`SoAdRoutingGroup`**：路由组配置

#### 2.2.2. 配置参数详解

配置模型中的主要参数包括：

1. **Socket连接参数**：
   - **`SoAdSocketId`**：Socket标识符
   - **`SoAdSocketLocalPort`**：本地端口号
   - **`SoAdSocketProtocol`**：使用的协议(TCP/UDP)
   - **`SoAdSocketAutomaticSoConSetup`**：是否自动建立连接
   - **TCP特有参数**：如`TcpNoDelay`、`KeepAlive`等
   - **UDP特有参数**：如`ListenOnly`、超时设置等

2. **路由参数**：
   - **`SoAdSocketRouteId`/`SoAdPduRouteId`**：路由标识符
   - **`SoAdRxPduRef`/`SoAdTxPduRef`**：PDU引用
   - **`SoAdRxUpperLayerType`/`SoAdTxUpperLayerType`**：上层接口类型(IF/TP)
   - **`SoAdRxPduHeaderId`/`SoAdTxPduHeaderId`**：PDU头部标识符

3. **路由组参数**：
   - **`SoAdRoutingGroupId`**：路由组标识符
   - **`SoAdRoutingGroupIsEnabledAtInit`**：初始化时是否启用

#### 2.2.3. 配置关系

配置模型中的关系表示了各配置项之间的依赖和包含关系：

- SoAd包含一个`SoAdGeneral`和多个其他配置项
- `SoAdSocketConnectionGroup`包含多个`SoAdSocketConnection`
- `SoAdSocketConnection`包含一个`SoAdSocketProtocol`和可选的`SoAdSocketRemoteAddress`
- `SoAdSocketRoute`和`SoAdPduRoute`分别包含对应的目标配置

这种结构化的配置模型使得SoAd模块可以灵活地适应不同的应用场景，同时保持配置的一致性和可维护性。

---

## 3. 功能实现

### 3.1. 数据流

<img src='../sourceWaterImage/SoAd_DataFlow.png' alt='AUTOSAR SoAd模块数据流' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

#### 3.1.1. 数据流概述

**SoAd数据流**图展示了数据在AUTOSAR通信栈各层之间的流动路径，清晰地描述了从上层应用到网络硬件的数据传输过程，以及反向的接收过程。

数据流图主要包含以下几个部分：

1. **发送流程**（下行数据流）：
   - 上层模块通过`SoAd_IfTransmit`或`SoAd_TpTransmit`发送PDU
   - SoAd模块处理PDU并调用`TcpIp_UdpTransmit`或`TcpIp_TcpTransmit`
   - TCP/IP模块将数据发送到以太网硬件

2. **接收流程**（上行数据流）：
   - 以太网硬件接收数据帧
   - TCP/IP模块处理数据并调用`SoAd_RxIndication`
   - SoAd模块处理数据并调用上层模块的接收函数

3. **控制流**：
   - 上层模块控制Socket连接（开启/关闭）
   - 上层模块设置远程地址
   - 上层模块控制路由组状态
   - TCP/IP模块通知连接状态变更
   - TCP/IP模块通知IP地址分配变更

#### 3.1.2. 发送流程详解

发送流程的详细步骤如下：

1. 上层模块（如PduR、UdpNm、Sd等）通过IF-API或TP-API请求发送PDU
2. SoAd根据PDU路由配置找到对应的Socket连接
3. SoAd可能根据配置添加PDU头部
4. SoAd调用TcpIp模块的传输函数（UDP或TCP）
5. 数据通过以太网硬件发送出去

#### 3.1.3. 接收流程详解

接收流程的详细步骤如下：

1. 以太网硬件接收数据帧
2. TCP/IP模块处理协议并调用`SoAd_RxIndication`
3. SoAd根据Socket路由配置找到对应的上层模块
4. SoAd可能解析PDU头部
5. SoAd调用上层模块的接收函数（IF或TP类型）

#### 3.1.4. 控制流详解

除了数据传输，SoAd还支持多种控制操作：

- **连接管理**：通过`SoAd_OpenSoCon`和`SoAd_CloseSoCon`控制Socket连接
- **地址配置**：通过`SoAd_SetRemoteAddr`设置远程地址
- **路由控制**：通过`SoAd_SetRoutingGroupState`控制路由组状态
- **状态通知**：TCP/IP模块通过回调函数通知SoAd连接状态和地址变更

这种完整的数据流设计确保了数据能够在AUTOSAR通信栈的各层之间高效、可靠地传输。

### 3.2. 状态机

<img src='../sourceWaterImage/SoAd_StateMachine.png' alt='AUTOSAR SoAd模块状态机' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

#### 3.2.1. 状态机概述

**SoAd状态机**图展示了Socket连接的生命周期和状态转换，描述了连接如何在不同状态之间转换，以及触发这些转换的事件和条件。

状态机主要包含以下几个状态：

1. **`SOAD_SOCON_OFFLINE`**：离线状态
   - 初始状态，Socket未连接
   - 内部包含"等待开启"和"准备开启"子状态

2. **`SOAD_SOCON_RECONNECT`**：重连状态
   - 尝试建立Socket连接
   - 内部包含"准备重连"和"重连中"子状态

3. **`SOAD_SOCON_ONLINE`**：在线状态
   - Socket连接已建立
   - 内部包含"连接建立"和"数据传输"子状态


## 完整文章内容请移步我的博客专栏@https://blog.csdn.net/zhangkaidewd/category_12910985.html
## 内有更多相关精彩文章免费阅读! 谢谢您的支持!
