# PlantUML 模板指南

本文档总结了 AUTOSAR 相关 PlantUML 图表的格式和构建风格，可作为创建新 PlantUML 图表的模板参考。

## 1. AUTOSAR PlantUML图表通用要求

所有AUTOSAR相关的PlantUML图表应遵循以下通用要求：

### 1.1 文件结构与编码

1. 文件开头必须添加UTF-8编码声明：
   ```
   @startuml
   !pragma encoding utf8
   ```

2. 文件命名应使用模块名称和图表类型，如`<ModuleName>_Architecture.puml`

3. 所有 PlantUML 文件都遵循以下通用格式：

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

### 1.2 中文支持配置

1. 所有图表元素必须配置中文字体支持：
   - 默认字体设置为`Microsoft YaHei`
   - 必须为箭头、参与者、组件、接口等所有显示文本的元素设置中文字体
   - 确保图例和注释文本也使用中文字体

2. 为了确保中文字符能够正确显示而不是显示为方框，必须添加以下中文字体配置：

```plantuml
' 中文字体支持配置
skinparam defaultFontName Microsoft YaHei
skinparam defaultFontSize 12
skinparam ArrowFontName Microsoft YaHei
skinparam StateFontName Microsoft YaHei
skinparam NoteFontName Microsoft YaHei
skinparam TitleFontName Microsoft YaHei
skinparam defaultTextAlignment center
skinparam ParticipantFontName Microsoft YaHei
skinparam ActorFontName Microsoft YaHei
skinparam ComponentFontName Microsoft YaHei
skinparam InterfaceFontName Microsoft YaHei
skinparam ObjectFontName Microsoft YaHei
skinparam ActivityFontName Microsoft YaHei
skinparam LegendFontName Microsoft YaHei
skinparam PackageFontName Microsoft YaHei
skinparam SequenceGroupFontName Microsoft YaHei
skinparam BoxFontName Microsoft YaHei
```

3. 在生成图表命令中使用UTF-8参数：
   ```
   java -jar plantuml.jar *.puml -charset UTF-8
   ```

### 1.3 视觉一致性与色彩方案

1. 配色方案须遵循AUTOSAR层次结构：
   - 应用层使用淡米色背景`#FFF9C4`
   - 中间层/基础层使用淡绿色背景`#C8E6C9`
   - 网络层/服务层使用淡紫色背景`#E1BEE7`
   - 主要组件使用淡蓝色背景`#BBDEFB`，边框`#64B5F6`

2. AUTOSAR 图表使用一致的色彩方案，主要包括：

   - **蓝色系**：用于主要元素
     - 淡蓝色背景 `#BBDEFB`，蓝色边框 `#64B5F6`：类、组件等主要元素
     - 更淡的蓝色 `#E3F2FD`，浅蓝边框 `#90CAF9`：包、分组等容器元素
   - **黄色系**：用于注释
     - 淡黄色背景 `#FFF8E1`，黄色边框 `#FFD54F`：注释框
   - **绿色系**：用于特定层或模块
     - 淡绿色背景 `#C8E6C9`：基础模块或底层组件
   - **紫色系**：用于特定层或模块
     - 淡紫色背景 `#E1BEE7`：网络层或特殊组件
   - **米色系**：用于特定层或模块
     - 淡米色背景 `#FFF9C4`：应用层或顶层组件
   - **状态特殊配色**：
     - 活动状态：淡蓝色背景 `#BBDEFB`，蓝色边框 `#64B5F6`
     - 休眠/关闭状态：淡灰色背景 `#F5F5F5`，灰色边框 `#9E9E9E`
     - 错误状态：淡红色背景 `#FFCDD2`，红色边框 `#EF5350`

3. 标题必须统一样式：
   - 使用圆角边框 `skinparam titleBorderRoundCorner 15`
   - 设置边框粗细 `skinparam titleBorderThickness 2`
   - 设置边框颜色 `skinparam titleBorderColor black`
   - 设置背景颜色 `skinparam titleBackgroundColor #90CAF9`
   - 标题文字清晰表达图表内容

4. 样式参数须使用分组方式设置，提高代码可读性和一致性：

```plantuml
' 颜色优化标准
skinparam {
  ArrowColor #616161
  ComponentBorderColor #64B5F6
  InterfaceBorderColor #64B5F6
  PackageBorderColor #90CAF9
  PackageBackgroundColor #E3F2FD
  BackgroundColor white
  ClassBackgroundColor #BBDEFB
  ComponentBackgroundColor #BBDEFB
}

' 层次化颜色方案示例
package "应用层" #FFF9C4 {
  component "应用组件A" #BBDEFB
  component "应用组件B" #B3E5FC
  component "应用组件C" #81D4FA
}

package "中间层" #C8E6C9 {
  component "中间组件A" #A5D6A7
  component "中间组件B" #81C784
  component "中间组件C" #BBDEFB
}

package "底层" #7E57C2 {
  component "底层组件A" #9575CD
  component "底层组件B" #7986CB
  component "底层组件C" #5C6BC0
}

' 注释颜色标准
note right of 组件名称 #FFF8E1 {
  注释内容
}
```

### 1.4 文档性要求

1. 每个图表须添加详细的注释：
   - 图表级别注释：说明整体功能和目的
   - 元素级别注释：解释关键组件、状态或步骤
   - 注释使用黄色背景`#FFF2CC`提高可识别性

2. 复杂图表必须添加图例说明：
   - 包含颜色和符号的解释
   - 使用HTML格式增强可读性
   - 位置一致（推荐放在右侧或底部）`legend right ... endlegend`

3. 图表级别注释示例：

```plantuml
note as N1 #FFF2CC
  <b>网络管理架构说明</b>
  此图展示了AUTOSAR网络管理的分层架构
  及各模块间的交互关系
end note
```

4. 元素级别注释示例：

```plantuml
note right of Nm #FFF2CC
  网络管理模块职责:
  - 网络状态监控
  - 协调网络关闭
  - 提供统一API给ComM
end note
```

5. 图例说明示例：

```plantuml
legend right
  <b>网络管理状态转换图</b>
  <font color="#6C8EBF">——</font> 正常转换
  <font color="#EF9A9A">----</font> 错误转换
  <font color="#9E9E9E">····</font> 可选转换
endlegend
```

### 1.5 布局优化与结构清晰要求

1. 优先使用垂直布局控制图表宽度
2. 明确指定连接方向，减少图表混乱度
3. 相关元素应放置在一起，减少交叉连接
4. 使用适当的间距参数优化视觉效果:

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

5. 模块层次须清晰区分：
   - 使用包(package)或分区(partition)表示层次结构
   - 不同层次使用一致的配色区分

6. 接口和数据流向须表示明确：
   - 箭头方向准确反映数据或控制流
   - 接口命名规范且有意义
   - 箭头使用统一的深灰色`#4D4D4D`

7. 注释与图形元素的关联须清晰：
   - 使用定位明确的注释（left of, right of等）
   - 对关键点使用列表格式提高可读性

8. 垂直布局优先示例：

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

9. 避免连线和节点名称重叠：
   - 使用`skinparam linetype ortho`设置正交连线样式
   - 增加节点间距：`skinparam nodesep 70` 和 `skinparam ranksep 50`
   - 为连线指定明确的方向（`-down->`, `-up->`, `-right->`, `-left->`）
   - 简化接口名称，仅保留关键信息
   - 在声明组件和接口时使用`together {}`语法将关联元素分组
   - 使用接口简短别名如"Init"而非冗长的"ModuleName_Init"

10. 连线与接口名称避免重叠示例：

```plantuml
' 配置正交连线与适当间距
skinparam linetype ortho
skinparam nodesep 70
skinparam ranksep 50

package "模块" {
  ' 使用together将相关组件分组
  together {
    [组件A] as CompA
    [组件B] as CompB
  }
  
  ' 接口使用简洁名称
  interface "Init" as Init
  interface "Process" as Process
  
  ' 明确指定连线方向
  CompA -down-> Process
  CompB -left-> Init
  
  ' 使用明确方向的连接
  Process -right-> CompB
  Init -up-> CompA
}
```

11. 完全竖幅排列原则：
    - 使用`top to bottom direction`显式指定垂直方向布局
    - 使用`-down->`表示所有主要连接关系，全部采用垂直排列
    - 避免任何横向连接导致图表过宽
    - 确保内容按逻辑顺序从上到下流动，遵循自然阅读习惯
    - 特别适用于表格式内容、帧格式说明、流程图和层次结构展示

12. 完全竖幅排列示例：

```plantuml
@startuml
' 完全垂直布局配置
top to bottom direction
skinparam linetype ortho
skinparam nodesep 50
skinparam ranksep 60

title "完全竖幅排列示例"

component "组件1" as Comp1 {
  note as Note1
    组件1说明
  end note
}

component "组件2" as Comp2 {
  note as Note2
    组件2说明
  end note
}

component "组件3" as Comp3 {
  note as Note3
    组件3说明
  end note
}

component "组件4" as Comp4 {
  note as Note4
    组件4说明
  end note
}

' 完全垂直排列连接
Comp1 -down-> Comp2
Comp2 -down-> Comp3
Comp3 -down-> Comp4

@enduml
```

### 1.6 实用性要求与最佳实践

1. 图表尺寸须适中，避免过大或过小：
   - 使用自动换行控制文本宽度 `skinparam wrapWidth 150`
   - 长文本使用`\n`手动换行

2. 配置参数须简洁高效：
   - 使用批量设置方式减少冗余代码
   - 关键参数单独设置，确保优先级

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

3. 图表生成速度须优化：
   - 减少不必要的装饰元素
   - 控制图表元素数量在合理范围

4. 其他最佳实践：
   - 使用 `together` 关键字将相关元素分组排列
   - 使用 `box` 对序列图参与者进行分组
   - 在所有图表中使用一致的色彩方案
   - 为不同类型的图表创建样式模板
   - 保持标题、注释和图例的一致风格
   - 使用分组方式设置样式参数，提高可读性

以上要求和最佳实践旨在确保AUTOSAR PlantUML图表的可读性、一致性和专业性，使不同类型的图表在视觉上保持统一风格，同时确保中文内容正确显示。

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
  BackgroundColor #BBDEFB
  BorderColor #64B5F6
  FontStyle bold
}

skinparam package {
  BackgroundColor #E3F2FD
  BorderColor #90CAF9
}

skinparam note {
  BackgroundColor #FFF8E1
  BorderColor #FFD54F
}

skinparam title {
  BorderRoundCorner 15
  BorderThickness 2
  BorderColor black
  BackgroundColor #90CAF9
}

skinparam arrowColor #616161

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
    BackgroundColor #BBDEFB
    BorderColor #64B5F6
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
  BackgroundColor #BBDEFB
  BorderColor #64B5F6
}

skinparam package {
  BackgroundColor #E3F2FD
  BorderColor #90CAF9
}

skinparam note {
  BackgroundColor #FFF8E1
  BorderColor #FFD54F
}

skinparam title {
  BorderRoundCorner 15
  BorderThickness 2
  BorderColor black
  BackgroundColor #90CAF9
}

skinparam arrowColor #616161
skinparam ArrowThickness 1.5

title AUTOSAR XXX模块架构

' 定义组件
package "上层包" as TopPackage #FFF9C4 {
  component "组件1\n(别名)" as Component1 #BBDEFB {
    borderColor #64B5F6
  }
}

package "中间层" as MiddleLayer #C8E6C9 {
  component "主模块" as MainModule {
    backgroundColor #BBDEFB
    borderColor #64B5F6
    
    component "子组件1" as SubComponent1 {
      backgroundColor #E3F2FD
      borderColor #90CAF9
    }
    component "子组件2" as SubComponent2 {
      backgroundColor #E3F2FD
      borderColor #90CAF9
    }
    component "子组件3" as SubComponent3 {
      backgroundColor #E3F2FD
      borderColor #90CAF9
    }
  }
  
  component "其他组件" as OtherComponent {
    backgroundColor #BBDEFB
    borderColor #64B5F6
  }
}

package "底层包" as BottomPackage #E1BEE7 {
  component "底层组件" as BottomComponent {
    backgroundColor #BBDEFB
    borderColor #64B5F6
  }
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
    BackgroundColor #BBDEFB
    BorderColor #64B5F6
  }
  ```
- 包样式设置：
  - 矩形样式 `skinparam packageStyle rectangle`
  - 可以为不同层次的包设置不同背景色 `#FFF9C4`, `#C8E6C9`, `#E1BEE7`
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
- 避免连线与组件名称/接口名称重叠：
  - 使用 `skinparam linetype ortho` 设置正交连线样式
  - 增加节点间距：`skinparam nodesep 70` 和 `skinparam ranksep 50`
  - 接口命名使用简短描述性名称，避免冗长前缀
  - 为接口使用明确的位置修饰符，如：
    ```
    interface "接口1" as API1
    Component1 -left- API1 : "提供"
    Component2 -right-> API1 : "使用"
    ```
  - 为不同方向的连接使用不同的样式区分：
    ```
    ComponentA -down-> InterfaceA : "↓使用"
    InterfaceB -up- ComponentB : "↑提供"
    ```

### 3.2 避免连线和接口名称重叠的组件图示例

```plantuml
@startuml
!pragma encoding utf8
skinparam backgroundColor white
skinparam defaultFontName Microsoft YaHei
skinparam linetype ortho
skinparam nodesep 70
skinparam ranksep 50

title "组件图连线优化示例"

package "应用层" as AppLayer {
  [应用组件] as App
}

package "中间层" as MidLayer {
  together {
    [组件A] as CompA
    [组件B] as CompB
  }
  
  ' 简化接口名称
  interface "数据接口" as DataAPI
  interface "控制接口" as CtrlAPI
  interface "回调接口" as CallbackAPI
}

package "底层" as LowLayer {
  [基础组件] as BaseComp
}

' 使用明确的方向性连接
App -down-> DataAPI
CompA -left- DataAPI : 提供
CompB -up-> DataAPI : 使用

CompA -right-> CtrlAPI : 调用
BaseComp -left-> CtrlAPI : 实现

BaseComp -up- CallbackAPI : 提供
CompB -down-> CallbackAPI : 使用

' 组件间关系
CompA -right-> CompB
CompB -down-> BaseComp

note right of CompA
  通过指定明确的连线方向和
  使用简洁的接口名称，
  避免了连线与名称的重叠
end note

@enduml
```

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
  ArrowColor #616161
  LifeLineBorderColor #9E9E9E
  GroupBackgroundColor #E3F2FD
  GroupBorderColor #90CAF9
  BoxBackgroundColor #ECEFF1
  BoxBorderColor #64B5F6
  ParticipantBackgroundColor #BBDEFB
  ParticipantBorderColor #455A64
}

skinparam note {
  BackgroundColor #FFF8E1
  BorderColor #FFD54F
}

skinparam title {
  BorderRoundCorner 15
  BorderThickness 2
  BorderColor black
  BackgroundColor #90CAF9
}

title AUTOSAR XXX模块操作序列

' 使用box对参与者进行分组
box "应用层" #FFF9C4
    participant "参与者1\n(别名)" as Actor1
    participant "参与者2" as Actor2
end box

box "中间层" #C8E6C9
    participant "主模块" as MainModule
end box

box "底层" #E1BEE7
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
    ArrowColor #616161
    LifeLineBorderColor #9E9E9E
    GroupBackgroundColor #E3F2FD
    GroupBorderColor #90CAF9
    BoxBackgroundColor #ECEFF1
    BoxBorderColor #64B5F6
    ParticipantBackgroundColor #BBDEFB
    ParticipantBorderColor #455A64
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
  BackgroundColor #BBDEFB
  BorderColor #64B5F6
}

skinparam note {
  BackgroundColor #FFF8E1
  BorderColor #FFD54F
}

skinparam title {
  BorderRoundCorner 15
  BorderThickness 2
  BorderColor black
  BackgroundColor #90CAF9
}

skinparam arrowColor #616161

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
    BackgroundColor #BBDEFB
    BorderColor #64B5F6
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
  BackgroundColor #BBDEFB
  BorderColor #64B5F6
}

skinparam partition {
  BackgroundColor #E3F2FD
  BorderColor #90CAF9
}

skinparam note {
  BackgroundColor #FFF8E1
  BorderColor #FFD54F
}

skinparam title {
  BorderRoundCorner 15
  BorderThickness 2
  BorderColor black
  BackgroundColor #90CAF9
}

skinparam arrowColor #616161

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
    BackgroundColor #BBDEFB
    BorderColor #64B5F6
  }
  
  skinparam partition {
    BackgroundColor #E3F2FD
    BorderColor #90CAF9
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

4. **避免连线和节点名称重叠**：
   - 使用正交连线样式 `skinparam linetype ortho`
   - 增加节点间距 `skinparam nodesep 70` 和 `skinparam ranksep 50`
   - 为接口和连线指定明确的方向 `-down->`, `-up->`, `-right->`, `-left->`
   - 使用简化的接口名称，如 "Init" 而非 "ModuleName_Init" 
   - 将相关组件使用 `together {}` 分组，控制它们的相对位置
   - 使用描述性连线标签区分同类连接 `CompA -down-> API : "提供"`
   - 适当调整接口标签位置 `interface "接口" as API`
   - 对于复杂图表，考虑将一些接口合并或者使用备注代替

5. **优先采用竖幅排列**：
   - 使用 `top to bottom direction` 显式指定垂直布局方向
   - 所有主要元素关系采用 `-down->` 连接，形成自上而下的流
   - 避免横向连接，确保图表不会过宽而导致显示或打印问题
   - 特别适用于需要按逻辑顺序阅读的内容，如帧格式说明、流程图
   - 对于每页固定宽度的文档（如PDF）而言，竖幅排列能更好地适配页面
   - 竖幅排列符合自然阅读习惯，减少理解难度

6. **样式一致性**：
   - 在所有图表中使用一致的色彩方案
   - 为不同类型的图表创建样式模板
   - 保持标题、注释和图例的一致风格
   - 使用分组方式设置样式参数，提高可读性

7. **色彩使用**：
   - 使用蓝色系（#BBDEFB, #64B5F6）作为主要元素的颜色
   - 使用浅蓝色系（#E3F2FD, #90CAF9）作为容器元素的颜色
   - 使用黄色系（#FFF8E1, #FFD54F）作为注释的颜色
   - 使用不同的背景色区分不同的层次或模块组：
     - 应用层：淡米色 `#FFF9C4`
     - 中间层/基础层：淡绿色 `#C8E6C9`
     - 网络/服务层：淡紫色 `#E1BEE7`
   - 注释使用简洁的大括号语法和淡黄色背景 `#FFF8E1`
   - 箭头使用深灰色 `#616161` 并设置适当粗细 `ArrowThickness 1.5`

8. **图例添加**：
   - 在复杂图表中添加图例说明
   - 图例应包含图表标题和关键元素的解释

9. **版本控制**：
   - 在图表中标注版本信息
   - 记录重要的修改历史

10. **宽度控制**：
    - 当需要控制图表宽度时，应用紧凑布局技巧
    - 优先使用垂直布局而非水平布局
    - 使用方向箭头明确指定连接方向
    - 调整间距参数以获得更紧凑的布局

11. **特殊效果**：
    - 使用 `skinparam handwritten true` 可以创建手绘风格的图表
    - 使用 `skinparam monochrome true` 可以创建黑白图表
    - 使用 `skinparam shadowing false` 可以禁用阴影效果

12. **分页处理**：
    - 使用 `newpage` 关键字将长图表分为多个页面
    - 在 `newpage` 后添加标题作为新页面的标题

按照以上模板和最佳实践，可以创建清晰、一致且专业的 AUTOSAR 模块 PlantUML 图表。
