# PlantUML 模板指南

本文档总结了 AUTOSAR 相关 PlantUML 图表的格式和构建风格，可作为创建新 PlantUML 图表的模板参考。

## 1. 通用格式和样式

所有 PlantUML 文件都遵循以下通用格式：

```plantuml
@startuml
!pragma encoding utf8

' 图表标题和描述
skinparam backgroundColor white
skinparam defaultFontName Microsoft YaHei
skinparam titleBorderRoundCorner 15
skinparam titleBorderThickness 2
skinparam titleBorderColor black
skinparam titleBackgroundColor LightBlue
skinparam arrowColor #4D4D4D
' 其他样式设置...

title 图表标题

' 图表内容...

@enduml
```

### 1.1 通用样式设置

- 使用 `!pragma encoding utf8` 确保正确处理中文字符
- 设置白色背景 `skinparam backgroundColor white`
- 使用微软雅黑字体 `skinparam defaultFontName Microsoft YaHei`
- 标题样式美化：
  - 圆角边框 `skinparam titleBorderRoundCorner 15`
  - 边框粗细 `skinparam titleBorderThickness 2`
  - 边框颜色 `skinparam titleBorderColor black`
  - 背景颜色 `skinparam titleBackgroundColor LightBlue`
- 箭头颜色统一为深灰色 `skinparam arrowColor #4D4D4D`
- 为每个图表添加清晰的标题 `title 图表标题`
- 使用注释说明图表的主要部分和功能
- 在图表末尾添加图例说明 `legend right ... endlegend`

### 1.2 中文字体支持配置

为了确保中文字符能够正确显示而不是显示为方框，必须添加以下中文字体配置：

```plantuml
' 中文字体支持配置
skinparam defaultFontName Microsoft YaHei
skinparam defaultFontSize 12
skinparam ArrowFontName Microsoft YaHei
skinparam StateFontName Microsoft YaHei
skinparam NoteFontName Microsoft YaHei
skinparam TitleFontName Microsoft YaHei
skinparam defaultTextAlignment center
```

这些配置包括：
- 将默认字体设置为支持中文的**微软雅黑**（Microsoft YaHei）
- 为不同元素分别设置中文字体：
  - 箭头标签字体 `ArrowFontName`
  - 状态名称字体 `StateFontName`
  - 注释文本字体 `NoteFontName`
  - 标题字体 `TitleFontName`
- 设置合适的字体大小和文本对齐方式

每个PlantUML文件都应在`@startuml`后立即添加这些配置，以确保中文能够正确显示。

### 1.3 色彩方案

AUTOSAR 图表使用一致的色彩方案，主要包括：

- **蓝色系**：用于主要元素
  - 浅蓝色背景 `#DAE8FC`，蓝色边框 `#6C8EBF`：类、组件等主要元素
  - 更浅的蓝色 `#E1F5FE`，浅蓝边框 `#81D4FA`：包、分组等容器元素
- **黄色系**：用于注释
  - 浅黄色背景 `#FFF2CC`，黄色边框 `#D6B656`：注释框
- **绿色系**：用于特定层或模块
  - 浅绿色背景 `#E8F5E9`：基础模块或底层组件
- **紫色系**：用于特定层或模块
  - 浅紫色背景 `#F3E5F5`：网络层或特殊组件
- **米色系**：用于特定层或模块
  - 浅米色背景 `#FFFDE7`：应用层或顶层组件

### 1.4 颜色优化标准

以下是颜色优化的标准和最佳实践，可用于统一所有图表的视觉风格：

```plantuml
' 颜色优化标准
skinparam {
  ArrowColor #4D4D4D
  ComponentBorderColor #6C8EBF
  InterfaceBorderColor #6C8EBF
  PackageBorderColor #81D4FA
  PackageBackgroundColor #E1F5FE
  BackgroundColor white
  ClassBackgroundColor #DAE8FC
  ComponentBackgroundColor #DAE8FC
}

' 层次化颜色方案
package "应用层" #FFFDE7 {
  component "应用组件" #DAE8FC
}

package "中间层" #E8F5E9 {
  component "中间组件" #DAE8FC
}

package "底层" #F3E5F5 {
  component "底层组件" #DAE8FC
}

' 注释颜色标准
note right of 组件名称 #FFF2CC {
  注释内容
}
```

颜色优化的关键点：

1. **统一边框颜色**：
   - 组件边框使用蓝色 `#6C8EBF`
   - 接口边框使用蓝色 `#6C8EBF`
   - 包边框使用浅蓝色 `#81D4FA`

2. **统一背景颜色**：
   - 组件和类使用蓝色背景 `#DAE8FC`
   - 包使用浅蓝色背景 `#E1F5FE`

3. **层次区分**：
   - 应用层使用米色 `#FFFDE7`
   - 中间层/基础层使用绿色 `#E8F5E9`
   - 网络/服务层使用紫色 `#F3E5F5`

4. **注释和图例**：
   - 注释使用黄色背景 `#FFF2CC`
   - 注释推荐使用大括号简洁语法 `note #FFF2CC { 内容 }`
   - 每个复杂图表添加包含标题和说明的图例

5. **箭头和连接线**：
   - 使用深灰色 `#4D4D4D` 作为箭头颜色
   - 设置适当的箭头粗细 `ArrowThickness 1.5`

### 1.5 批量样式设置

可以使用分组方式设置多个相关参数，提高代码可读性：

```plantuml
skinparam class {
  BackgroundColor #DAE8FC
  BorderColor #6C8EBF
  FontStyle bold
}

skinparam note {
  BackgroundColor #FFF2CC
  BorderColor #D6B656
}
```

## 2. 类图模板

类图用于描述模块的配置结构、数据模型和静态关系。

```plantuml
@startuml
!pragma encoding utf8

' AUTOSAR 模块配置模型
skinparam backgroundColor white
skinparam defaultFontName Microsoft YaHei
skinparam classAttributeIconSize 0
skinparam packageStyle rectangle

skinparam class {
  BackgroundColor #DAE8FC
  BorderColor #6C8EBF
  FontStyle bold
}

skinparam package {
  BackgroundColor #E1F5FE
  BorderColor #81D4FA
}

skinparam note {
  BackgroundColor #FFF2CC
  BorderColor #D6B656
}

skinparam title {
  BorderRoundCorner 15
  BorderThickness 2
  BorderColor black
  BackgroundColor LightBlue
}

skinparam arrowColor #4D4D4D

title AUTOSAR XXX模块配置模型

package "模块包" {
  ' 可以使用 together 将相关类放在一起
  together {
    class "MainClass" as MainClass {
      +属性1 : 类型
      +属性2 : 类型
      +属性3[] : 类型
    }
    
    class "SubClass" as SubClass {
      +属性1 : 类型
      +属性2 : enum {值1, 值2, 值3}
      +属性3 : 类型
      +引用属性[] : reference
    }
  }
  
  ' 另一组相关类
  together {
    class "OtherClass" as OtherClass {
      +属性1 : 类型
      +属性2 : 类型
    }
  }
}

' 定义关系
MainClass "1" *-- "1" SubClass : 包含
MainClass "1" *-- "*" OtherClass : 包含
SubClass <|-- SpecializedClass : 继承
Class1 "1" o-- "*" Class2 : 引用

' 添加注释
note bottom of MainClass
  主类说明:
  - 功能点1
  - 功能点2
  - 功能点3
end note

' 添加图例
legend right
  <b>类图关系说明</b>
  *-- 组合关系
  o-- 聚合关系
  <|-- 继承关系
  --> 关联关系
endlegend

@enduml
```

### 2.1 类图样式特点

- 使用 `skinparam classAttributeIconSize 0` 隐藏属性图标
- 类样式设置使用分组方式：
  ```
  skinparam class {
    BackgroundColor #DAE8FC
    BorderColor #6C8EBF
    FontStyle bold
  }
  ```
- 包样式设置：
  - 矩形样式 `skinparam packageStyle rectangle`
  - 使用分组方式设置样式
- 使用 `together` 关键字将相关类分组排列
- 类名使用引号包围 `"ClassName"` 并设置别名 `as ClassName`
- 属性格式为 `+属性名 : 类型`
- 枚举类型使用 `enum {值1, 值2, 值3}` 格式
- 关系使用明确的基数表示 `"1" *-- "*"`
- 使用注释说明重要类的功能和用途
- 添加图例说明不同关系线的含义

## 3. 组件图模板

组件图用于描述模块的架构和组件间的关系。

```plantuml
@startuml
!pragma encoding utf8

' AUTOSAR 模块架构图
skinparam backgroundColor white
skinparam defaultFontName Microsoft YaHei
skinparam componentStyle uml2
skinparam packageStyle rectangle
skinparam linetype ortho

skinparam component {
  BackgroundColor #DAE8FC
  BorderColor #6C8EBF
}

skinparam package {
  BackgroundColor #E1F5FE
  BorderColor #81D4FA
}

skinparam note {
  BackgroundColor #FFF2CC
  BorderColor #D6B656
}

skinparam title {
  BorderRoundCorner 15
  BorderThickness 2
  BorderColor black
  BackgroundColor LightBlue
}

skinparam arrowColor #4D4D4D
skinparam ArrowThickness 1.5

title AUTOSAR XXX模块架构

' 定义组件
package "上层包" as TopPackage #FFFDE7 {
  component "组件1\n(别名)" as Component1 #DAE8FC
}

package "中间层" as MiddleLayer #E8F5E9 {
  component "主模块" as MainModule #DAE8FC {
    component "子组件1" as SubComponent1 #DAE8FC
    component "子组件2" as SubComponent2 #DAE8FC
    component "子组件3" as SubComponent3 #DAE8FC
  }
  
  component "其他组件" as OtherComponent #DAE8FC
}

package "底层包" as BottomPackage #F3E5F5 {
  component "底层组件" as BottomComponent #DAE8FC
}

' 定义接口
interface "接口1\n接口2\n接口3" as API1
interface "回调接口1\n回调接口2" as Callbacks

' 定义关系
Component1 -right-> MainModule : "依赖"
MainModule -left- API1 : "提供"
OtherComponent -right-> API1 : "使用"
MainModule -left- Callbacks : "提供"
BottomComponent -right-> Callbacks : "使用"
MainModule -right-> OtherComponent : "依赖"

' 内部关系
SubComponent1 -down-> SubComponent2
SubComponent2 -right-> SubComponent3

' 添加注释
note right of MainModule #FFF2CC {
  主模块组成:
  - 功能1
  - 功能2
  - 功能3
}

' 添加图例
legend right
  <b>AUTOSAR模块架构</b>
  ——— 依赖关系
  ——— 接口关系
endlegend

@enduml
```

### 3.1 组件图样式特点

- 使用 `skinparam componentStyle uml2` 设置组件样式
- 组件样式设置使用分组方式：
  ```
  skinparam component {
    BackgroundColor #DAE8FC
    BorderColor #6C8EBF
  }
  ```
- 包样式设置：
  - 矩形样式 `skinparam packageStyle rectangle`
  - 可以为不同层次的包设置不同背景色 `#FFFDE7`, `#E8F5E9`, `#F3E5F5`
- 线型设置为正交 `skinparam linetype ortho`，使连接线更整齐
- 使用包 `package` 对组件进行分组
- 组件名称可以使用 `\n` 添加换行
- 接口定义使用 `interface` 关键字
- 使用箭头表示组件间的依赖关系
- 使用注释说明主要组件的功能
- 添加图例说明不同线条的含义
- 布局优化：
  - 使用 `left to right direction` 控制整体布局方向
  - 设置 `skinparam nodesep 100` 和 `skinparam ranksep 100` 控制间距
  - 使用 `PackagePadding 20` 和 `ComponentPadding 20` 增加内部间距
  - 使用 `ArrowThickness 1.5` 设置箭头粗细
  - 明确指定连接方向：`-right->`, `-down->`, `-left-` 等
  - 使用 `together` 关键字将相关组件分组排列

## 4. 序列图模板

序列图用于描述模块的动态行为和交互过程。

```plantuml
@startuml
!pragma encoding utf8

' AUTOSAR 模块操作序列
skinparam backgroundColor white
skinparam defaultFontName Microsoft YaHei
skinparam maxMessageSize 150

skinparam sequence {
  ArrowColor black
  LifeLineBorderColor gray
  GroupBackgroundColor #E1F5FE
  GroupBorderColor #81D4FA
  BoxBackgroundColor #F5F5F5
  BoxBorderColor #6C8EBF
  ParticipantBackgroundColor #DAE8FC
  ParticipantBorderColor black
}

skinparam note {
  BackgroundColor #FFF2CC
  BorderColor #D6B656
}

skinparam title {
  BorderRoundCorner 15
  BorderThickness 2
  BorderColor black
  BackgroundColor LightBlue
}

title AUTOSAR XXX模块操作序列

' 使用box对参与者进行分组
box "应用层" #FFFDE7
    participant "参与者1\n(别名)" as Actor1
    participant "参与者2" as Actor2
end box

box "中间层" #E8F5E9
    participant "主模块" as MainModule
end box

box "底层" #F3E5F5
    participant "其他模块" as OtherModule
end box

' 操作序列组
group "操作组1"
    Actor1 -> Actor2: 操作请求
    Actor2 -> MainModule: 模块API调用(参数)
    activate MainModule
    
    MainModule -> MainModule: 内部处理1
    note right: 使用特定数据结构
    
    MainModule -> MainModule: 内部处理2
    
    alt 条件1
        MainModule -> OtherModule: 调用其他模块
        activate OtherModule
        OtherModule --> MainModule: 返回结果
        deactivate OtherModule
    else 条件2
        MainModule -> MainModule: 替代处理
    end
    
    MainModule --> Actor2: 返回结果
    deactivate MainModule
    Actor2 --> Actor1: 操作响应
end

' 另一个操作序列组
group "操作组2"
    MainModule -> MainModule: 周期性操作
    activate MainModule
    
    loop 对每个项目
        MainModule -> MainModule: 处理项目
        
        alt 满足条件
            MainModule -> Actor1: 通知
            activate Actor1
            Actor1 -> Actor1: 处理通知
            deactivate Actor1
        end
    end
    
    deactivate MainModule
end

' 添加图例
legend right
  <b>AUTOSAR模块操作序列</b>
  ——> 同步调用
  ---> 返回/回调
endlegend

@enduml
```

### 4.1 序列图样式特点

- 序列图样式设置使用分组方式：
  ```
  skinparam sequence {
    ArrowColor black
    LifeLineBorderColor gray
    GroupBackgroundColor #E1F5FE
    GroupBorderColor #81D4FA
    BoxBackgroundColor #F5F5F5
    BoxBorderColor #6C8EBF
    ParticipantBackgroundColor #DAE8FC
    ParticipantBorderColor black
  }
  ```
- 最大消息长度 `skinparam maxMessageSize 150`
- 使用 `box` 对参与者进行分组，并设置不同的背景色
- 参与者名称可以使用 `\n` 添加换行
- 使用 `activate` 和 `deactivate` 显示活动状态
- 使用 `group` 对相关操作进行分组
- 使用 `alt`/`else` 表示条件分支
- 使用 `loop` 表示循环操作
- 使用 `note right/left` 添加说明
- 箭头样式：实线箭头 `->` 表示同步调用，虚线箭头 `-->` 表示返回
- 添加图例说明不同箭头的含义

## 5. 状态图模板

状态图用于描述模块的状态转换和行为。

```plantuml
@startuml
!pragma encoding utf8

' AUTOSAR 模块状态机
skinparam backgroundColor white
skinparam defaultFontName Microsoft YaHei

skinparam state {
  BackgroundColor #DAE8FC
  BorderColor #6C8EBF
}

skinparam note {
  BackgroundColor #FFF2CC
  BorderColor #D6B656
}

skinparam title {
  BorderRoundCorner 15
  BorderThickness 2
  BorderColor black
  BackgroundColor LightBlue
}

skinparam arrowColor #4D4D4D

title AUTOSAR XXX模块状态机

' 定义状态
[*] --> 初始状态

state "初始状态" as Init {
  [*] --> 子状态1
  子状态1 --> 子状态2 : 内部事件
  子状态2 --> [*] : 完成
}

state "运行状态" as Running {
  [*] --> 空闲
  空闲 --> 处理中 : 收到请求
  处理中 --> 空闲 : 处理完成
}

state "错误状态" as Error

' 定义转换
初始状态 --> 运行状态 : 初始化完成
运行状态 --> 错误状态 : 错误发生
错误状态 --> 初始状态 : 复位
运行状态 --> [*] : 关闭

' 添加注释
note right of 运行状态
  运行状态说明:
  - 空闲：等待请求
  - 处理中：正在处理请求
end note

' 添加图例
legend right
  <b>AUTOSAR模块状态转换</b>
  ——— 状态转换
endlegend

@enduml
```

### 5.1 状态图样式特点

- 状态图样式设置使用分组方式：
  ```
  skinparam state {
    BackgroundColor #DAE8FC
    BorderColor #6C8EBF
  }
  ```
- 使用 `[*]` 表示初始和结束点
- 使用嵌套状态表示状态层次
- 在转换线上标注事件和条件
- 使用注释说明复杂状态的含义
- 添加图例说明状态转换的含义

## 6. 活动图模板

活动图用于描述模块的处理流程和算法。

```plantuml
@startuml
!pragma encoding utf8

' AUTOSAR 模块活动图
skinparam backgroundColor white
skinparam defaultFontName Microsoft YaHei

skinparam activity {
  BackgroundColor #DAE8FC
  BorderColor #6C8EBF
}

skinparam partition {
  BackgroundColor #E1F5FE
  BorderColor #81D4FA
}

skinparam note {
  BackgroundColor #FFF2CC
  BorderColor #D6B656
}

skinparam title {
  BorderRoundCorner 15
  BorderThickness 2
  BorderColor black
  BackgroundColor LightBlue
}

skinparam arrowColor #4D4D4D

title AUTOSAR XXX模块处理流程

' 定义活动
start

:初始化;

if (条件判断?) then (是)
  :处理1;
  :处理2;
else (否)
  :替代处理;
endif

partition "子流程" {
  :子流程步骤1;
  note right: 步骤说明
  :子流程步骤2;
}

fork
  :并行处理1;
fork again
  :并行处理2;
end fork

repeat
  :循环处理;
repeat while (继续循环?) is (是)

:最终处理;

stop

' 添加图例
legend right
  <b>AUTOSAR模块处理流程</b>
  ——— 流程路径
endlegend

@enduml
```

### 6.1 活动图样式特点

- 活动图样式设置使用分组方式：
  ```
  skinparam activity {
    BackgroundColor #DAE8FC
    BorderColor #6C8EBF
  }
  
  skinparam partition {
    BackgroundColor #E1F5FE
    BorderColor #81D4FA
  }
  ```
- 使用 `start` 和 `stop` 表示开始和结束
- 使用 `:活动名称;` 定义活动
- 使用 `if`/`then`/`else`/`endif` 表示条件分支
- 使用 `partition` 对活动进行分组
- 使用 `fork`/`fork again`/`end fork` 表示并行活动
- 使用 `repeat`/`repeat while` 表示循环
- 使用 `note right/left` 添加说明
- 添加图例说明流程路径的含义

## 7. 紧凑布局指南

当需要控制图表宽度，创建更紧凑的布局时，可以应用以下技巧和参数设置。

### 7.1 通用紧凑布局参数

以下参数可以应用于所有类型的 PlantUML 图表，以实现更紧凑的布局：

```plantuml
' 紧凑布局通用参数
skinparam nodesep 40          ' 控制节点之间的水平间距
skinparam ranksep 40          ' 控制节点之间的垂直间距
skinparam maxMessageSize 150  ' 控制消息文本的最大宽度
skinparam wrapWidth 150       ' 控制文本自动换行的宽度
skinparam linetype polyline   ' 使用折线而非正交线，可以节省空间
skinparam padding 2           ' 减少内部填充
skinparam defaultTextAlignment center ' 文本居中对齐
skinparam PackagePadding 20   ' 控制包的内部间距
skinparam ComponentPadding 20 ' 控制组件的内部间距
skinparam ArrowThickness 1.5  ' 设置箭头粗细
```

### 7.2 垂直布局优先

当需要限制图表宽度时，应优先考虑垂直布局：

```plantuml
' 使用方向箭头控制布局方向
A -down-> B    ' 强制 A 在 B 上方
B -down-> C    ' 强制 B 在 C 上方
D -up-> B      ' 强制 D 在 B 下方
A -right-> E   ' 仅在必要时使用水平方向

' 明确指定连接方向
Component1 -right-> Component2 : 水平连接
Component2 -down-> Component3 : 垂直连接
Component3 -left-> Component4 : 反向连接
```

### 7.3 组件图紧凑布局示例

```plantuml
@startuml
' 布局控制
left to right direction
skinparam nodesep 40
skinparam ranksep 40
skinparam PackagePadding 20
skinparam ComponentPadding 20
skinparam ArrowThickness 1.5

package "上层" {
  component "组件A" as A
}

package "中层" {
  component "组件B" as B
  component "组件C" as C
}

package "下层" {
  component "组件D" as D
}

' 使用明确的方向控制连接
A -right-> B
B -down-> D
A -right-> C
C -down-> D

@enduml
```

### 7.4 状态图紧凑布局示例

```plantuml
@startuml
skinparam nodesep 40
skinparam ranksep 40
skinparam wrapWidth 150

' 主要状态垂直排列
state "状态A" as A
state "状态B" as B
state "状态C" as C

' 垂直方向的转换
A -down-> B : 事件1
B -down-> C : 事件2
C -up-> A : 事件3

' 嵌套状态
state "主状态" as Main {
  state "子状态1" as Sub1
  state "子状态2" as Sub2
  
  ' 子状态垂直排列
  Sub1 -down-> Sub2 : 内部事件
}

@enduml
```

### 7.5 紧凑布局最佳实践

1. **使用垂直布局**：
   - 优先使用垂直方向的连接和排列
   - 使用 `-down->` 和 `-up->` 控制连接方向
   - 使用 `left to right direction` 控制整体布局方向

2. **控制间距参数**：
   - 使用 `nodesep` 和 `ranksep` 控制节点间距
   - 使用 `padding` 减少内部填充
   - 使用 `PackagePadding` 和 `ComponentPadding` 控制内部间距

3. **文本处理**：
   - 使用 `maxMessageSize` 和 `wrapWidth` 控制文本宽度
   - 长文本使用 `\n` 手动换行
   - 使用注释代替长标签

4. **分组和嵌套**：
   - 使用包、分组和嵌套状态减少水平空间
   - 相关元素放在一起，减少交叉连接
   - 使用 `together` 关键字将相关元素分组

5. **简化表示**：
   - 使用别名简化长名称
   - 使用注释提供详细信息
   - 减少不必要的元素和连接

6. **连接线优化**：
   - 使用 `linetype polyline` 代替 `ortho`
   - 明确指定连接方向（`-right->`, `-down->`, `-left-`）
   - 使用 `ArrowThickness` 控制箭头粗细
   - 减少交叉连接

## 8. 最佳实践

1. **命名规范**：
   - 文件名使用模块名称和图表类型，如 `XXX_Architecture.puml`
   - 类名和组件名使用有意义的名称，避免缩写

2. **注释**：
   - 在图表开头添加简短描述
   - 使用注释说明复杂部分的功能和用途

3. **布局**：
   - 保持图表简洁，避免过多元素
   - 相关元素放在一起，使用包或分区组织
   - 使用适当的关系线，避免交叉
   - 使用 `together` 关键字将相关元素分组排列
   - 使用 `box` 对序列图参与者进行分组

4. **样式一致性**：
   - 在所有图表中使用一致的色彩方案
   - 为不同类型的图表创建样式模板
   - 保持标题、注释和图例的一致风格
   - 使用分组方式设置样式参数，提高可读性

5. **色彩使用**：
   - 使用蓝色系（#DAE8FC, #6C8EBF）作为主要元素的颜色
   - 使用浅蓝色系（#E1F5FE, #81D4FA）作为容器元素的颜色
   - 使用黄色系（#FFF2CC, #D6B656）作为注释的颜色
   - 使用不同的背景色区分不同的层次或模块组：
     - 应用层：米色 `#FFFDE7`
     - 中间层/基础层：绿色 `#E8F5E9`
     - 网络/服务层：紫色 `#F3E5F5`
   - 注释使用简洁的大括号语法和黄色背景 `#FFF2CC`
   - 箭头使用深灰色 `#4D4D4D` 并设置适当粗细 `ArrowThickness 1.5`

6. **图例添加**：
   - 在复杂图表中添加图例说明
   - 图例应包含图表标题和关键元素的解释

7. **版本控制**：
   - 在图表中标注版本信息
   - 记录重要的修改历史

8. **宽度控制**：
   - 当需要控制图表宽度时，应用紧凑布局技巧
   - 优先使用垂直布局而非水平布局
   - 使用方向箭头明确指定连接方向
   - 调整间距参数以获得更紧凑的布局

9. **特殊效果**：
   - 使用 `skinparam handwritten true` 可以创建手绘风格的图表
   - 使用 `skinparam monochrome true` 可以创建黑白图表
   - 使用 `skinparam shadowing false` 可以禁用阴影效果

10. **分页处理**：
    - 使用 `newpage` 关键字将长图表分为多个页面
    - 在 `newpage` 后添加标题作为新页面的标题

按照以上模板和最佳实践，可以创建清晰、一致且专业的 AUTOSAR 模块 PlantUML 图表。
