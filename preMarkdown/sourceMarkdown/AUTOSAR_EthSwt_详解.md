# AUTOSAR EthernetSwitchDriver详解文档

<div style='text-align:center; font-style:italic; color:#666;'>AUTOSAR以太网交换机驱动详细解析</div>

## 目录

- [1. 概述](#1-概述)
- [2. 架构](#2-架构)
  - [2.1 架构组成部分](#21-架构组成部分)
  - [2.2 模块交互关系](#22-模块交互关系)
  - [2.3 架构特点](#23-架构特点)
- [3. 配置模型](#3-配置模型)
  - [3.1 配置结构](#31-配置结构)
  - [3.2 配置容器](#32-配置容器)
  - [3.3 配置参数](#33-配置参数)
- [4. 初始化和配置流程](#4-初始化和配置流程)
  - [4.1 初始化阶段](#41-初始化阶段)
  - [4.2 端口配置阶段](#42-端口配置阶段)
  - [4.3 VLAN配置阶段](#43-vlan配置阶段)
  - [4.4 端口镜像配置阶段](#44-端口镜像配置阶段)
- [5. 状态机](#5-状态机)
  - [5.1 驱动状态机](#51-驱动状态机)
  - [5.2 端口状态机](#52-端口状态机)
  - [5.3 VLAN配置状态](#53-vlan配置状态)
  - [5.4 端口镜像状态](#54-端口镜像状态)
  - [5.5 错误处理状态](#55-错误处理状态)
- [6. 硬件变体](#6-硬件变体)
  - [6.1 硬件变体1：集成交换机 + 独立PHY](#61-硬件变体1集成交换机--独立phy)
  - [6.2 硬件变体2：集成PHY的交换机](#62-硬件变体2集成phy的交换机)
  - [6.3 硬件变体3：外部交换机 + 外部PHY](#63-硬件变体3外部交换机--外部phy)
  - [6.4 硬件变体比较](#64-硬件变体比较)
- [7. API接口](#7-api接口)
  - [7.1 初始化和版本信息API](#71-初始化和版本信息api)
  - [7.2 交换机控制API](#72-交换机控制api)
  - [7.3 端口控制API](#73-端口控制api)
  - [7.4 VLAN配置API](#74-vlan配置api)
  - [7.5 端口镜像API](#75-端口镜像api)
  - [7.6 统计和诊断API](#76-统计和诊断api)
  - [7.7 时间戳API](#77-时间戳api)
- [8. 总结](#8-总结)
  - [8.1 EthernetSwitchDriver的主要特点](#81-ethernetswitchdriver的主要特点)
  - [8.2 应用场景](#82-应用场景)
  - [8.3 未来发展趋势](#83-未来发展趋势)

---

## 1. 概述
AUTOSAR EthernetSwitchDriver（简称EthSwt）是AUTOSAR架构中的一个重要模块，负责管理和控制车载以太网交换机。它提供了一套标准化的接口，使上层软件能够配置和控制以太网交换机的各种功能，如端口管理、VLAN配置、端口镜像等。
EthernetSwitchDriver模块位于AUTOSAR基础软件层的通信服务子层，与EthIf（以太网接口）模块紧密协作，共同支持车载以太网通信。该模块的主要目标是提供一个硬件无关的接口，使应用软件能够统一地访问不同供应商的以太网交换机硬件。
## 2. 架构
EthernetSwitchDriver在AUTOSAR架构中扮演着连接上层软件与以太网交换机硬件的桥梁角色。下图展示了EthSwt模块的架构及其与其他模块的关系：

<img src='./EthSwt_Architecture.png' alt='AUTOSAR EthernetSwitchDriver架构' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

### 2.1 架构组成部分
EthernetSwitchDriver架构由以下主要部分组成：
1. **应用层**：包含使用以太网通信的应用软件组件（SWC）
2. **RTE层**：运行时环境，负责连接应用层和基础软件层
3. **基础软件层**：包含多个子层，其中EthSwt位于ECU抽象层
### 2.2 模块交互关系
EthernetSwitchDriver与其他AUTOSAR模块的交互关系如下：
1. **与EthIf模块的交互**：
   - EthIf通过EthIf_Switch接口调用EthSwt的功能
   - EthSwt向EthIf提供交换机控制和状态信息
2. **与EthSM模块的交互**：
   - EthSM（以太网状态管理器）负责协调EthSwt和EthTrcv的状态
   - 确保以太网通信栈各组件状态的一致性
3. **与硬件层的交互**：
   - EthSwt通过SPI或MDIO驱动与交换机硬件通信
   - 支持不同的硬件接口和通信协议
### 2.3 架构特点
EthernetSwitchDriver架构具有以下特点：
1. **模块化设计**：
   - 清晰的接口定义
   - 与其他模块的松耦合
2. **硬件抽象**：
   - 屏蔽底层硬件差异
   - 支持多种交换机硬件变体
3. **标准化接口**：
   - 符合AUTOSAR规范
   - 提供统一的API集合
4. **功能完整性**：
   - 支持交换机配置和控制
   - 支持VLAN和端口镜像
   - 提供统计和诊断功能
EthernetSwitchDriver架构设计遵循AUTOSAR的分层原则，确保了软件的可移植性和可重用性，同时提供了对底层硬件的完整控制能力。
## 3. 配置模型
EthernetSwitchDriver模块的配置模型定义了如何配置和参数化交换机驱动。下图展示了EthSwt的配置结构和主要数据类型：

<img src='./EthSwt_ConfigModel.png' alt='AUTOSAR EthernetSwitchDriver配置模型' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

### 3.1 配置结构
EthernetSwitchDriver的配置结构采用了AUTOSAR标准的分层容器模式，主要包括以下层次结构：
1. **顶层容器**：EthSwt
   - 包含全局配置和多个配置集合
   - 支持多个交换机实例的配置
2. **配置集合**：EthSwtConfig
   - 包含特定配置变体的所有设置
   - 支持预编译和后期构建配置
3. **功能配置容器**：
   - 交换机配置（EthSwtSwitchConfig）
   - 端口配置（EthSwtPortConfig）
   - VLAN配置（EthSwtVlanConfig）
   - 端口镜像配置（EthSwtPortMirrorConfig）
   - 端口限速配置（EthSwtPortPolicerConfig）
### 3.2 配置容器
EthernetSwitchDriver的主要配置容器包括：
1. **EthSwtGeneral**：
   - 包含模块级别的全局配置参数
   - 控制开发错误检测、版本信息API等功能
   - 设置主函数周期和模块索引
2. **EthSwtSwitchConfig**：
   - 定义交换机实例的基本属性
   - 配置交换机MAC地址
   - 指定硬件接口（SPI或MDIO）
3. **EthSwtPortConfig**：
   - 配置交换机端口的属性
   - 设置端口MAC地址和PHY地址
   - 配置默认VLAN ID和优先级
   - 关联以太网收发器（EthTrcv）
4. **EthSwtVlanConfig**：
   - 定义VLAN配置
   - 设置VLAN ID和优先级
   - 配置端口成员关系
5. **EthSwtPortMirrorConfig**：
   - 配置端口镜像功能
   - 指定源端口和目标端口
   - 设置镜像方向（入口、出口或双向）
6. **EthSwtPortPolicerConfig**：
   - 配置端口限速功能
   - 设置带宽限制和突发大小
### 3.3 配置参数
EthernetSwitchDriver的关键配置参数包括：
1. **开发支持参数**：
   - `EthSwtDevErrorDetect`：启用/禁用开发错误检测
   - `EthSwtVersionInfoApi`：启用/禁用版本信息API
2. **交换机参数**：
   - `EthSwtSwitchIdx`：交换机索引
   - `EthSwtSwitchMacAddress`：交换机MAC地址
   - `EthSwtMdioSupport`：是否支持MDIO接口
3. **端口参数**：
   - `EthSwtPortIdx`：端口索引
   - `EthSwtPortPhyAddress`：PHY地址
   - `EthSwtPortMacAddress`：端口MAC地址
   - `EthSwtPortDefaultVlanId`：默认VLAN ID
   - `EthSwtPortIngressDropUntagged`：是否丢弃无标签帧
   - `EthSwtPortIngressDefaultPriority`：默认入口优先级
4. **VLAN参数**：
   - `EthSwtVlanId`：VLAN标识符
   - `EthSwtVlanPriority`：VLAN优先级
   - `EthSwtVlanPortType`：端口VLAN类型（`UNAWARE`/`UNTAGGED`/`TAGGED`）
5. **端口镜像参数**：
   - `EthSwtPortMirrorDirection`：镜像方向（`INGRESS`/`EGRESS`/`BOTH`）
EthernetSwitchDriver的配置模型设计灵活，能够适应不同的硬件平台和应用需求，同时保持了与AUTOSAR标准的一致性。
## 4. 初始化和配置流程
EthernetSwitchDriver的初始化和配置流程定义了模块如何启动、配置交换机端口、设置VLAN和配置端口镜像功能。下图展示了这些流程的详细步骤：

<img src='./EthSwt_Initialization.png' alt='AUTOSAR EthernetSwitchDriver初始化和配置流程' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

### 4.1 初始化阶段
初始化阶段是EthernetSwitchDriver启动的第一步，主要包括以下步骤：
1. **调用初始化函数**：
   - ECU管理模块（EcuM）调用`EthSwt_Init(ConfigPtr)`函数
   - 传入配置指针，指向预定义的配置数据
2. **初始化内部变量**：
   - 初始化所有全局变量和内部状态
   - 设置默认值和初始状态
3. **初始化硬件**：
   - 与交换机硬件建立通信
   - 执行基本的硬件初始化操作
   - 配置交换机的基本参数
4. **设置驱动状态**：
   - 将驱动状态设置为`ETHSWT_STATE_INIT`
   - 表示驱动已初始化完成，可以接受其他API调用
5. **返回状态**：
   - 向调用者返回初始化结果（`E_OK`或`E_NOT_OK`）
初始化阶段遵循AUTOSAR规范SWS_EthSwt_00131的要求，确保驱动在使用前正确初始化。
### 4.2 端口配置阶段
端口配置阶段负责设置交换机端口的工作模式，主要包括以下步骤：
1. **调用端口模式设置函数**：
   - 以太网接口（EthIf）调用`EthSwt_SetSwitchPortMode(SwitchIdx, PortIdx, Mode)`
   - 指定交换机索引、端口索引和目标模式
2. **参数验证**：
   - 检查驱动状态是否为`ETHSWT_STATE_INIT`
   - 验证交换机索引和端口索引的有效性
   - 检查模式参数是否有效
3. **配置关联的收发器**：
   - 如果端口关联了以太网收发器（EthTrcv）
   - 调用`EthTrcv_SetTransceiverMode`同步配置收发器模式
   - 确保物理层和数据链路层状态一致
4. **配置交换机端口**：
   - 通过硬件接口配置交换机端口模式
   - 设置端口为活动（`ACTIVE`）或关闭（`DOWN`）状态
   - 向调用者返回配置结果
端口配置阶段遵循AUTOSAR规范SWS_EthSwt_00012的要求，确保端口模式设置的正确性。
### 4.3 VLAN配置阶段
VLAN配置阶段负责设置交换机的虚拟局域网，主要包括以下步骤：
1. **调用VLAN配置函数**：
   - 以太网接口调用`EthSwt_SetVlanPort(SwitchIdx, VlanIdx, PortIdx, PortType)`
   - 指定交换机索引、VLAN索引、端口索引和端口类型
2. **参数验证**：
   - 验证所有参数的有效性
   - 检查VLAN索引是否在配置范围内
   - 验证端口类型是否为有效值（`UNAWARE`/`UNTAGGED`/`TAGGED`）
3. **配置VLAN成员关系**：
   - 通过硬件接口配置端口的VLAN成员关系
   - 设置端口如何处理VLAN标签
4. **更新内部配置**：
   - 更新驱动内部的VLAN配置数据
   - 保持配置状态的一致性
VLAN配置阶段使交换机能够支持虚拟局域网功能，实现网络流量的隔离和优先级控制。
### 4.4 端口镜像配置阶段
端口镜像配置阶段负责设置交换机的端口镜像功能，主要包括以下步骤：
1. **调用端口镜像函数**：
   - 以太网接口调用`EthSwt_SetPortMirror(SwitchIdx, DestPortIdx, SrcPortIdx, State)`
   - 指定交换机索引、目标端口、源端口和状态
2. **参数验证**：
   - 检查端口索引是否在配置范围内
   - 验证状态参数是否有效
3. **配置镜像关系**：
   - 通过硬件接口配置端口镜像关系
   - 设置源端口流量如何镜像到目标端口
4. **更新影子缓冲区**：
   - 更新驱动内部的镜像配置数据
   - 保持配置的持久性
端口镜像配置阶段使交换机能够支持流量监控和诊断功能，对网络故障排查和性能分析非常有用。
EthernetSwitchDriver的初始化和配置流程设计遵循AUTOSAR的标准接口定义，确保了模块的可移植性和互操作性，同时提供了对交换机功能的全面控制。
## 5. 状态机
EthernetSwitchDriver的状态机定义了模块和其管理的交换机端口的各种状态及其转换关系。下图展示了EthSwt的状态机模型：

<img src='./EthSwt_StateMachine.png' alt='AUTOSAR EthernetSwitchDriver状态机' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

### 5.1 驱动状态机
EthernetSwitchDriver的主状态机包含两个基本状态：
1. **未初始化状态（`ETHSWT_STATE_UNINIT`）**：
   - 驱动刚加载但尚未初始化
   - 此状态下大多数API函数不可用
   - 只有初始化函数可以被调用
2. **已初始化状态（`ETHSWT_STATE_INIT`）**：
   - 驱动已成功初始化
   - 所有API函数可用
   - 可以执行交换机和端口配置操作
状态转换：
- 从`UNINIT`到`INIT`：通过调用`EthSwt_Init()`函数实现
- 没有从`INIT`回到`UNINIT`的标准转换（除非重启系统）
### 5.2 端口状态机
交换机端口有自己的状态机，包含以下状态：
1. **端口关闭状态（`ETHSWT_PORT_STATE_DOWN`）**：
   - 端口不发送或接收数据
   - 物理层可能仍然活动
   - 端口配置保持不变
2. **端口活动状态（`ETHSWT_PORT_STATE_ACTIVE`）**：
   - 端口可以发送和接收数据
   - 参与VLAN通信
   - 可以作为镜像源或目标
状态转换：
- 从`DOWN`到`ACTIVE`：通过调用`EthSwt_SetSwitchPortMode(ACTIVE)`实现
- 从`ACTIVE`到`DOWN`：通过调用`EthSwt_SetSwitchPortMode(DOWN)`实现
端口状态机在驱动初始化状态（`ETHSWT_STATE_INIT`）下运行，每个端口可以独立切换状态。
### 5.3 VLAN配置状态
VLAN配置有以下状态：
1. **未配置状态**：
   - VLAN尚未配置
   - 端口使用默认VLAN设置
2. **已配置状态**：
   - VLAN已配置
   - 端口按照配置的VLAN规则处理数据帧
状态转换：
- 从未配置到已配置：通过调用`EthSwt_SetVlanPort()`实现
- 修改配置：通过再次调用`EthSwt_SetVlanPort()`实现
- 移除配置：通过调用`EthSwt_SetVlanPort()`并指定特殊参数实现
### 5.4 端口镜像状态
端口镜像功能有以下状态：
1. **镜像禁用状态（`ETHSWT_MIRROR_DISABLED`）**：
   - 端口镜像功能关闭
   - 源端口流量不会被复制到目标端口
2. **镜像启用状态（`ETHSWT_MIRROR_ENABLED`）**：
   - 端口镜像功能开启
   - 源端口流量被复制到目标端口
   - 可配置镜像方向（入口/出口/双向）
状态转换：
- 从`DISABLED`到`ENABLED`：通过调用`EthSwt_SetPortMirror(ENABLE)`实现
- 从`ENABLED`到`DISABLED`：通过调用`EthSwt_SetPortMirror(DISABLE)`实现
### 5.5 错误处理状态
错误处理状态机包含以下状态：
1. **检测到错误状态**：
   - 检测到无效参数、无效状态调用、硬件通信错误或配置错误
   - 触发错误处理流程
2. **报告错误状态**：
   - 通过开发错误检测模块（Det）报告错误
   - 调用`Det_ReportError()`函数
3. **恢复操作状态**：
   - 执行错误恢复操作
   - 尝试恢复到正常状态
状态转换：
- 从检测到错误到报告错误：自动转换
- 从报告错误到恢复操作：自动转换
- 从恢复操作到初始化状态：恢复完成后转换
EthernetSwitchDriver的状态机设计确保了模块在各种操作条件下的正确行为，并提供了清晰的状态转换路径和错误处理机制。
## 6. 硬件变体
EthernetSwitchDriver支持多种硬件变体，以适应不同的车载网络架构和硬件实现。下图展示了EthSwt支持的三种主要硬件变体：

<img src='./EthSwt_HardwareVariants.png' alt='AUTOSAR EthernetSwitchDriver硬件变体' style='max-width:800px; border:1px solid #ddd; border-radius:4px; padding:5px; display:block; margin:20px auto;' />

### 6.1 硬件变体1：集成交换机 + 独立PHY
第一种硬件变体特点是交换机集成在微控制器中，而PHY设备是独立的外部组件。
1. **架构组成**：
   - 微控制器内部集成交换机
   - 外部独立PHY设备（可来自不同供应商）
   - 通过MII和MDIO接口连接交换机和PHY
2. **工作原理**：
   - EthSwt驱动直接控制微控制器内部的交换机
   - 交换机通过MII/MDIO接口与外部PHY通信
   - 每个PHY设备负责一个物理端口的信号处理
3. **优势**：
   - 交换机集成在微控制器中，减少外部组件
   - 简化PCB设计和布线
   - 降低系统成本
4. **劣势**：
   - 需要管理多个PHY供应商
   - PHY配置和管理相对复杂
   - 微控制器选择受限于内置交换机功能
### 6.2 硬件变体2：集成PHY的交换机
第二种硬件变体特点是使用带有集成PHY的外部交换机芯片。
1. **架构组成**：
   - 微控制器不包含交换机功能
   - 外部交换机芯片集成了PHY功能
   - 通过MDIO或SPI接口连接微控制器和交换机

2. **工作原理**：
   - EthSwt驱动通过MDIO或SPI接口控制外部交换机
   - 交换机内部集成的PHY直接处理物理层信号
   - 单一芯片提供完整的交换和PHY功能

3. **优势**：
   - 硬件架构简单，PHY和交换机集成
   - 减少组件数量和接口
   - 简化系统集成和测试

4. **劣势**：
   - 灵活性较低，依赖单一组件
   - 单点故障风险增加

## 完整文章内容请移步我的博客专栏@https://blog.csdn.net/zhangkaidewd/category_12910985.html
## 内有更多相关精彩文章免费阅读! 谢谢您的支持!
