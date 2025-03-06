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
' 其他样式设置...

title 图表标题

' 图表内容...

@enduml
```

### 1.1 通用样式设置

- 使用 `!pragma encoding utf8` 确保正确处理中文字符
- 设置白色背景 `skinparam backgroundColor white`
- 使用微软雅黑字体 `skinparam defaultFontName Microsoft YaHei`
- 为每个图表添加清晰的标题 `title 图表标题`
- 使用注释说明图表的主要部分和功能

## 2. 类图模板

类图用于描述模块的配置结构、数据模型和静态关系。

```plantuml
@startuml
!pragma encoding utf8

' AUTOSAR 模块配置模型
skinparam backgroundColor white
skinparam defaultFontName Microsoft YaHei
skinparam classAttributeIconSize 0

title AUTOSAR XXX模块配置模型

' 定义配置类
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

@enduml
```

### 2.1 类图样式特点

- 使用 `skinparam classAttributeIconSize 0` 隐藏属性图标
- 类名使用引号包围 `"ClassName"`
- 属性格式为 `+属性名 : 类型`
- 枚举类型使用 `enum {值1, 值2, 值3}` 格式
- 关系使用明确的基数表示 `"1" *-- "*"`
- 使用注释说明重要类的功能和用途

## 3. 组件图模板

组件图用于描述模块的架构和组件间的关系。

```plantuml
@startuml
!pragma encoding utf8

' AUTOSAR 模块架构图
skinparam backgroundColor white
skinparam componentStyle uml2
skinparam defaultFontName Microsoft YaHei

title AUTOSAR XXX模块架构

' 定义组件
package "上层包" as TopPackage {
  component "组件1\n(别名)" as Component1
}

package "中间层" as MiddleLayer {
  component "主模块" as MainModule {
    component "子组件1" as SubComponent1
    component "子组件2" as SubComponent2
    component "子组件3" as SubComponent3
  }
  
  component "其他组件" as OtherComponent
}

package "底层包" as BottomPackage {
  component "底层组件" as BottomComponent
}

' 定义接口
interface "接口1\n接口2\n接口3" as API1
interface "回调接口1\n回调接口2" as Callbacks

' 定义关系
Component1 --> MainModule
MainModule -- API1
OtherComponent --> API1
MainModule -- Callbacks
BottomComponent --> Callbacks
MainModule --> OtherComponent

' 内部关系
SubComponent1 --> SubComponent2
SubComponent2 --> SubComponent3

' 添加注释
note right of MainModule
  主模块组成:
  - 功能1
  - 功能2
  - 功能3
end note

@enduml
```

### 3.1 组件图样式特点

- 使用 `skinparam componentStyle uml2` 设置组件样式
- 使用包 `package` 对组件进行分组
- 组件名称可以使用 `\n` 添加换行
- 接口定义使用 `interface` 关键字
- 使用箭头表示组件间的依赖关系
- 使用注释说明主要组件的功能

## 4. 序列图模板

序列图用于描述模块的动态行为和交互过程。

```plantuml
@startuml
!pragma encoding utf8

' AUTOSAR 模块操作序列
skinparam backgroundColor white
skinparam defaultFontName Microsoft YaHei
skinparam sequenceArrowColor black
skinparam sequenceParticipantBorderColor black
skinparam sequenceParticipantBackgroundColor lightblue
skinparam sequenceLifeLineBorderColor gray

title AUTOSAR XXX模块操作序列

' 定义参与者
participant "参与者1\n(别名)" as Actor1
participant "参与者2" as Actor2
participant "主模块" as MainModule
participant "其他模块" as OtherModule

' 操作序列组
group "操作组1"
    Actor1 -> Actor2: 操作请求
    Actor2 -> MainModule: 模块API调用(参数)
    activate MainModule
    
    MainModule -> MainModule: 内部处理1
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
            Actor1 -> Actor1: 处理通知
        end
    end
    
    deactivate MainModule
end

@enduml
```

### 4.1 序列图样式特点

- 使用特定的序列图样式参数
- 参与者名称可以使用 `\n` 添加换行
- 使用 `activate` 和 `deactivate` 显示活动状态
- 使用 `group` 对相关操作进行分组
- 使用 `alt`/`else` 表示条件分支
- 使用 `loop` 表示循环操作
- 箭头样式：实线箭头 `->` 表示同步调用，虚线箭头 `-->` 表示返回

## 5. 状态图模板

状态图用于描述模块的状态转换和行为。

```plantuml
@startuml
!pragma encoding utf8

' AUTOSAR 模块状态机
skinparam backgroundColor white
skinparam defaultFontName Microsoft YaHei
skinparam stateBorderColor black
skinparam stateBackgroundColor lightblue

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

@enduml
```

### 5.1 状态图样式特点

- 使用特定的状态图样式参数
- 使用 `[*]` 表示初始和结束点
- 使用嵌套状态表示状态层次
- 在转换线上标注事件和条件
- 使用注释说明复杂状态的含义

## 6. 活动图模板

活动图用于描述模块的处理流程和算法。

```plantuml
@startuml
!pragma encoding utf8

' AUTOSAR 模块活动图
skinparam backgroundColor white
skinparam defaultFontName Microsoft YaHei
skinparam activityBorderColor black
skinparam activityBackgroundColor lightblue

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

@enduml
```

### 6.1 活动图样式特点

- 使用特定的活动图样式参数
- 使用 `start` 和 `stop` 表示开始和结束
- 使用 `:活动名称;` 定义活动
- 使用 `if`/`then`/`else`/`endif` 表示条件分支
- 使用 `partition` 对活动进行分组
- 使用 `fork`/`fork again`/`end fork` 表示并行活动
- 使用 `repeat`/`repeat while` 表示循环

## 7. 最佳实践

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

4. **样式一致性**：
   - 在所有图表中使用一致的样式设置
   - 为不同类型的图表创建样式模板

5. **版本控制**：
   - 在图表中标注版本信息
   - 记录重要的修改历史

按照以上模板和最佳实践，可以创建清晰、一致且专业的 AUTOSAR 模块 PlantUML 图表。 