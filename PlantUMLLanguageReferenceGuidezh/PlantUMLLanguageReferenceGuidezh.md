# 使用 PlantUML 绘制的 UML

![](_page_0_Picture_1.jpeg)

PlantUML 语言参考指引

(Version 1.2019.6)

**PlantUML** 是一个开源项目,支持快速绘制:

- 时序图
- 用例图
- 类图
- 活动图
- 组件图
- 状态图
- 对象图
- 部署图
- 定时图

同时还支持以下非 UML 图:

- 线框图形界面
- 架构图
- 规范和描述语言 (SDL)
- Ditaa diagram
- 甘特图
- MindMap diagram
- Work Breakdown Structure diagram
- 以 AsciiMath 或 JLaTeXMath 符号的数学公式

通过简单直观的语言来定义这些示意图。

*1* 时序图

# <span id="page-1-0"></span>**1.1** 简单示例 你可以用 -> 来绘制参与者之间传递的消息,而不必显式地声明参与者。

**1** 时序图

<span id="page-1-1"></span>你也可以使用 --> 绘制一个虚线箭头。

另外,你还能用 <- 和 <--,这不影响绘图,但可以提高可读性。注意:仅适用于时序图,对于其它示意 图,规则是不同的。

@startuml

Alice -> Bob: Authentication Request Bob --> Alice: Authentication Response

```
Alice -> Bob: Another authentication Request
Alice <-- Bob: another authentication Response
@enduml
```
![](_page_1_Picture_8.jpeg)

#### 关键字 participant 用于改变参与者的先后顺序。

**1.2** 声明参与者

<span id="page-1-2"></span>你也可以使用其它关键字来声明参与者: • actor

- boundary
- control
- entity
- database
- @startuml

```
actor Foo1
boundary Foo2
control Foo3
entity Foo4
database Foo5
collections Foo6
Foo1 -> Foo2 : To boundary
Foo1 -> Foo3 : To control
Foo1 -> Foo4 : To entity
Foo1 -> Foo5 : To database
Foo1 -> Foo6 : To collections
```
@enduml

![](_page_1_Picture_18.jpeg)

![](_page_2_Figure_2.jpeg)

*1.2* 声明参与者 *1* 时序图

@startuml

actor Bob #red

```
'and participant is the drawing
participant Alice
participant "I have a really\nlong name" as L #99FF99
/' You can also declare:
   participant L as "I have a really\nlong name" #99FF99
  '/
Alice->Bob: Authentication Request
```

```
Bob->L: Log transaction
@enduml
```
Bob->Alice: Authentication Response

' The only difference between actor

![](_page_2_Figure_7.jpeg)

您可以使用关键字 order 自定义顺序来打印参与者。 @startuml

participant Last order 30 participant Middle order 20 participant First order 10 @enduml

![](_page_2_Figure_10.jpeg)

![](_page_3_Figure_2.jpeg)

*1.3* 在参与者中使用非字母符号 *1* 时序图

#### <span id="page-3-0"></span>@startuml

**1.3** 在参与者中使用非字母符号

Alice -> "Bob()" : Hello "Bob()" -> "This is very\nlong" as Long

你可以使用引号定义参与者,还可以用关键字 as 给参与者定义别名。

```
' You can also declare:
' "Bob()" -> Long as "This is very\nlong"
Long --> "Bob()" : ok
@enduml
```
![](_page_3_Figure_6.jpeg)

参与者可以给自己发信息,

**1.4** 给自己发消息

<span id="page-3-1"></span>消息文字可以用 \n 来换行。

@startuml Alice->Alice: This is a signal to self.\nIt also demonstrates\nmultiline \ntext

@enduml

![](_page_3_Picture_12.jpeg)

# **1.5** 修改箭头样式

<span id="page-3-2"></span>修改箭头样式的方式有以下几种:

- 表示一条丢失的消息:末尾加 x
- 让箭头只有上半部分或者下半部分:将 < 和 > 替换成 \ 或者 /
- 细箭头:将箭头标记写两次 (如 >> 或 //)
- 虚线箭头:用 -- 替代 -
- Bob ->x Alice
- Bob -> Alice

Bob ->> Alice Bob -\ Alice

@startuml

Bob \\- Alice Bob //-- Alice Bob ->o Alice Bob o\\-- Alice Bob <-> Alice Bob <->o Alice @enduml

![](_page_4_Picture_6.jpeg)

*1.6* 修改箭头颜色 *1* 时序图

#### 你可以用以下记号修改箭头的颜色:

**1.6** 修改箭头颜色

<span id="page-4-0"></span>@startuml Bob -[#red]> Alice : hello

Alice -[#0000FF]->Bob : ok

```
@enduml
```
![](_page_4_Picture_11.jpeg)

# **1.7** 对消息序列编号

关键字 autonumber 用于自动对消息编号。

```
@startuml
autonumber
Bob -> Alice : Authentication Request
Bob <- Alice : Authentication Response
@enduml
```
![](_page_4_Figure_15.jpeg)

的初始值和每次增加的值。

![](_page_5_Picture_2.jpeg)

*1.7* 对消息序列编号 *1* 时序图

@startuml autonumber Bob -> Alice : Authentication Request

```
Bob <- Alice : Authentication Response
autonumber 15
Bob -> Alice : Another authentication Request
Bob <- Alice : Another authentication Response
autonumber 40 10
Bob -> Alice : Yet another authentication Request
Bob <- Alice : Yet another authentication Response
@enduml
```
![](_page_5_Figure_6.jpeg)

格式是由 Java 的 DecimalFormat 类实现的:(0 表示数字;# 也表示数字,但默认为 0)。

你也可以用 HTML 标签来制定格式。 @startuml

```
autonumber "<b>[000]"
Bob -> Alice : Authentication Request
Bob <- Alice : Authentication Response
autonumber 15 "<b>(<u>##</u>)"
Bob -> Alice : Another authentication Request
Bob <- Alice : Another authentication Response
autonumber 40 10 "<font color=red><b>Message 0 "
Bob -> Alice : Yet another authentication Request
Bob <- Alice : Yet another authentication Response
```
@enduml

动编号。

![](_page_6_Figure_2.jpeg)

*1.8 Page Title, Header and Footer 1* 时序图

@startuml autonumber 10 10 "<b>[000]" Bob -> Alice : Authentication Request

| @startuml                                                              |
|------------------------------------------------------------------------|
| autonumber 10 10 " <b>[000]"</b>                                       |
| Bob -> Alice : Authentication Request                                  |
| Bob <- Alice : Authentication Response                                 |
| autonumber stop                                                        |
| Bob -> Alice : dummy                                                   |
| autonumber resume " <font color="red"><b>Message 0<br/>"</b></font>    |
| Bob -> Alice : Yet another authentication Request                      |
| Bob <- Alice : Yet another authentication Response                     |
| autonumber stop                                                        |
| Bob -> Alice : dummy                                                   |
| autonumber resume 1 " <font color="blue"><b>Message 0<br/>"</b></font> |
| Bob -> Alice : Yet another authentication Request                      |
| Bob <- Alice : Yet another authentication Response                     |
| @enduml                                                                |
|                                                                        |
|                                                                        |
|                                                                        |
|                                                                        |
|                                                                        |
|                                                                        |
|                                                                        |
|                                                                        |
|                                                                        |
|                                                                        |
|                                                                        |
|                                                                        |

# **1.8 Page Title, Header and Footer**

<span id="page-6-0"></span>The title keyword is used to add a title to the page.

header Page Header footer Page %page% of %lastpage%

title Example Title Alice -> Bob : message 1

Alice -> Bob : message 2

@enduml

![](_page_7_Figure_8.jpeg)

*1.9* 分割示意图 *1* 时序图

#### 关键字 newpage 用于把一张图分割成多张。

**1.9** 分割示意图

<span id="page-7-0"></span>在 newpage 之后添加文字,作为新的示意图的标题。 这样就能很方便地在 *Word* 中将长图分几页打印。 @startuml Alice -> Bob : message 1

```
Alice -> Bob : message 2
newpage
```
Alice -> Bob : message 3

```
Alice -> Bob : message 4
newpage A title for the\nlast page
```
Alice -> Bob : message 5

```
Alice -> Bob : message 6
@enduml
```
![](_page_7_Figure_16.jpeg)

$$\boxtimes\_{Plant}$$

### <span id="page-8-0"></span>• alt/else

• opt • loop

我们可以通过以下关键词将组合消息:

*1.10* 组合消息 *1* 时序图

- par
- 
- break
- critical
- group, 后面紧跟着消息内容
- 可以在标头 (header) 添加需要显示的文字 (group 除外)。
- 关键词 end 用来结束分组。

注意,分组可以嵌套使用。 @startuml Alice -> Bob: Authentication Request alt successful case Bob -> Alice: Authentication Accepted else some kind of failure Bob -> Alice: Authentication Failure group My own label Alice -> Log : Log attack start loop 1000 times Alice -> Bob: DNS Attack end Alice -> Log : Log attack end end else Another type of failure Bob -> Alice: Please repeat end @enduml

![](_page_9_Figure_2.jpeg)

*1.11* 给消息添加注释 *1* 时序图

## 我们可以通过在消息后面添加 note left 或者 note right 关键词来给消息添加注释。

**1.11** 给消息添加注释

<span id="page-9-0"></span>你也可以通过使用 end note 来添加多行注释。 @startuml Alice->Bob : hello

```
note left: this is a first note
Bob->Alice : ok
note right: this is another note
Bob->Bob : I am thinking
note left
a note
can also be defined
on several lines
end note
@enduml
```
## <span id="page-10-0"></span>还可以通过修改背景色来高亮显示注释。

以及使用关键字 end note 来添加多行注释。 @startuml participant Alice

可以使用 note left of,note right of 或 note over 在节点 (participant) 的相对位置放置注释。

*1.12* 其他的注释 *1* 时序图

participant Bob

note left of Alice #aqua This is displayed left of Alice. end note note right of Alice: This is displayed right of Alice.

note over Alice: This is displayed over Alice.

note over Bob, Alice This is yet another

note over Alice, Bob #FFAAAA: This is displayed\n over Bob and Alice.

example of a long note. end note @enduml

![](_page_10_Figure_10.jpeg)

# **1.13** 改变备注框的形状

你可以使用 hnote 和 rnote 这两个关键字来修改备注框的形状。 @startuml

```
caller -> server : conReq
hnote over caller : idle
caller <- server : conConf
rnote over server
 "r" as rectangle
 "h" as hexagon
endrnote
```
![](_page_10_Figure_14.jpeg)

![](_page_11_Figure_3.jpeg)

*1.14 Creole* 和 *HTML 1* 时序图

#### 可以使用 creole 格式。 @startuml

**1.14 Creole** 和 **HTML**

```
participant Alice
participant "The **Famous** Bob" as Bob
Alice -> Bob : hello --there--
... Some ~~long delay~~ ...
Bob -> Alice : ok
note left
  This is **bold**
  This is //italics//
  This is ""monospaced""
  This is --stroked--
  This is __underlined__
  This is ~~waved~~
end note
Alice -> Bob : A //well formatted// message
note right of Alice
 This is <back:cadetblue><size:18>displayed</size></back>
 __left of__ Alice.
end note
note left of Bob
 <u:red>This</u> is <color #118888>displayed</color>
 **<color purple>left of</color> <s:red>Alice</strike> Bob**.
end note
note over Alice, Bob
 <w:#FF33FF>This is hosted</w> by <img sourceforge.jpg>
end note
@enduml
```
![](_page_12_Figure_2.jpeg)

*1.15* 分隔符 *1* 时序图

#### 你可以通过使用 == 关键词来将你的图表分割多个步骤。

**1.15** 分隔符

<span id="page-12-0"></span>@startuml

== Initialization ==

```
Alice -> Bob: Authentication Request
```
Bob --> Alice: Authentication Response == Repetition ==

Alice -> Bob: Another authentication Request

Alice <-- Bob: another authentication Response @enduml

![](_page_12_Figure_11.jpeg)

![](_page_13_Figure_2.jpeg)

*1.16* 引用 *1* 时序图

#### <span id="page-13-0"></span>你可以在图中通过使用 ref over 关键词来实现引用 @startuml

**1.16** 引用

participant Alice actor Bob

ref over Alice, Bob : init Alice -> Bob : hello ref over Bob This can be on several lines end ref @enduml

![](_page_13_Figure_6.jpeg)

# **1.17** 延迟

<span id="page-13-1"></span>你可以使用... 来表示延迟,并且还可以给延迟添加注释。 @startuml

...5 minutes latter...

```
Bob --> Alice: Bye !
@enduml
```
Bob --> Alice: Authentication Response

![](_page_14_Figure_4.jpeg)

*1.18* 空间 *1* 时序图

## 你可以使用 ||| 来增加空间。

**1.18** 空间

<span id="page-14-0"></span>还可以使用数字指定增加的像素的数量。 @startuml

#### Alice -> Bob: message 1 Bob --> Alice: ok

```
|||
Alice -> Bob: message 2
Bob --> Alice: ok
||45||
Alice -> Bob: message 3
Bob --> Alice: ok
@enduml
```
![](_page_14_Figure_10.jpeg)

$$\begin{array}{c} \tiny\begin{array}{c} P \text{lantUML } \forall\text{l}\ \frac{\rightarrow}{\equiv} \\$ \vdash\#\frac{\mu}{2}\#\frac{\mu}{2}\#\frac{\pi}{2} \mid (1.2019.6) \end{array} \tag{14.7} \\\hfill\text{14.7}$$

## <span id="page-15-0"></span>一旦参与者被激活,它的生命线就会显示出来。

activate 和 deactivate 适用于以上情形。 destroy 表示一个参与者的生命线的终结。 @startuml participant User User -> A: DoWork activate A A -> B: << createRequest >> activate B B -> C: DoWork activate C C --> B: WorkDone destroy C B --> A: RequestCreated deactivate B A -> User: Done deactivate A

关键字 activate 和 deactivate 用来表示参与者的生命活动。

@enduml

![](_page_15_Figure_5.jpeg)

*1.19* 生命线的激活与撤销 *1* 时序图

@startuml

participant User User -> A: DoWork

```
activate A #FFBBBB
```

```
A -> A: Internal call
activate A #DarkSalmon
```
A -> B: << createRequest >> activate B

```
B --> A: RequestCreated
```
deactivate A @enduml

A -> User: Done

![](_page_16_Figure_4.jpeg)

*1.20 Return 1* 时序图

#### A new command return for generating a return message with optional text label. The point returned to is the point that cause the most recently activated life-line. The syntax is simply return label where label, if provided, can be

**1.20 Return**

<span id="page-16-0"></span>any string acceptable on conventional messages. @startuml Bob -> Alice : hello

```
activate Alice
Alice -> Alice : some action
return bye
@enduml
```
![](_page_16_Figure_8.jpeg)

# **1.21** 创建参与者

你可以把关键字 create 放在第一次接收到消息之前,以强调本次消息实际上是在创建新的对象。 @startuml

```
Bob -> Alice : hello
create Other
Alice -> Other : new
create control String
Alice -> String
note right : You can also put notes!
```
@enduml

![](_page_17_Figure_4.jpeg)

*1.22* 进入和发出消息 *1* 时序图

#### 如果只想关注部分图示,你可以使用进入和发出箭头。 使用方括号 [和] 表示图示的左、右两侧。

```
@startuml
[-> A: DoWork
activate A
A -> A: Internal call
activate A
A ->] : << createRequest >>
A<--] : RequestCreated
deactivate A
```
[<- A: Done deactivate A @enduml

![](_page_17_Figure_8.jpeg)

还可以使用下面的语法:

@startuml [-> Bob [o-> Bob

| [o->o Bob<br>[x-> Bob |
|-----------------------|
|                       |
| [<- Bob               |
| [x<- Bob              |
| Bob ->]               |
| Bob ->o]              |
| Bob o->o]             |
| Bob ->x]              |
|                       |
| Bob <-]               |
| Bob x<-]              |
|                       |

[<- Bob

![](_page_18_Picture_2.jpeg)

*1.23* 构造类型和圈点 *1* 时序图

#### 可以使用 << 和 >> 给参与者添加构造类型。

**1.23** 构造类型和圈点

<span id="page-18-0"></span>在构造类型中,你可以使用 (X,color) 格式的语法添加一个圆圈圈起来的字符。

@startuml

participant "Famous Bob" as Bob << Generated >>

```
participant Alice << (C,#ADD1B2) Testable >>
Bob->Alice: First message
```
@enduml

![](_page_18_Figure_10.jpeg)

默认使用 *guillemet* 字符来显示构造类型。你可以使用外观参数 guillemet 来修改显示行为。 @startuml

```
skinparam guillemet false
participant "Famous Bob" as Bob << Generated >>
participant Alice << (C,#ADD1B2) Testable >>
```
@enduml

![](_page_19_Figure_3.jpeg)

*1.24* 更多标题信息 *1* 时序图

participant Alice << (C,#ADD1B2) >>

@startuml

```
Bob->Alice: First message
```
participant Bob << (C,#ADD1B2) >>

@enduml

![](_page_19_Figure_8.jpeg)

#### 你可以在标题中使用 creole 格式。

**1.24** 更多标题信息

<span id="page-19-0"></span>@startuml

title \_\_Simple\_\_ \*\*communication\*\* example

Alice -> Bob: Authentication Request

Bob -> Alice: Authentication Response @enduml

![](_page_19_Figure_15.jpeg)

在标题描述中使用 \n 表示换行。

@startuml

title \_\_Simple\_\_ communication example\non several lines

Alice -> Bob: Authentication Request

@enduml

![](_page_20_Figure_4.jpeg)

*1.25* 包裹参与者 *1* 时序图

title

<u>Simple</u> communication example

@startuml

```
on <i>several</i> lines and using <font color=red>html</font>
 This is hosted by <img:sourceforge.jpg>
end title
Alice -> Bob: Authentication Request
Bob -> Alice: Authentication Response
@enduml
```

| Simple communication example<br>on several lines and using html | SOURCER RG              |
|-----------------------------------------------------------------|-------------------------|
| This is hosted by                                               |                         |
| Alice                                                           | Bob                     |
| Authentication Request                                          |                         |
|                                                                 | Authentication Response |
| Alice                                                           | Bob                     |

# **1.25** 包裹参与者 可以使用 box 和 end box 画一个盒子将参与者包裹起来。

<span id="page-20-0"></span>还可以在 box 关键字之后添加标题或者背景颜色。 @startuml

```
participant Bob
participant Alice
end box
participant Other
Bob -> Alice : hello
Alice -> Other : hello
```
box "Internal Service" #LightBlue

![](_page_21_Figure_2.jpeg)

*1.26* 移除脚注 *1* 时序图

## <span id="page-21-0"></span>@startuml

**1.26** 移除脚注

hide footbox

使用 hide footbox 关键字移除脚注。

title Footer removed

Alice -> Bob: Authentication Request Bob --> Alice: Authentication Response

@enduml

![](_page_21_Figure_9.jpeg)

## 用 skinparam 改变字体和颜色。

**1.27** 外观参数 **(skinparam)**

<span id="page-21-1"></span>可以在如下场景中使用: • 在图示的定义中,

- 在引入的文件中,
- 在命令行或者 ANT 任务提供的配置文件中。

你也可以修改其他渲染元素,如以下示例:

@startuml

```
skinparam sequenceArrowThickness 2
skinparam roundcorner 20
skinparam maxmessagesize 60
skinparam sequenceParticipant underline
```

```
actor User
participant "First Class" as A
participant "Second Class" as B
participant "Last Class" as C
```
User -> A: DoWork

![](_page_21_Figure_19.jpeg)

activate B

B -> C: DoWork activate C C --> B: WorkDone

destroy C B --> A: Request Created deactivate B

A --> User: Done deactivate A

@enduml

![](_page_22_Figure_8.jpeg)

*1.27* 外观参数 *(skinparam) 1* 时序图

skinparam backgroundColor #EEEBDC skinparam handwritten true

@startuml

skinparam sequence {

ArrowColor DeepSkyBlue ActorBorderColor DeepSkyBlue LifeLineBorderColor blue LifeLineBackgroundColor #A9DCDF

ParticipantBorderColor DeepSkyBlue

ParticipantBackgroundColor DodgerBlue ParticipantFontName Impact ParticipantFontSize 17 ParticipantFontColor #A9DCDF

ActorBackgroundColor aqua ActorFontColor DeepSkyBlue ActorFontSize 17 ActorFontName Aapex

![](_page_22_Picture_14.jpeg)

*PlantUML* 语言参考指引 *(1.2019.6)* 22 / 173

actor User

participant "First Class" as A participant "Second Class" as B

User -> A: DoWork activate A

participant "Last Class" as C

A -> B: Create Request activate B

B -> C: DoWork activate C

destroy C B --> A: Request Created deactivate B

C --> B: WorkDone

A --> User: Done deactivate A

@enduml

![](_page_23_Figure_10.jpeg)

*1.28* 填充区设置 *1* 时序图

# **1.28** 填充区设置

可以设定填充区的参数配置。 @startuml

```
skinparam ParticipantPadding 20
skinparam BoxPadding 10
```

```
box "Foo1"
participant Alice1
participant Alice2
end box
```
![](_page_23_Picture_15.jpeg)

end box Alice1 -> Bob1 : hello Alice1 -> Out : out @enduml

*1.28* 填充区设置 *1* 时序图

*2* 用例图

## <span id="page-25-0"></span>Note that you can disable the shadowing using the skinparam shadowing false command.

**2** 用例图

**2.1** 用例

Let's have few examples :

#### <span id="page-25-1"></span>也可以用关键字 usecase 来定义用例。还可以用关键字 as 定义一个别名,这个别名可以在以后定义关

系的时候使用。 @startuml

用例用圆括号括起来。

(First usecase)

(Another usecase) as (UC2) usecase UC3

```
usecase (Last\nusecase) as UC4
@enduml
```

| First usecase | Another usecase |
|---------------|-----------------|
|               |                 |

![](_page_25_Picture_11.jpeg)

**2.2** 角色

<span id="page-25-2"></span>也可以用 actor 关键字来定义角色。还可以用关键字 as 来定义一个别名,这个别名可以在以后定义关 系的时候使用。

后面我们会看到角色的定义是可选的。

@startuml

:First Actor:

:Another\nactor: as Men2 actor Men3 actor :Last actor: as Men4 @enduml

![](_page_26_Picture_2.jpeg)

*2.3* 用例描述 *2* 用例图

# <span id="page-26-0"></span>还可以使用这些分隔符:-- .. == \_\_。并且还可以在分隔符中间放置标题。

**2.3** 用例描述

@startuml usecase UC1 as "You can use several lines to define your usecase. You can also use separators. -- Several separators are possible. == And you can add titles: ..Conclusion..

如果想定义跨越多行的用例描述,可以用双引号将其裹起来。

This allows large description." @enduml

![](_page_26_Picture_7.jpeg)

# **2.4** 基础示例

用箭头 --> 连接角色和用例。 横杠 -越多,箭头越长。通过在箭头定义的后面加一个冒号及文字的方式来添加标签。

<span id="page-26-1"></span>在这个例子中,*User* 并没有定义,而是直接拿来当做一个角色使用。 @startuml User -> (Start)

```
User --> (Use the application) : A small label
:Main Admin: ---> (Use the application) : This is\nyet another\nlabel
```
![](_page_27_Figure_3.jpeg)

*2.5* 继承 *2* 用例图

#### 如果一个角色或者用例继承于另一个,那么可以用 <|--符号表示。 @startuml

**2.5** 继承

<span id="page-27-0"></span>:Main Admin: as Admin

(Use the application) as (Use) User <|-- Admin

(Start) <|-- (Use) @enduml

![](_page_27_Figure_9.jpeg)

# **2.6** 使用注释

<span id="page-27-1"></span>可以用 note left of , note right of , note top of , note bottom of 等关键字给一个对象添加注释。 注释还可以通过 note 关键字来定义,然后用.. 连接其他对象。

```
@startuml
:Main Admin: as Admin
(Use the application) as (Use)
User -> (Start)
User --> (Use)
```
note right of Admin : This is an example.

```
note right of (Use)
  A note can also
  be on several lines
end note
note "This note is connected\nto several objects." as N2
(Start) .. N2
N2 .. (Use)
@enduml
```
*2.7* 构造类型 *2* 用例图

#### 用 << 和 >> 来定义角色或者用例的构造类型。

**2.7** 构造类型

<span id="page-28-0"></span>@startuml User << Human >>

```
:Main Database: as MySql << Application >>
(Start) << One Shot >>
(Use the application) as (Use) << Main >>
User -> (Start)
User --> (Use)
MySql --> (Use)
@enduml
```
![](_page_29_Figure_2.jpeg)

*2.8* 改变箭头方向 *2* 用例图

#### 默认连接是竖直方向的,用 --表示,可以用一个横杠或点来表示水平连接。 @startuml

**2.8** 改变箭头方向

<span id="page-29-0"></span>:user: --> (Use case 1) :user: -> (Use case 2)

#### @enduml

![](_page_29_Figure_7.jpeg)

@startuml (Use case 1) <.. :user:

也可以通过翻转箭头来改变方向。

# (Use case 2) <- :user: @enduml

![](_page_29_Figure_10.jpeg)

还可以通过给箭头添加 left, right, up 或 down 等关键字来改变方向。 @startuml

```
:user: -left-> (dummyLeft)
:user: -right-> (dummyRight)
:user: -up-> (dummyUp)
:user: -down-> (dummyDown)
@enduml
```
![](_page_29_Figure_13.jpeg)

![](_page_30_Figure_2.jpeg)

*2.9* 分割图示 *2* 用例图

**2.9** 分割图示

#### 用 newpage 关键字将图示分解为多个页面。 @startuml

<span id="page-30-0"></span>:actor1: --> (Usecase1)

```
newpage
:actor2: --> (Usecase2)
@enduml
```
![](_page_30_Picture_7.jpeg)

# **2.10** 从左向右方向 默认从上往下构建图示。

<span id="page-30-1"></span>@startuml

'default top to bottom direction user1 --> (Usecase 1) user2 --> (Usecase 2) @enduml

![](_page_30_Figure_12.jpeg)

![](_page_31_Figure_2.jpeg)

*2.11* 显示参数 *2* 用例图

left to right direction user1 --> (Usecase 1)

```
@enduml
```
user2 --> (Usecase 2)

@startuml

![](_page_31_Figure_6.jpeg)

![](_page_31_Figure_7.jpeg)

#### 用 skinparam 改变字体和颜色。

**2.11** 显示参数

<span id="page-31-0"></span>可以在如下场景中使用: • 在图示的定义中,

- 在引入的文件中,
- 在命令行或者 ANT 任务提供的配置文件中。
- 你也可以给构造的角色和用例指定特殊颜色和字体。

@startuml

skinparam handwritten true skinparam usecase {

BackgroundColor DarkSeaGreen BorderColor DarkSlateGray

BackgroundColor<< Main >> YellowGreen BorderColor<< Main >> YellowGreen

ArrowColor Olive ActorBorderColor black ActorFontName Courier

```
ActorBackgroundColor<< Human >> Gold
}
```

$$\vec{y}$$

(Start) << One Shot >>

(Use the application) as (Use) << Main >> User -> (Start) User --> (Use) MySql --> (Use)

:Main Database: as MySql << Application >>

@enduml

![](_page_32_Figure_6.jpeg)

*2.12* 一个完整的例子 *2* 用例图

#### @startuml left to right direction

**2.12** 一个完整的例子

```
skinparam packageStyle rectangle
actor customer
actor clerk
rectangle checkout {
  customer -- (checkout)
  (checkout) .> (payment) : include
  (help) .> (checkout) : extends
  (checkout) -- clerk
}
@enduml
```
![](_page_32_Figure_9.jpeg)

*3* 类图

# <span id="page-33-0"></span>**3.1** 类之间的关系 类之间的关系通过下面的符号定义:

**3** 类图

#### <span id="page-33-1"></span>**Type Symbol Drawing** Extension(扩展) <|--

#### Composition(组合) \*--

| 类之间的关系通过下面的符号定义:                                                                                                                     |            |         |  |  |
|--------------------------------------------------------------------------------------------------------------------------------------|------------|---------|--|--|
| Type                                                                                                                                 | Symbol     | Drawing |  |  |
| Extension(扩展)                                                                                                                        | < --       |         |  |  |
| Composition(组合)                                                                                                                      | *--        |         |  |  |
| Aggregation(聚合)                                                                                                                      | o--        |         |  |  |
| 使用<br>来代替                                                                                                                            | -- 可以得到点线. |         |  |  |
| 在这些规则下,也可以绘制下列图形                                                                                                                     |            |         |  |  |
| @startuml<br>Class01 < -- Class02<br>Class03 *-- Class04<br>Class05 o-- Class06<br>Class07  Class08<br>Class09 -- Class10<br>@enduml |            |         |  |  |
|                                                                                                                                      |            |         |  |  |
|                                                                                                                                      |            |         |  |  |
| @startuml<br>Class11 <  Class12<br>Class13 --> Class14<br>Class15 > Class16<br>Class17  > Class18<br>Class19 <--* Class20<br>@enduml |            |         |  |  |
|                                                                                                                                      |            |         |  |  |
| @startuml<br>Class21 #-- Class22<br>Class23 x-- Class24                                                                              |            |         |  |  |

@enduml

Class27 +-- Class28 Class29 ^-- Class30

![](_page_34_Figure_2.jpeg)

*3.2* 关系上的标识 *3* 类图

### <span id="page-34-0"></span>对元素的说明,你可以在每一边使用 "" 来说明.

@startuml Class01 "1" \*-- "many" Class02 : contains

在关系之间使用标签来说明时, 使用 : 后接标签文字。

Class03 o-- Class04 : aggregation

Class05 --> "1" Class06

@enduml

![](_page_34_Figure_10.jpeg)

@startuml

class Car Driver - Car : drives >

Car \*- Wheel : have 4 > Car -- Person : < owns

@enduml

![](_page_34_Figure_15.jpeg)

### <span id="page-35-0"></span>系统检查是否有括号来判断是方法还是字段。

@startuml Object <|-- ArrayList

为了声明字段 (对象属性)或者方法,你可以使用后接字段名或方法名。

Object : equals() ArrayList : Object[] elementData ArrayList : size()

@enduml

![](_page_35_Picture_6.jpeg)

*3.3* 添加方法 *3* 类图

注意,这种语法对于类型/名字的顺序是非常灵活的。 @startuml

也可以使用 {} 把字段或者方法括起来

class Dummy {

```
String data
  void methods()
}
class Flight {
   flightNumber : Integer
   departureTime : Date
}
@enduml
```
quote> You can use {field} and {method} modifiers to override default behaviour of the parser about fields and methods. </blockquote> @startuml

你可以(显式地)使用 {field} 和 {method} 修饰符来覆盖解析器的对于字段和方法的默认行为 <block-

```
class Dummy {
  {field} A field (despite parentheses)
  {method} Some method
}
```
@enduml

| A field (despite parentheses) | Dummy<br>C |
|-------------------------------|------------|
|                               |            |
| Some method                   |            |

*3.4* 定义可访问性 *3* 类图

#### <span id="page-36-0"></span>**Character Icon for field Icon for method Visibility**

**3.4** 定义可访问性

# protected

- private

一旦你定义了域或者方法,你可以定义相应条目的可访问性质。

| Character | Icon for field | Icon for method | Visibility      |
|-----------|----------------|-----------------|-----------------|
| -         |                |                 | private         |
| #         |                |                 | protected       |
| ~         |                |                 | package private |
| +         |                |                 | public          |

-field1

```
#field2
 ~method1()
 +method2()
}
@enduml
```

| C )Dummy                    |
|-----------------------------|
| □ field1<br>� field2        |
| A method1 ()<br>@ method2() |

@startuml skinparam classAttributeIconSize 0

```
class Dummy {
 -field1
 #field2
 ~method1()
 +method2()
}
```
@enduml

| C Dummy                  |
|--------------------------|
| -field1<br>#field2       |
| ~method1()<br>+method2() |

# **3.5** 抽象与静态

```
通过修饰符 {static} 或者 {abstract},可以定义静态或者抽象的方法或者属性。
这些修饰符可以写在行的开始或者结束。也可以使用 {classifier} 这个修饰符来代替 {static}.
@startuml
```
}

}

@enduml

```
@enduml
```
{abstract} void methods()

![](_page_37_Picture_3.jpeg)

PlantUML 默认自动将方法和属性重新分组,你可以自己定义分隔符来重排方法和属性,下面的分隔符都

*3.6* 高级类体 *3* 类图

#### <span id="page-37-0"></span>是可用的:-- .. == \_\_.

**3.6** 高级类体

还可以在分隔符中添加标题: @startuml class Foo1 {

*PlantUML* 语言参考指引 *(1.2019.6)* 37 / 173

```
You can use
  several lines
  ..
  as you want
  and group
  ==
  things together.
  __
  You can have as many groups
  as you want
  --
  End of class
}
class User {
  .. Simple Getter ..
  + getName()
  + getAddress()
  .. Some setter ..
  + setName()
  __ private data __
  int age
  -- encrypted --
  String password
```
### <span id="page-38-0"></span>你可以使用 note left of , note right of , note top of , note bottom of 这些关键字来添加备注。

你还可以在类的声明末尾使用 note left, note right,note top, note bottom 来添加备注。 此外,单独用 note 这个关键字也是可以的,使用 .. 符号可以作出一条连接它与其它对象的虚线。

模板通过类关键字 ("<<" 和">>") 来定义

@startuml class Object << general >> Object <|--- ArrayList

*3.7* 备注和模板 *3* 类图

```
note top of Object : In java, every class\nextends this one.
note "This is a floating note" as N1
```
note "This note is connected\nto several objects." as N2

```
N2 .. ArrayList
class Foo
note left: On last defined class
```
@enduml

Object .. N2

![](_page_38_Figure_10.jpeg)

# **3.8** 更多注释 可以在注释中使用部分 html 标签:

<span id="page-38-1"></span>• <b>

- <u>
- 
- <i>
- <s>, <del>, <strike>
- <font color="#AAAAAA"> or <font color="colorName">
- <color:#AAAAAA> or <color:colorName>
- <size:nn> to change font size

@startuml

class Foo note left: On last defined class

你也可以在定义的 class 之后直接使用 note left, note right, note top, note bottom 来定义注释。

*3.9* 链接的注释 *3* 类图

```
note top of Object
  In java, <size:18>every</size> <u>class</u>
  <b>extends</b>
  <i>this</i> one.
end note
note as N1
  This note is <u>also</u>
  <b><color:royalBlue>on several</color>
  <s>words</s> lines
  And this is hosted by <img:sourceforge.jpg>
end note
@enduml
```
![](_page_39_Figure_8.jpeg)

# **3.9** 链接的注释 在定义链接之后,你可以用 note on link 给链接添加注释

class Dummy

如果想要改变注释相对于标签的位置,你也可以用 note left on link,note right on link,note bottom on link。(对应位置分别在 label 的左边,右边,下边) @startuml

Dummy --> Foo : A link note on link #red: note that is red

Dummy --> Foo2 : Another link note right on link #blue this is my note on right link and in blue end note

@enduml

![](_page_40_Picture_2.jpeg)

*3.10* 抽象类和接口 *3* 类图

#### 用关键字 abstract 或 abstract class 来定义抽象类。抽象类用斜体显示。也可以使用 interface, annotation 和 enum 关键字。

<span id="page-40-0"></span>@startuml abstract class AbstractList

abstract AbstractCollection

```
interface List
interface Collection
List <|-- AbstractList
Collection <|-- AbstractCollection
Collection <|- List
AbstractCollection <|- AbstractList
AbstractList <|-- ArrayList
class ArrayList {
  Object[] elementData
  size()
}
enum TimeUnit {
  DAYS
  HOURS
  MINUTES
}
annotation SuppressWarnings
@enduml
```
![](_page_41_Figure_2.jpeg)

*3.11* 使用非字母字符 *3* 类图

#### 如果你想在类(或者枚举)的显示中使用非字母符号,你可以: • 在类的定义中使用 as 关键字

<span id="page-41-0"></span>• 在类名旁边加上 ""

- @startuml
- class "This is my class" as class1

@enduml

```
class class2 as "It works this way too"
class2 *-- "foo/dummy" : use
```
![](_page_41_Figure_9.jpeg)

# **3.12** 隐藏属性、函数等 通过使用命令"hide/show",你可以用参数表示类的显示方式。

基础命令是: hide empty members. 这个命令会隐藏空白的方法和属性。 除 empty members 外,你可以用: • empty fields 或者 empty attributes 空属性,

- empty methods 空函数,
- 
- fields 或 attributes 隐藏字段或属性,即使是被定义了
- methods 隐藏方法,即使是被定义了
- members 隐藏字段 和 方法,即使是被定义了
- circle 类名前带圈的,

• class 所有类,

```
• interface 所有接口,
  • enum 所有枚举,
  • <<foo1>> 实现 foo1 的类,
  • 一个既定的类名。
你可以使用 show/hide 命令来定义相关规则和例外。
@startuml
class Dummy1 {
 +myMethods()
}
class Dummy2 {
 +hiddenMethod()
}
```

```
class Dummy3 <<Serializable>> {
String name
}
hide members
hide <<Serializable>> circle
```

```
show Dummy1 methods
show <<Serializable>> fields
@enduml
```
![](_page_42_Picture_6.jpeg)

*3.13* 隐藏类 *3* 类图

![](_page_42_Picture_7.jpeg)

# **3.13** 隐藏类 你也可以使用 show/hide 命令来隐藏类

<span id="page-42-0"></span>如果你定义了一个大的!included 文件,且想在文件包含之后隐藏部分类,该功能会很有帮助。

@startuml

```
class Foo1
class Foo2
Foo2 *-- Foo1
```
hide Foo2

@enduml

![](_page_43_Picture_2.jpeg)

*3.14* 泛型(*generics*) *3* 类图

## <span id="page-43-0"></span>@startuml

你可以用 < 和 > 来定义类的泛型。

**3.14** 泛型(**generics**)

| 你可以用<br>< 和<br>> 来定义类的泛型。                                        |
|------------------------------------------------------------------|
| @startuml                                                        |
| class Foo extends Element {<br>int size()<br>}<br>Foo *- Element |
| @enduml                                                          |
|                                                                  |

**3.15** 指定标记(**Spot**)

It is possible to disable this drawing using skinparam genericDisplay old command.

#### 通常标记字符 (C, I, E or A) 用于标记类 (classes), 接口(interface), 枚举(enum)和抽象类(abstract classes)

<span id="page-43-1"></span>. 但是当你想定义原型时,可以增加对应的单个字符及颜色,来定义自己的标记(spot),就像下面一样:

@startuml class System << (S,#FF7700) Singleton >>

```
class Date << (D,orchid) >>
@enduml
```
![](_page_43_Picture_10.jpeg)

# **3.16** 包

<span id="page-43-2"></span>你可以通过关键词 package 声明包,同时可选的来声明对应的背景色(通过使用 html 色彩代码或名称)。 注意:包可以被定义为嵌套。 @startuml

```
package "Classic Collections" #DDDDDD {
  Object <|-- ArrayList
}
```

```
package net.sourceforge.plantuml {
```
![](_page_43_Figure_16.jpeg)

}

```
@enduml
```
![](_page_44_Figure_4.jpeg)

*3.17* 包样式 *3* 类图

#### <span id="page-44-0"></span>包可以定义不同的样式。 你可以通过以下的命令来设置默认样式: skinparam packageStyle, 或者对包使用对应的模板:

**3.17** 包样式

```
@startuml
```
scale 750 width

```
package foo1 <<Node>> {
  class Class1
}
package foo2 <<Rectangle>> {
  class Class2
}
package foo3 <<Folder>> {
  class Class3
}
package foo4 <<Frame>> {
  class Class4
}
package foo5 <<Cloud>> {
  class Class5
}
package foo6 <<Database>> {
  class Class6
}
@enduml
```
![](_page_44_Picture_10.jpeg)

![](_page_45_Figure_2.jpeg)

*3.18* 命名空间(*Namespaces*) *3* 类图

skinparam packageStyle rectangle

```
package foo1.foo2 {
```

```
}
```

```
package foo1.foo2.foo3 {
  class Object
}
foo1.foo2 +-- foo1.foo2.foo3
```

```
@enduml
```
![](_page_45_Picture_10.jpeg)

# **3.18** 命名空间(**Namespaces**) 在使用包(package)时(区别于命名空间),类名是类的唯一标识。也就意味着,在不同的包(package)

<span id="page-45-0"></span>中的类,不能使用相同的类名。 <blockquote> In packages, the name of a class is the unique identifier of this class. It means that you cannot have

two classes with the very same name in different packages. </blockquote> 在那种情况下(译注:同名、不同全限定名类),你应该使用命名空间来取而代之。<blockquote> In that

case, you should use namespaces instead of packages. </blockquote> 你可以从其他命名空间,使用全限定名来引用类,默认命名空间(译注:无名的命名空间)下的类,以一

个"." 开头(的类名)来引用(译注:示例中的 BaseClass). <blockquote> You can refer to classes from other namespaces by fully qualify them. Classes from the default

namespace are qualified with a starting dot. </blockquote> 注意:你不用显示地创建命名空间:一个使用全限定名的类会自动被放置到对应的命名空间。<blockquote>

Note that you don't have to explicitly create namespace : a fully qualified class is automatically put in the right namespace. </blockquote> @startuml

class BaseClass

namespace net.dummy #DDDDDD {

![](_page_45_Picture_21.jpeg)

.BaseClass <|- Meeting

```
}
namespace net.foo {
  net.dummy.Person <|- Person
  .BaseClass <|-- Person
  net.dummy.Meeting o-- Person
}
BaseClass <|-- net.unused.Person
@enduml
```
![](_page_46_Figure_4.jpeg)

*3.19* 自动创建命名空间 *3* 类图

**3.19** 自动创建命名空间

### 使用命令 set namespaceSeparator ??? 你可以自定义命名空间分隔符(为"."以外的字符).

```
@startuml
set namespaceSeparator ::
```

```
class X1::X2::foo {
  some info
}
```
@enduml

![](_page_46_Picture_10.jpeg)

禁止自动创建包则可以使用 set namespaceSeparator none.

@startuml

```
set namespaceSeparator none
class X1.X2.foo {
  some info
```
![](_page_46_Picture_14.jpeg)

@enduml

![](_page_47_Picture_4.jpeg)

*3.20* 棒棒糖接口 *3* 类图

### <span id="page-47-0"></span>• bar ()- foo

**3.20** 棒棒糖接口

• bar ()-- foo

需要定义棒棒糖样式的接口时可以遵循以下语法:

- foo -() bar
- @startuml
- class foo

bar ()- foo @enduml

![](_page_47_Picture_11.jpeg)

#### 类之间默认采用两个破折号 -- 显示出垂直方向的线. 要得到水平方向的可以像这样使用单破折号 (或者 点):

**3.21** 改变箭头方向

<span id="page-47-1"></span>@startuml Room o- Student

Room \*-- Chair @enduml

![](_page_47_Figure_15.jpeg)

你也可以通过改变倒置链接来改变方向 @startuml

Student -o Room Chair --\* Room @enduml

@startuml

![](_page_48_Figure_2.jpeg)

*3.22* "关系"类 *3* 类图

foo -left-> dummyLeft foo -right-> dummyRight

![](_page_48_Figure_4.jpeg)

or the two first characters (-do-). Please note that you should not abuse this functionality : *Graphviz* gives usually good results without tweaking.

# 你可以在定义了两个类之间的关系后定义一个 关系类 *association class* 例如:

**3.22** "关系"类

```
@startuml
```

```
class Student {
  Name
}
Student "0..*" - "1..*" Course
(Student, Course) .. Enrollment
class Enrollment {
  drop()
  cancel()
}
@enduml
```
![](_page_48_Figure_10.jpeg)

}

}

![](_page_49_Figure_2.jpeg)

![](_page_49_Figure_3.jpeg)

*3.23* 皮肤参数 *3* 类图

# **3.23** 皮肤参数 用 skinparam 改变字体和颜色。

<span id="page-49-0"></span>可以在如下场景中使用: • 在图示的定义中,

- 在引入的文件中,
- 
- 在命令行或者 ANT 任务提供的配置文件中。

@startuml

skinparam class { BackgroundColor PaleGreen ArrowColor SeaGreen BorderColor SpringGreen

![](_page_49_Figure_11.jpeg)

*PlantUML* 语言参考指引 *(1.2019.6)* 49 / 173

```
Class01 "1" *-- "many" Class02 : contains
Class03 o-- Class04 : aggregation
@enduml
```
![](_page_50_Figure_2.jpeg)

*3.24 Skinned Stereotypes 3* 类图

#### <span id="page-50-0"></span>You can define specific color and fonts for stereotyped classes. @startuml

**3.24 Skinned Stereotypes**

skinparam class { BackgroundColor PaleGreen

```
ArrowColor SeaGreen
BorderColor SpringGreen
BackgroundColor<<Foo>> Wheat
BorderColor<<Foo>> Tomato
}
skinparam stereotypeCBackgroundColor YellowGreen
skinparam stereotypeCBackgroundColor<< Foo >> DimGray
Class01 <<Foo>>
Class03 <<Foo>>
Class01 "1" *-- "many" Class02 : contains
Class03 o-- Class04 : aggregation
@enduml
```
# **3.25 Color gradient**

<span id="page-50-1"></span>It's possible to declare individual color for classes or note using the # notation.

$$
\begin{array}{ccc}
\mathbb{Z} & \#\mathbb{Z} & \mathbb{Z} \\
\end{array}
$$

• /,

• \,

*3.26* 辅助布局 *3* 类图

• |,

- or -
- depending the direction of the gradient.
- For example, you could have:

@startuml

skinparam backgroundcolor AntiqueWhite/Gold

```
skinparam classBackgroundColor Wheat|CornflowerBlue
```

```
class Foo #red-green
note left of Foo #blue\9932CC
  this is my
  note on this class
end note
package example #GreenYellow/LightGoldenRodYellow {
  class Dummy
}
```

```
@enduml
```
![](_page_51_Figure_14.jpeg)

## 有时候,默认布局并不完美...

**3.26** 辅助布局

<span id="page-51-0"></span>你可以使用 together 关键词将某些类进行分组:布局引擎会尝试将它们捆绑在一起(如同在一个包

(package) 内) 你也可以使用建立 隐藏链接的方式来强制布局

@startuml

class Bar1

```
class Bar2
together {
  class Together1
  class Together2
  class Together3
}
Together1 - Together2
Together2 - Together3
Together2 -[hidden]--> Bar1
Bar1 -[hidden]> Bar2
```

$$\mathbb{R}$$

![](_page_52_Picture_3.jpeg)

*3.27* 拆分大文件 *3* 类图

![](_page_52_Figure_4.jpeg)

#### <span id="page-52-0"></span>有些情况下,会有一些很大的图片文件。 可以用 page (hpages)x(vpages) 这个命令把生成的图片文件拆分成若干个文件。

**3.27** 拆分大文件

```
hpages 用来表示水平方向页面数,and vpages 用来表示垂直方面页面数。
你也可以使用特定的皮肤设定来给分页添加边框(见例子)
@startuml
' Split into 4 pages
page 2x2
skinparam pageMargin 10
skinparam pageExternalColor gray
skinparam pageBorderColor black
class BaseClass
namespace net.dummy #DDDDDD {
.BaseClass <|-- Person
Meeting o-- Person
.BaseClass <|- Meeting
}
namespace net.foo {
 net.dummy.Person <|- Person
 .BaseClass <|-- Person
 net.dummy.Meeting o-- Person
}
BaseClass <|-- net.unused.Person
@enduml
```
![](_page_52_Figure_8.jpeg)

![](_page_53_Figure_2.jpeg)

*3.27* 拆分大文件 *3* 类图

![](_page_53_Figure_3.jpeg)

*4* 活动图

# <span id="page-54-0"></span>**4.1** 简单活动 使用 (\*) 作为活动图的开始点和结束点。

**4** 活动图

<span id="page-54-1"></span>有时,你可能想用 (\*top) 强制开始点位于图示的顶端。

使用 --> 绘制箭头。 @startuml (\*) --> "First Activity" "First Activity" --> (\*)

@enduml

![](_page_54_Picture_6.jpeg)

### 默认情况下,箭头开始于最接近的活动。

**4.2** 箭头上的标签

<span id="page-54-2"></span>可以用 [和] 放在箭头定义的后面来添加标签。 @startuml (\*) --> "First Activity"

-->[You can put also labels] "Second Activity" --> (\*) @enduml

![](_page_54_Picture_11.jpeg)

**4.3** 改变箭头方向

<span id="page-54-3"></span>你可以使用 -> 定义水平方向箭头,还可以使用下列语法强制指定箭头的方向:

• -down-> (default arrow)

- @startuml
	-
- (\*) -up-> "First Activity"

• -up->

-right-> "Second Activity" --> "Third Activity"

```
-left-> (*)
@enduml
```
![](_page_55_Figure_8.jpeg)

*4.4* 分支 *4* 活动图

#### 你可以使用关键字 if/then/else 创建分支。 @startuml

**4.4** 分支

<span id="page-55-0"></span>(\*) --> "Initialization"

```
if "Some Test" then
```

```
--> "Another activity"
  -right-> (*)
else
  ->[false] "Something else"
  -->[Ending process] (*)
endif
@enduml
```
-->[true] "Some Activity"

![](_page_55_Figure_14.jpeg)

不过,有时你可能需要重复定义同一个活动:

--> "run command" else --> "run command" Endif -->(\*) @enduml

If "input is verbose" then --> [Yes] "turn on verbosity"

![](_page_56_Figure_3.jpeg)

*4.5* 更多分支 *4* 活动图

默认情况下,一个分支连接上一个最新的活动,但是也可以使用 if 关键字进行连接。

**4.5** 更多分支

<span id="page-56-0"></span>还可以嵌套定义分支。 @startuml

(\*) --> if "Some Test" then

```
-->[true] "activity 1"
  if "" then
-> "activity 3" as a3
  else
if "Other test" then
  -left-> "activity 5"
else
  --> "activity 6"
endif
  endif
else
  ->[false] "activity 2"
endif
```
else

```
endif
@enduml
```
--> "activity 7"

-> "activity 8"

![](_page_57_Figure_4.jpeg)

*4.6* 同步 *4* 活动图

#### 你可以使用 === code === 来显示同步条。

**4.6** 同步

```
@startuml
(*) --> ===B1===
--> "Parallel Activity 1"
--> ===B2===
===B1=== --> "Parallel Activity 2"
--> ===B2===
--> (*)
@enduml
```
![](_page_58_Figure_2.jpeg)

*4.7* 长的活动描述 *4* 活动图

#### <span id="page-58-0"></span>定义活动时可以用 \n 来定义跨越多行的描述。 还可以用 as 关键字给活动起一个短的别名。这个别名可以在接下来的图示定义中使用。

**4.7** 长的活动描述

@startuml

(\*) -left-> "this <size:20>activity</size>

## is <b>very</b> <color:red>long2</color>

```
and defined on several lines
that contains many <i>text</i>" as A1
-up-> "Another activity\n on several lines"
```

```
A1 --> "Short activity <img:sourceforge.jpg>"
@enduml
```
![](_page_58_Figure_10.jpeg)

# **4.8** 注释

<span id="page-58-1"></span>如果想给开始点添加注释,只需把注释的定义放在活动图最开始的地方即可。 也可以用关键字 endnote 定义多行注释。

你可以在活动定义之后用 note left, note right, note top or note bottom, 命令给活动添加注释。

```
@startuml
```

```
(*) --> "Some Activity"
note right: This activity has to be defined
"Some Activity" --> (*)
```
several lines

![](_page_59_Figure_2.jpeg)

*4.9* 分区 *4* 活动图

#### <span id="page-59-0"></span>用关键字 partition 定义分区,还可以设置背景色 (用颜色名或者颜色值)。 定义活动的时候,它自动被放置到最新的分区中。

用} 结束分区的定义。 @startuml partition Conductor { (\*) --> "Climbs on Platform" --> === S1 === --> Bows } partition Audience #LightSkyBlue { === S1 === --> Applauds } partition Conductor { Bows --> === S2 ===

```
--> WavesArmes
  Applauds --> === S2 ===
}
partition Orchestra #CCCCEE {
  WavesArmes --> Introduction
  --> "Play music"
}
```

```
@enduml
```
![](_page_59_Picture_7.jpeg)

![](_page_60_Figure_2.jpeg)

*4.10* 显示参数 *4* 活动图

### 用 skinparam 命令修改字体和颜色。

**4.10** 显示参数

<span id="page-60-0"></span>如下场景可用: • 在图示定义中

- 在引入的文件中
- 在命令行或 ANT 任务提供的配置文件中。
- 还可以为构造类型指定特殊颜色和字体。

@startuml

```
skinparam backgroundColor #AAFFFF
```

```
skinparam activity {
  StartColor red
  BarColor SaddleBrown
  EndColor Silver
  BackgroundColor Peru
  BackgroundColor<< Begin >> Olive
  BorderColor Peru
  FontName Impact
}
(*) --> "Climbs on Platform" << Begin >>
```

| --> === S1 === |  |
|----------------|--|
| --> Bows       |  |
| --> === S2 === |  |
| --> WavesArmes |  |
|                |  |

![](_page_61_Picture_3.jpeg)

*4.11* 八边形活动 *4* 活动图

#### 可用用 skinparam activityShape octagon 命令将活动的外形改为八边形。

**4.11** 八边形活动

<span id="page-61-0"></span>@startuml 'Default is skinparam activityShape roundBox skinparam activityShape octagon (\*) --> "First Activity"

```
"First Activity" --> (*)
@enduml
```
![](_page_61_Picture_8.jpeg)

**4.12** 一个完整的例子

<span id="page-61-1"></span>@startuml title Servlet Container

(\*) --> "ClickServlet.handleRequest()"

![](_page_61_Picture_12.jpeg)

if "Page.onSecurityCheck" then ->[true] "Page.onInit()"

*4.12* 一个完整的例子 *4* 活动图

```
if "isForward?" then
   ->[no] "Process controls"
   if "continue processing?" then
 -->[yes] ===RENDERING===
   else
 -->[no] ===REDIRECT_CHECK===
   endif
  else
   -->[yes] ===RENDERING===
  endif
  if "is Post?" then
-->[yes] "Page.onPost()"
--> "Page.onRender()" as render
--> ===REDIRECT_CHECK===
  else
-->[no] "Page.onGet()"
--> render
  endif
else
  -->[false] ===REDIRECT_CHECK===
endif
if "Do redirect?" then
 ->[yes] "redirect request"
 --> ==BEFORE_DESTROY===
else
 if "Do Forward?" then
  -left->[yes] "Forward request"
  --> ==BEFORE_DESTROY===
 else
  -right->[no] "Render page template"
  --> ==BEFORE_DESTROY===
 endif
endif
--> "Page.onDestroy()"
-->(*)
@enduml
```
![](_page_62_Figure_3.jpeg)

![](_page_63_Figure_2.jpeg)

*4.12* 一个完整的例子 *4* 活动图

#### *PlantUML* 语言参考指引 *(1.2019.6)* 63 / 173

*5* 活动图 *(*新语法 *)*

## <span id="page-64-0"></span>所以从 V7947 开始提出一种全新的、更好的语法格式和软件实现供用户使用 (beta 版)。

**5** 活动图 **(**新语法**)**

就像序列图一样,新的软件实现的另一个优点是它不再依赖与 Graphviz。 新的语法将会替换旧的语法。然而考虑到兼容性,旧的语法仍被能够使用以确保向前兼容。 但是我们鼓励用户使用新的语法格式。 **5.1** 简单活动图

当前活动图 (activity diagram) 的语法有诸多限制和缺点,比如代码难以维护。

## <span id="page-64-1"></span>文本格式支持 creole wiki 语法。

活动默认安装它们定义的顺序就行连接。

活动标签 (activity label) 以冒号开始,以分号结束。

@startuml

:Hello world; :This is on defined on

```
several **lines**;
@enduml
```
![](_page_64_Figure_8.jpeg)

#### 你可以使用关键字 start 和 stop 表示图示的开始和结束。

**5.2** 开始**/**结束

<span id="page-64-2"></span>@startuml start

```
:Hello world;
:This is on defined on
several **lines**;
stop
@enduml
```
![](_page_64_Picture_12.jpeg)

也可以使用 end 关键字。

```
@startuml
start
:Hello world;
:This is on defined on
several **lines**;
```
*PlantUML* 语言参考指引 *(1.2019.6)* 64 / 173

![](_page_65_Picture_3.jpeg)

*5.3* 条件语句 *5* 活动图 *(*新语法 *)*

#### <span id="page-65-0"></span>在图示中可以使用关键字 if,then 和 else 设置分支测试。标注文字则放在括号中。 @startuml

**5.3** 条件语句

start

if (Graphviz installed?) then (yes) :process all\ndiagrams;

```
else (no)
  :process only
  __sequence__ and __activity__ diagrams;
endif
stop
```
@enduml

![](_page_65_Figure_10.jpeg)

@startuml

```
start
if (condition A) then (yes)
  :Text 1;
elseif (condition B) then (yes)
  :Text 2;
  stop
elseif (condition C) then (yes)
  :Text 3;
elseif (condition D) then (yes)
  :Text 4;
else (nothing)
  :Text else;
```
@enduml

![](_page_66_Figure_3.jpeg)

*5.4* 重复循环 *5* 活动图 *(*新语法 *)*

#### <span id="page-66-0"></span>你可以使用关键字 repeat 和 repeatwhile 进行重复循环。 @startuml

**5.4** 重复循环

start

repeat :read data;

:generate diagrams;

```
repeat while (more data?)
stop
```
@enduml

![](_page_66_Figure_12.jpeg)

# **5.5 while** 循环

<span id="page-66-1"></span>可以使用关键字 while 和 end while 进行 while 循环。 @startuml

start

# stop @enduml

:generate diagrams;

@startuml

endwhile

![](_page_67_Figure_5.jpeg)

*5.6* 并行处理 *5* 活动图 *(*新语法 *)*

while (check filesize ?) is (not empty)

```
:read file;
endwhile (empty)
:close file;
@enduml
```
![](_page_67_Figure_8.jpeg)

# **5.6** 并行处理 你可以使用关键字 fork,fork again 和 end fork 表示并行处理。

<span id="page-67-0"></span>@startuml

start

```
if (multiprocessor?) then (yes)
  fork
:Treatment 1;
  fork again
:Treatment 2;
  end fork
else (monoproc)
  :Treatment 1;
  :Treatment 2;
endif
```
![](_page_67_Figure_13.jpeg)

![](_page_68_Figure_3.jpeg)

*5.7* 注释 *5* 活动图 *(*新语法 *)*

#### <span id="page-68-0"></span>文本格式支持 creole wiki 语法。 A note can be floating, using floating keyword.

**5.7** 注释

@startuml

start :foo1;

```
floating note left: This is a note
:foo2;
note right
  This note is on several
  //lines// and can
  contain <b>HTML</b>
  ====
  * Calling the method ""foo()"" is prohibited
end note
stop
@enduml
```
![](_page_68_Figure_10.jpeg)

# **5.8** 颜色

```
你可以为活动 (activity) 指定一种颜色。
@startuml
```

```
start
:starting progress;
#HotPink:reading configuration files
```
![](_page_68_Figure_14.jpeg)

@enduml

![](_page_69_Figure_4.jpeg)

*5.9* 箭头 *5* 活动图 *(*新语法*)*

#### 使用 -> 标记,你可以给箭头添加文字或者修改箭头颜色。 同时,你也可以选择点状 (dotted),条状 (dashed),加粗或者是隐式箭头

**5.9** 箭头

```
@startuml
:foo1;
-> You can put text on arrows;
if (test) then
  -[#blue]->
  :foo2;
  -[#green,dashed]-> The text can
  also be on several lines
  and **very** long...;
  :foo3;
else
  -[#black,dotted]->
  :foo4;
endif
-[#gray,bold]->
:foo5;
@enduml
```
*PlantUML* 语言参考指引 *(1.2019.6)* 69 / 173

#### <span id="page-70-0"></span>@startuml start

:Some activity;

你可以使用括号定义连接器。

```
(A)
detach
(A)
:Other activity;
@enduml
```
![](_page_70_Figure_5.jpeg)

*5.10* 连接器 *(Connector) 5* 活动图 *(*新语法*)*

## 通过定义分区 (partition),你可以把多个活动组合 (group) 在一起。

**5.11** 组合 **(grouping)**

<span id="page-70-1"></span>@startuml start

```
partition Initialization {
:read config file;
:init internal variable;
}
partition Running {
:wait for user interaction;
:print information;
}
stop
@enduml
```
![](_page_71_Figure_2.jpeg)

*5.12* 泳道 *(Swimlanes) 5* 活动图 *(*新语法*)*

#### 你可以使用管道符 | 来定义泳道。 还可以改变泳道的颜色。

**5.12** 泳道 **(Swimlanes)**

<span id="page-71-0"></span>@startuml |Swimlane1| start :foo1; |#AntiqueWhite|Swimlane2| :foo2; :foo3; |Swimlane1| :foo4; |Swimlane2| :foo5; stop @enduml

![](_page_72_Picture_2.jpeg)

*5.13* 分离 *(detach) 5* 活动图 *(*新语法*)*

## 可以使用关键字 detach 移除箭头。

<span id="page-72-0"></span>@startuml

**5.13** 分离 **(detach)**

```
:start;
 fork
   :foo1;
   :foo2;
 fork again
   :foo3;
   detach
 endfork
 if (foo4) then
   :foo5;
   detach
 endif
 :foo6;
 detach
 :foo7;
 stop
@enduml
```
![](_page_73_Picture_2.jpeg)

*5.14* 特殊领域语言 *(SDL) 5* 活动图 *(*新语法 *)*

#### 通过修改活动标签最后的分号分隔符 (;),可以为活动设置不同的形状。

**5.14** 特殊领域语言 **(SDL)**

<span id="page-73-0"></span>• | • <

• > • / • ] • } @startuml :Ready; :next(o)| :Receiving; split :nak(i)< :ack(o)> split again :ack(i)< :next(o) on several line| :i := i + 1] :ack(o)> split again :err(i)< :nak(o)> split again :foo/ split again :i > 5}

:finish; @enduml

![](_page_74_Figure_2.jpeg)

*5.15* 一个完整的例子 *5* 活动图 *(*新语法 *)*

### @startuml

**5.15** 一个完整的例子

```
start
```

```
:ClickServlet.handleRequest();
:new page;
if (Page.onSecurityCheck) then (true)
  :Page.onInit();
  if (isForward?) then (no)
:Process controls;
if (continue processing?) then (no)
  stop
endif
if (isPost?) then (yes)
  :Page.onPost();
else (no)
  :Page.onGet();
endif
:Page.onRender();
  endif
else (false)
endif
if (do redirect?) then (yes)
```
![](_page_74_Picture_6.jpeg)

:Forward request;

```
else (no)
:Render page template;
  endif
endif
stop
@enduml
```
if (do forward?) then (yes)

![](_page_75_Figure_5.jpeg)

*5.15* 一个完整的例子 *5* 活动图 *(*新语法*)*

*6* 组件图

我们来看几个例子:

**6** 组件图

<span id="page-76-0"></span>**6.1** 组件

#### <span id="page-76-1"></span>还可以使用关键字 component 定义一个组件。并且可以用关键字 as 给组件定义一个别名。这个别名可

@startuml

以在稍后定义关系的时候使用。

组件必须用中括号括起来。

[First component]

[Another component] as Comp2

component Comp3

component [Last\ncomponent] as Comp4 @enduml

![](_page_76_Figure_9.jpeg)

#### 接口可以使用 () 来定义 (因为这个看起来像个圆)。

**6.2** 接口

<span id="page-76-2"></span>还可以使用关键字 interface 关键字来定义接口。并且还可以使用关键字 as 定义一个别名。这个别名 可以在稍后定义关系的时候使用。

我们稍后可以看到,接口的定义是可选的。

@startuml

() "First Interface"

```
() "Another interface" as Interf2
interface Interf3
interface "Last\ninterface" as Interf4
@enduml
```
![](_page_76_Picture_17.jpeg)

#### <span id="page-77-0"></span>@startuml

DataAccess - [First Component] [First Component] ..> HTTP : use

元素之间可以使用虚线 (..)、直线 (--)、箭头 (-->) 进行连接。

@enduml

![](_page_77_Figure_7.jpeg)

*6.3* 基础的示例 *6* 组件图

#### 你可以使用 note left of , note right of , note top of , note bottom of 等关键字定义相对于对象 位置的注释。

**6.4** 使用注释

<span id="page-77-1"></span>也可以使用关键字 note 单独定义注释,然后使用虚线 (..) 将其连接到其他对象。 @startuml

interface "Data Access" as DA

DA - [First Component] [First Component] ..> HTTP : use

note left of HTTP : Web Service only

note right of [First Component]

A note can also be on several lines end note @enduml

![](_page_77_Figure_17.jpeg)

# **6.5** 组合组件

<span id="page-77-2"></span>你可以使用多个关键字将组件和接口组合在一起。

### • package

*6.5* 组合组件 *6* 组件图

- frame • cloud
- database
- @startuml
	-
- package "Some Group" {

```
HTTP - [First Component]
[Another Component]
```

```
}
node "Other Groups" {
  FTP - [Second Component]
  [First Component] --> FTP
}
cloud {
  [Example 1]
}
database "MySql" {
  folder "This is my folder" {
[Folder 3]
  }
  frame "Foo" {
[Frame 4]
  }
}
[Another Component] --> [Example 1]
```

```
[Example 1] --> [Folder 3]
[Folder 3] --> [Frame 4]
@enduml
```
![](_page_79_Figure_2.jpeg)

*6.6* 改变箭头方向 *6* 组件图

默认情况下,对象之间用 --连接,并且连接是竖直的。不过可以使用一个横线或者点设置水平方向的连

**6.6** 改变箭头方向

@startuml [Component] --> Interface1

[Component] -> Interface2

<span id="page-79-0"></span>接,就行这样:

![](_page_79_Figure_6.jpeg)

![](_page_79_Figure_7.jpeg)

也可以使用反向连接: @startuml

Interface1 <-- [Component] Interface2 <- [Component] @enduml

$$\vec{\otimes}$$

@startuml

![](_page_80_Figure_2.jpeg)

*6.7* 使用 *UML2* 标记符 *6* 组件图

[Component] -left-> left [Component] -right-> right

```
[Component] -up-> up
[Component] -down-> down
@enduml
```
![](_page_80_Figure_5.jpeg)

请不要乱用这些功能:*Graphviz*(PlantUML 的后端引擎) 不喜欢这个样子。

# **6.7** 使用 **UML2** 标记符 命令 skinparam componentStyle uml2 可以切换到 UML2 标记符。

<span id="page-80-0"></span>@startuml

skinparam componentStyle uml2 interface "Data Access" as DA

DA - [First Component]

[First Component] ..> HTTP : use

@enduml

![](_page_80_Figure_13.jpeg)

![](_page_81_Figure_2.jpeg)

*6.8* 长描述 *6* 组件图

## @startuml

**6.8** 长描述

component comp1 [ This component

可以用方括号"[ ]" 在连线上添加描述。

has a long comment on several lines ] @enduml

#### 你可以在声明一个组件时加上颜色的声明。

**6.9** 不同的颜色表示

<span id="page-81-0"></span>@startuml component [Web Server] #Yellow

```
@enduml
```
# **6.10** 在定型组件中使用精灵图 你可以在定型组件中使用精灵图(sprite)。

<span id="page-81-1"></span>@startuml

```
sprite $businessProcess [16x16/16] {
FFFFFFFFFFFFFFFF
FFFFFFFFFFFFFFFF
FFFFFFFFFFFFFFFF
FFFFFFFFFFFFFFFF
FFFFFFFFFF0FFFFF
FFFFFFFFFF00FFFF
FF00000000000FFF
FF000000000000FF
FF00000000000FFF
FFFFFFFFFF00FFFF
FFFFFFFFFF0FFFFF
```
![](_page_81_Figure_14.jpeg)

FFFFFFFFFFFFFFFF

```
FFFFFFFFFFFFFFFF
}
rectangle " End to End\nbusiness process" <<$businessProcess>> {
 rectangle "inner process 1" <<$businessProcess>> as src
 rectangle "inner process 2" <<$businessProcess>> as tgt
 src -> tgt
}
@enduml
```
![](_page_82_Figure_3.jpeg)

*6.11* 显示参数 *6* 组件图

#### 用 skinparam 改变字体和颜色。

**6.11** 显示参数

可以在如下场景中使用:

• 在图示的定义中,

- 在引入的文件中,
- 在命令行或者 ANT 任务提供的配置文件中。
- 可以为构造类型和接口定义特殊的颜色和字体。

@startuml

skinparam interface {

```
backgroundColor RosyBrown
  borderColor orange
}
skinparam component {
  FontSize 13
  BackgroundColor<<Apache>> Red
  BorderColor<<Apache>> #FF6655
  FontName Courier
  BorderColor black
  BackgroundColor gold
  ArrowFontName Impact
  ArrowColor #FF6655
  ArrowFontColor #777777
}
() "Data Access" as DA
DA - [First Component]
[First Component] ..> () HTTP : use
```
![](_page_82_Figure_13.jpeg)

@enduml

```
@startuml
[AA] <<static lib>>
[BB] <<shared lib>>
[CC] <<static lib>>
node node1
node node2 <<shared node>>
database Production
skinparam component {
backgroundColor<<static lib>> DarkKhaki
backgroundColor<<shared lib>> Green
}
skinparam node {
borderColor Green
backgroundColor Yellow
backgroundColor<<shared node>> Magenta
}
skinparam databaseBackgroundColor Aqua
@enduml
```
![](_page_83_Picture_3.jpeg)

*6.11* 显示参数 *6* 组件图

*7* 状态图

# <span id="page-84-0"></span>**7.1** 简单状态 使用 ([\*]) 开始和结束状态图。

**7** 状态图

#### <span id="page-84-1"></span>使用 --> 添加箭头。

@startuml [\*] --> State1

#### State1 --> [\*] State1 : this is a string

```
State1 : this is another string
State1 -> State2
State2 --> [*]
```

```
@enduml
```
![](_page_84_Figure_8.jpeg)

## You can use hide empty description to render state as simple box.

**7.2 Change state rendering**

<span id="page-84-2"></span>@startuml hide empty description

```
[*] --> State1
State1 --> [*]
State1 : this is a string
State1 : this is another string
State1 -> State2
State2 --> [*]
@enduml
```

$$\mathbb{S}$$

![](_page_85_Figure_2.jpeg)

*7.3* 合成状态 *7* 状态图

#### 一个状态也可能是合成的,必须使用关键字 state 和花括号来定义合成状态。 @startuml

**7.3** 合成状态

```
scale 350 width
[*] --> NotShooting
state NotShooting {
  [*] --> Idle
  Idle --> Configuring : EvConfig
  Configuring --> Idle : EvConfig
}
state Configuring {
  [*] --> NewValueSelection
  NewValueSelection --> NewValuePreview : EvNewValue
  NewValuePreview --> NewValueSelection : EvNewValueRejected
  NewValuePreview --> NewValueSelection : EvNewValueSaved
  state NewValuePreview {
 State1 -> State2
  }
}
@enduml
```
![](_page_86_Figure_2.jpeg)

*7.4* 长名字 *7* 状态图

#### 也可以使用关键字 state 定义长名字状态。

**7.4** 长名字

```
@startuml
scale 600 width
[*] -> State1
State1 --> State2 : Succeeded
State1 --> [*] : Aborted
State2 --> State3 : Succeeded
State2 --> [*] : Aborted
state State3 {
  state "Accumulate Enough Data\nLong State Name" as long1
  long1 : Just a test
  [*] --> long1
  long1 --> long1 : New Data
  long1 --> ProcessData : Enough Data
}
State3 --> State3 : Failed
State3 --> [*] : Succeeded / Save Result
State3 --> [*] : Aborted
@enduml
```
![](_page_87_Figure_2.jpeg)

*7.5* 并发状态 *7* 状态图

```
用 -- or || 作为分隔符来合成并发状态。
```

```
@startuml
[*] --> Active
state Active {
  [*] -> NumLockOff
  NumLockOff --> NumLockOn : EvNumLockPressed
  NumLockOn --> NumLockOff : EvNumLockPressed
  --
  [*] -> CapsLockOff
  CapsLockOff --> CapsLockOn : EvCapsLockPressed
  CapsLockOn --> CapsLockOff : EvCapsLockPressed
  --
  [*] -> ScrollLockOff
  ScrollLockOff --> ScrollLockOn : EvCapsLockPressed
  ScrollLockOn --> ScrollLockOff : EvCapsLockPressed
}
```
@enduml

![](_page_88_Figure_2.jpeg)

*7.6* 箭头方向 *7* 状态图

使用 -> 定义水平箭头,也可以使用下列格式强制设置箭头方向:

**7.6** 箭头方向

<span id="page-88-0"></span>• -down-> (default arrow)

- -right-> or ->
- -left->
- -up->
- @startuml

[\*] -up-> First

```
First -right-> Second
Second --> Third
Third -left-> Last
```
@enduml

![](_page_88_Figure_12.jpeg)

![](_page_89_Figure_2.jpeg)

*7.7* 注释 *7* 状态图

**7.7** 注释

#### 可以用 note left of, note right of, note top of, note bottom of 关键字来定义注释。 还可以定义多行注释。

<span id="page-89-0"></span>@startuml

[\*] --> Active Active --> Inactive

note left of Active : this is a short\nnote

note right of Inactive A note can also

```
be defined on
  several lines
end note
@enduml
```
![](_page_89_Figure_11.jpeg)

#### <span id="page-90-0"></span>@startuml

[\*] --> NotShooting

可以在合成状态中放置注释。

## state "Not Shooting State" as NotShooting {

state "Idle mode" as Idle state "Configuring mode" as Configuring [\*] --> Idle Idle --> Configuring : EvConfig Configuring --> Idle : EvConfig }

```
note right of NotShooting : This is a note on a composite state
```
@enduml

![](_page_90_Figure_9.jpeg)

*7.8* 更多注释 *7* 状态图

# **7.9** 显示参数 用 skinparam 改变字体和颜色。

<span id="page-90-1"></span>可以在如下场景中使用:

• 在图示的定义中,

- 在引入的文件中,
- 在命令行或者 ANT 任务提供的配置文件中。
- 还可以为状态的构造类型指定特殊的字体和颜色。

@startuml

```
skinparam backgroundColor LightYellow
skinparam state {
  StartColor MediumBlue
  EndColor Red
  BackgroundColor Peru
  BackgroundColor<<Warning>> Olive
  BorderColor Gray
  FontName Impact
```
![](_page_90_Figure_18.jpeg)

[\*] --> NotShooting

```
state "Not Shooting State" as NotShooting {
  state "Idle mode" as Idle <<Warning>>
  state "Configuring mode" as Configuring
  [*] --> Idle
  Idle --> Configuring : EvConfig
  Configuring --> Idle : EvConfig
}
NotShooting --> [*]
@enduml
```
*7.9* 显示参数 *7* 状态图

*8* 对象图

# <span id="page-92-0"></span>使用关键字 object 定义实例。

**8** 对象图

#### <span id="page-92-1"></span>@startuml object firstObject

**8.1** 对象的定义

object "My Second Object" as o2

@enduml

![](_page_92_Picture_5.jpeg)

#### 对象之间的关系用如下符号定义: **Type Symbol Image**

**8.2** 对象之间的关系

```
Extension <|--
```

| Type        | Symbol | Image |
|-------------|--------|-------|
| Extension   | < --   |       |
| Composition | *--    |       |
| Aggregation | o--    |       |

可以用冒号给关系添加标签,标签内容紧跟在冒号之后。 用双引号在关系的两边添加基数。 @startuml object Object01

object Object02

object Object03 object Object04 object Object05 object Object06 object Object07 object Object08 Object01 <|-- Object02

```
Object03 *-- Object04
Object05 o-- "4" Object06
Object07 .. Object08 : some labels
@enduml
```
![](_page_92_Figure_13.jpeg)

# **8.3** 添加属性

<span id="page-92-3"></span>用冒号加属性名的形式声明属性。

user : name = "Dummy"

object user

user : id = 123

@enduml

@startuml

![](_page_93_Picture_5.jpeg)

*8.4* 类图中的通用特性 *8* 对象图

object user { name = "Dummy" id = 123 }

也可以用大括号批量声明属性。

## @enduml

![](_page_93_Picture_9.jpeg)

<span id="page-93-0"></span>• 可见性

**8.4** 类图中的通用特性

- 定义注释
- 使用包
- 美化输出内容
- 

*9* 时序图

#### <span id="page-94-0"></span>非常欢迎您参与这个新特性的讨论。您的反馈、创意和建议可以帮助我们找寻适合的解决方案。

**9** 时序图

**9.1** 声明参与者

#### <span id="page-94-1"></span>通过 @ 标注, 和 is 动词定义状态.

@startuml robust "Web 浏览器" as WB

使用 concise or robust 关键字声明参与者, 选择哪个取决于所需的显示样式。

concise "Web 用户" as WU

这只是个提案,主题和内容可能改变.

@0 WU is 空闲

@100 WU is 等待中 WB is 处理中 @300

WB is 空闲

@enduml

WB is 等待中

| Web 浏览器  |     |
|----------|-----|
| 等待中      |     |
| 处理中      |     |
| 空闲       |     |
|          |     |
| Web 用户   |     |
|          |     |
| 空闲 × 等待中 |     |
|          |     |
| 100<br>œ | 300 |

# **9.2** 增加消息 使用下述的语法增加对消息的描述。

<span id="page-94-2"></span>@startuml

```
robust "Web 浏览器" as WB
concise "Web 用户" as WU
@0
WU is 空闲
WB is 空闲
@100
WU -> WB : URL
WU is 等待中
WB is 处理中
@300
WB is 等待中
@enduml
```
![](_page_95_Figure_2.jpeg)

*9.3* 相对时间 *9* 时序图

## <span id="page-95-0"></span>@startuml

It is possible to use relative time with @.

**9.3** 相对时间

```
robust "DNS Resolver" as DNS
robust "Web Browser" as WB
concise "Web User" as WU
@0
WU is Idle
WB is Idle
DNS is Idle
@+100
WU -> WB : URL
WU is Waiting
WB is Processing
@+200
WB is Waiting
WB -> DNS@+50 : Resolve URL
@+100
DNS is Processing
@+300
DNS is Idle
@enduml
```
#### <span id="page-96-0"></span>@startuml robust "Web Browser" as WB

concise "Web User" as WU

Rather than declare the diagram in chronological order, you can define it by participant.

*9.4 Participant oriented 9* 时序图

![](_page_96_Figure_4.jpeg)

#### You can also set a specific scale.

**9.5 Setting scale**

<span id="page-96-1"></span>@startuml concise "Web User" as WU

```
scale 100 as 50 pixels
@WU
```
0 is Waiting +500 is ok @enduml

|   | Web User |     |         |     |     |     |
|---|----------|-----|---------|-----|-----|-----|
|   |          |     | Waiting |     | ok  |     |
|   |          |     |         |     |     |     |
| 0 | 100      | 200 | 300     | 400 | 500 | 600 |

# **9.6 Initial state**

You can also define an inital state. @startuml

```
robust "Web Browser" as WB
concise "Web User" as WU
```

```
WB is Initializing
WU is Absent
```
+100 is Waiting

```
@WU
0 is Waiting
+500 is ok
@enduml
```
![](_page_97_Figure_2.jpeg)

*9.7 Intricated state 9* 时序图

## A signal could be in some undefined state.

<span id="page-97-0"></span>@startuml

**9.7 Intricated state**

robust "Signal1" as S1

```
robust "Signal2" as S2
S1 has 0,1,2,hello
S2 has 0,1,2
@0
S1 is 0
S2 is 0
@100
S1 is {0,1} #SlateGrey
S2 is {0,1}
@200
S1 is 1
S2 is 0
@300
S1 is hello
S2 is {0,2}
@enduml
```
![](_page_97_Figure_6.jpeg)

<span id="page-98-0"></span>

It is also possible to hide some state.

```
@0
WU is {-}
@100
WU is A1
@200
WU is {-}
@300
WU is {hidden}
@400
WU is A3
@500
WU is {-}
@enduml
```
![](_page_98_Figure_4.jpeg)

*9.8 Hidden state 9* 时序图

#### It is possible to display time constraints on the diagrams.

**9.9 Adding constraint**

<span id="page-98-1"></span>@startuml robust "Web Browser" as WB

```
concise "Web User" as WU
WB is Initializing
WU is Absent
@WB
0 is idle
+200 is Processing
+100 is Waiting
WB@0 <-> @50 : {50 ms lag}
@WU
0 is Waiting
+500 is ok
@200 <-> @+150 : {150 ms}
@enduml
```
![](_page_98_Figure_8.jpeg)

![](_page_99_Figure_2.jpeg)

*9.10 Adding texts 9* 时序图

#### <span id="page-99-0"></span>You can optionally add a title, a header, a footer, a legend and a caption: @startuml

**9.10 Adding texts**

Title this is my title header: some header

```
footer: some footer
legend
Some legend
end legend
caption some caption
robust "Web Browser" as WB
concise "Web User" as WU
@0
WU is Idle
WB is Idle
@100
WU is Waiting
WB is Processing
@300
WB is Waiting
@enduml
```
*10 GANTT DIAGRAM*

### <span id="page-100-0"></span>You are very welcome to create a new discussion on this future syntax. Your feedbacks, ideas and suggestions help

us to find the right solution.

**10 Gantt Diagram**

The Gantt is described in *natural* language, using very simple sentences (subject-verb-complement).

This is only a proposal and subject to change.

**10.1 Declaring tasks**

#### <span id="page-100-1"></span>@startgantt

[Prototype design] lasts 15 days [Test prototype] lasts 10 days

Tasks defined using square bracket. Their durations are defined using the last verb:

```
@endgantt
10.2 Adding constraints
```
## It is possible to add constraints between task.

<span id="page-100-2"></span>@startgantt

[Prototype design] lasts 15 days

```
[Test prototype] lasts 10 days
[Test prototype] starts at [Prototype design]'s end
@endgantt
@startgantt
[Prototype design] lasts 10 days
[Code prototype] lasts 10 days
[Write tests] lasts 5 days
[Code prototype] starts at [Prototype design]'s end
[Write tests] starts at [Code prototype]'s start
@endgantt
```

| 1   2   3   4   5   6   7   8   9   10   11   12   13   14   15   16   17   8   9   20 |  |  |  |  |  |                |  |  |  |
|----------------------------------------------------------------------------------------|--|--|--|--|--|----------------|--|--|--|
| Prototype design                                                                       |  |  |  |  |  |                |  |  |  |
|                                                                                        |  |  |  |  |  | Code prototype |  |  |  |
|                                                                                        |  |  |  |  |  | Write tests    |  |  |  |

# **10.3 Short names**

<span id="page-100-3"></span>It is possible to define short name for tasks with the as keyword. @startgantt

```
[Prototype design] as [D] lasts 15 days
[Test prototype] as [T] lasts 10 days
[T] starts at [D]'s end
@endgantt
```
![](_page_100_Figure_15.jpeg)

#### <span id="page-101-0"></span>@startgantt [Prototype design] lasts 13 days

[Test prototype] lasts 4 days

It also possible to customize colors.

```
[Test prototype] starts at [Prototype design]'s end
[Prototype design] is colored in Fuchsia/FireBrick
[Test prototype] is colored in GreenYellow/Green
@endgantt
```

|  | 1 2 3 4 5 6 7 8 8 10 11 12 13 14 15 16 17 |  |  |  |  |  |  |                |
|--|-------------------------------------------|--|--|--|--|--|--|----------------|
|  | Prototype design                          |  |  |  |  |  |  |                |
|  |                                           |  |  |  |  |  |  | Test prototype |

*10.4 Customize colors 10 GANTT DIAGRAM*

#### <span id="page-101-1"></span>You can define Milestones using the happens verb. @startgantt

**10.5 Milestone**

[Test prototype] lasts 10 days [Prototype completed] happens at [Test prototype]'s end

```
[Setup assembly line] lasts 12 days
[Setup assembly line] starts at [Test prototype]'s end
@endgantt
```

| 1   2   3   4   2   6   3   8   0   11   12   3   4   2   6   7   8   9   22   22 |  |  |  |                     |                     |  |  |  |  |  |  |
|-----------------------------------------------------------------------------------|--|--|--|---------------------|---------------------|--|--|--|--|--|--|
| Test prototype                                                                    |  |  |  |                     |                     |  |  |  |  |  |  |
|                                                                                   |  |  |  | Prototype completed |                     |  |  |  |  |  |  |
|                                                                                   |  |  |  |                     | Setup assembly line |  |  |  |  |  |  |

#### You can specify a starting date for the whole project. By default, the first task starts at this date.

**10.6 Calendar**

<span id="page-101-2"></span>@startgantt Project starts the 20th of september 2017

```
[Prototype design] as [TASK1] lasts 13 days
[TASK1] is colored in Lavender/LightBlue
@endgantt
```

|                                        | SEPTEMBER |  |                  |  |  | SEPTEMBER OCTOBER |  |  |  |  |
|----------------------------------------|-----------|--|------------------|--|--|-------------------|--|--|--|--|
| We Th Fr Sa Su Mo Tu We Th Fr Sa Su Mo |           |  |                  |  |  |                   |  |  |  |  |
| 20 21 22 23 24 25 26 27 28 29 30 1 1 2 |           |  |                  |  |  |                   |  |  |  |  |
|                                        |           |  | Prototype design |  |  |                   |  |  |  |  |

# **10.7 Close day**

<span id="page-101-3"></span>It is possible to close some day. @startgantt

```
project starts the 2018/04/09
saturday are closed
sunday are closed
2018/05/01 is closed
2018/04/17 to 2018/04/19 is closed
[Prototype design] lasts 14 days
[Test prototype] lasts 4 days
[Test prototype] starts at [Prototype design]'s end
[Prototype design] is colored in Fuchsia/FireBrick
[Test prototype] is colored in GreenYellow/Green
```
![](_page_101_Picture_17.jpeg)

| APRIL |                  |  |    |  |    |  |  |  |                | APRIL   MAY |    |       |  |                |       |  |
|-------|------------------|--|----|--|----|--|--|--|----------------|-------------|----|-------|--|----------------|-------|--|
|       | Mo Tu We Th Fr   |  | Mo |  | Fr |  |  |  | Mo Tu We Th Fr | Mo We Th Fr |    |       |  |                | Mo Tu |  |
|       | 9 10 11 12 13    |  | 16 |  | 20 |  |  |  | 23 24 25 26 27 |             | 30 | 2 3 4 |  |                | 7 8   |  |
|       | Prototype design |  |    |  |    |  |  |  |                |             |    |       |  |                |       |  |
|       |                  |  |    |  |    |  |  |  |                |             |    |       |  | Test prototype |       |  |

*10.8 Simplified task succession 10 GANTT DIAGRAM*

#### <span id="page-102-0"></span>@startgantt

[Prototype design] lasts 14 days then [Test prototype] lasts 4 days

It's possible to use the then keyword to denote consecutive tasks.

```
then [Deploy prototype] lasts 6 days
@endgantt
You can also use arrow ->
@startgantt
[Prototype design] lasts 14 days
[Build prototype] lasts 4 days
[Prepare test] lasts 6 days
[Prototype design] -> [Build prototype]
[Prototype design] -> [Prepare test]
@endgantt
```

|                  | 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 |  |  |  |  |  |                                 |  |  |
|------------------|----------------------------------------------------|--|--|--|--|--|---------------------------------|--|--|
| Prototype design |                                                    |  |  |  |  |  |                                 |  |  |
|                  |                                                    |  |  |  |  |  | Build prototype<br>Prepare test |  |  |

#### You can use -- to separate sets of tasks.

**10.9 Separator**

<span id="page-102-1"></span>@startgantt

```
[Task1] lasts 10 days
then [Task2] lasts 4 days
-- Phase Two --
then [Task3] lasts 5 days
then [Task4] lasts 6 days
@endgantt
```
# **10.10 Working with resources**

You can affect tasks on resources using the on keyword and brackets for resource name.

```
@startgantt
[Task1] on {Alice} lasts 10 days
[Task2] on {Bob:50%} lasts 2 days
```
![](_page_103_Picture_3.jpeg)

*10.11 Complex example 10 GANTT DIAGRAM*

### <span id="page-103-0"></span>You can also add delays in constraints.

**10.11 Complex example**

@startgantt

It also possible to use the and conjunction.

[Prototype design] lasts 13 days and is colored in Lavender/LightBlue [Test prototype] lasts 9 days and is colored in Coral/Green and starts 3 days after [Prototype design]'s end

[Write tests] lasts 5 days and ends at [Prototype design]'s end

[Hire tests writers] lasts 6 days and ends at [Write tests]'s start

[Init and write tests report] is colored in Coral/Green [Init and write tests report] starts 1 day before [Test prototype]'s start and ends at [Test prototype]'s end

@endgantt

| Prototype design     |                             |
|----------------------|-----------------------------|
|                      | Test prototype              |
| Write tests          |                             |
| Hire tests writers + |                             |
|                      | Init and write tests report |

*11 MINDMAP*

\* Debian

**11 MindMap**

<span id="page-104-0"></span>**11.1 OrgMode syntax**

MindMap diagram are still in beta: the syntax may change without notice.

#### <span id="page-104-1"></span>@startmindmap

\*\* Ubuntu

This syntax is compatible with OrgMode

```
*** Linux Mint
*** Kubuntu
*** Lubuntu
*** KDE Neon
** LMDE
** SolydXK
** SteamOS
** Raspbian with a very long name
*** <s>Raspmbc</s> => OSMC
*** <s>Raspyfi</s> => Volumio
@endmindmap
```
![](_page_104_Figure_6.jpeg)

# **11.2 Removing box**

You can remove the box drawing using an underscore. @startmindmap

```
* root node
** some first level node
***_ second level node
***_ another second level node
***_ foo
***_ bar
***_ foobar
** another first level node
@endmindmap
```
![](_page_104_Figure_10.jpeg)

![](_page_105_Figure_2.jpeg)

*11.3 Arithmetic notation 11 MINDMAP*

#### <span id="page-105-0"></span>@startmindmap

+ OS ++ Ubuntu

You can use the following notation to choose diagram side.

```
+++ Linux Mint
+++ Kubuntu
+++ Lubuntu
+++ KDE Neon
++ LMDE
++ SolydXK
++ SteamOS
++ Raspbian
-- Windows 95
-- Windows 98
-- Windows NT
--- Windows 8
--- Windows 10
@endmindmap
```
![](_page_105_Figure_6.jpeg)

# **11.4 Markdown syntax**

This syntax is compatible with Markdown

- <span id="page-105-1"></span>@startmindmap \* root node
- 
- \* some first level node
- \* second level node
- \* another second level node

![](_page_106_Figure_2.jpeg)

*11.5 Changing diagram direction 11 MINDMAP*

#### <span id="page-106-0"></span>It is possible to use both sides of the diagram. @startmindmap

\* count \*\* 100

```
*** 101
*** 102
** 200
left side
** A
*** AA
*** AB
** B
@endmindmap
```
![](_page_106_Figure_8.jpeg)

# **11.6 Complete example** @startmindmap

```
caption figure 1
title My super title
* <&flag>Debian
** <&globe>Ubuntu
*** Linux Mint
*** Kubuntu
*** Lubuntu
*** KDE Neon
** <&graph>LMDE
** <&pulse>SolydXK
** <&people>SteamOS
** <&star>Raspbian with a very long name
*** <s>Raspmbc</s> => OSMC
*** <s>Raspyfi</s> => Volumio
```

$$\boxed{\begin{array}{c} \text{PlantUML } \ddot{\text{J}} \stackrel{\rightarrow}{\equiv} \\$ \stackrel{\leftarrow}{\not\sim} \\$ \stackrel{\leftarrow}{\not\sim} \\$ \| \; \ddot{\text{J}} \end{array}} (1.2019.6) \tag{106}$$

endheader

center footer My super footer legend right Short legend endlegend @endmindmap

*11.6 Complete example 11 MINDMAP*

*12 WORK BREAKDOWN STRUCTURE*

**12 Work Breakdown Structure**

<span id="page-108-0"></span>**12.1 OrgMode syntax**

WBS diagram are still in beta: the syntax may change without notice.

#### <span id="page-108-1"></span>@startwbs

```
* Business Process Modelling WBS
** Launch the project
```
This syntax is compatible with OrgMode

```
*** Complete Stakeholder Research
*** Initial Implementation Plan
** Design phase
*** Model of AsIs Processes Completed
**** Model of AsIs Processes Completed1
**** Model of AsIs Processes Completed2
*** Measure AsIs performance metrics
*** Identify Quick Wins
** Complete innovate phase
@endwbs
```
![](_page_108_Figure_6.jpeg)

# **12.2 Change direction**

You can change direction using < and > @startwbs

```
* Business Process Modelling WBS
** Launch the project
*** Complete Stakeholder Research
*** Initial Implementation Plan
** Design phase
*** Model of AsIs Processes Completed
****< Model of AsIs Processes Completed1
****> Model of AsIs Processes Completed2
***< Measure AsIs performance metrics
***< Identify Quick Wins
```
![](_page_108_Figure_10.jpeg)

![](_page_109_Figure_3.jpeg)

*12.3 Arithmetic notation 12 WORK BREAKDOWN STRUCTURE*

## <span id="page-109-0"></span>@startwbs

+ New Job ++ Decide on Job Requirements

You can use the following notation to choose diagram side.

```
+++ Identity gaps
+++ Review JDs
++++ Sign-Up for courses
++++ Volunteer
++++ Reading
++- Checklist
+++- Responsibilities
+++- Location
++ CV Upload Done
+++ CV Updated
++++ Spelling & Grammar
++++ Check dates
---- Skills
+++ Recruitment sites chosen
@endwbs
```
![](_page_109_Figure_7.jpeg)

You can use underscore \_ to remove box drawing.

### @startwbs

```
+ Project
```
+ Task 1.3

```
+ Part Two
   + Task 2.1
   + Task 2.2
   -_ Task 2.2.1 To the left boxless
   -_ Task 2.2.2 To the Left boxless
   +_ Task 2.2.3 To the right boxless
@endwbs
```
![](_page_110_Figure_4.jpeg)

*12.3 Arithmetic notation 12 WORK BREAKDOWN STRUCTURE*

*13 =* 简介 *=*

#### @startuml

:<math>int\_0^1f(x)dx</math>;

**13 =** 简介 **=**

:<math>x^2+y\_1+z\_12^34</math>;

您可以在 PlantUML 中用 AsciiMath 或 JLaTeXMath 符号:

```
note right
Try also
<math>d/dxf(x)=lim_(h->0)(f(x+h)-f(x))/h</math>
<latex>P(y|\mathbf{x}) \mbox{ or } f(\mathbf{x})+\epsilon</latex>
end note
@enduml
```

$$\begin{aligned} & \underbrace{\left\{ \begin{array}{l} \int\_{0}^{1} f(x) \, dx \\ \hline \\ \downarrow \\ \underbrace{x^{2} + y\_{1} + z\_{12}^{34}}\_{h} \end{array} \right\}}\_{\begin{cases} \begin{array}{l} \text{Taylor} \\ \hline dx \\ \hline dx \end{array} f(x) = \lim\_{h \to 0} \frac{f(x+h) - f(x)}{h} \\ P(y|\mathbf{x}) \text{ or } f(\mathbf{x}) + \epsilon \end{cases} \end{aligned}}$$

Bob -> Alice : Can you solve: <math>ax^2+bx+c=0</math>

@startuml

或:

```
Alice --> Bob: <math>x = (-b+-sqrt(b^2-4ac))/(2a)</math>
@enduml
```
![](_page_111_Figure_7.jpeg)

# **13.1** 独立图 您也可以用 @startmath/@endmath 来创建独立的 AsciiMath 公式。

@startmath

f(t)=(a\_0)/2 + sum\_(n=1)^ooa\_ncos((npit)/L)+sum\_(n=1)^oo b\_n\ sin((npit)/L)

@endmath

$$f(t) = \frac{a\_0}{2} + \sum\_{n=1}^{\infty} a\_n \cos\left(\frac{n\pi t}{L}\right) + \sum\_{n=1}^{\infty} b\_n \sin\left(\frac{n\pi t}{L}\right)$$

或用 @startlatex/@endlatex 来创建独立的 JLaTeXMath 公式。

@startlatex \sum\_{i=0}^{n-1} (a\_i + b\_i^2) @endlatex

$$\sum\_{i=0}^{n-1} (a\_i + b\_i^2)$$

*13.2* 这是如何工作的*? 13 =* 简介 *=*

#### <span id="page-112-0"></span>• AsciiMath 转换 AsciiMath 符号为 LaTeX 表达式。

**13.2** 这是如何工作的**?**

• JLatexMath 来显示 LaTex 数学公式。JLaTeXMath 是最好的显示 LaTeX 代码的 Java 类库。

要绘制这此公式, PlantUML 使用了两个开源项目:

- ASCIIMathTeXImg.js 是一个小到足以集成到 PlantUML 标准发版的。
- 由于 JLatexMath 太大, 您要单独到下载它, 然后解压 4 jar 文件 (*batik-all-1.7.jar*, *jlatexmath-minimal-1.0.3.jar*,

*jlm\_cyrillic.jar* 和 *jlm\_greek.jar*) 到 PlantUML.jar 同一目录下。

*14* 通用命令

# <span id="page-113-0"></span>所有以 单引号' 开头的语句,被认为是一个注释.

**14** 通用命令

#### <span id="page-113-1"></span>多行注释,以 /' 和 '/ 作为起始

**14.1** 注释

**14.2 Footer and header**

#### <span id="page-113-2"></span>You can optionally specify if you want a center, left or right footer/header, by adding a keyword.

As for title, it is possible to define a header or a footer on several lines. It is also possible to put some HTML into the header or footer. @startuml Alice -> Bob: Authentication Request

You can use the commands header or footer to add a footer or a header on any generated diagram.

header <font color=red>Warning:</font>

```
Do not use in production.
endheader
center footer Generated for demonstration
```
@enduml

![](_page_113_Figure_11.jpeg)

# **14.3** 缩放 You can use the scale command to zoom the generated image.

<span id="page-113-3"></span>You can use either a number or a fraction to define the scale factor. You can also specify either width or height (in

pixel). And you can also give both width and height : the image is scaled to fit inside the specified dimension. • scale 1.5

- scale 2/3
- scale 200 width
- scale 200 height
- scale 200\*100
- scale max 300\*200
- scale max 1024 width
- 
- scale max 800 height

@enduml

Bob->Alice : hello

![](_page_114_Figure_3.jpeg)

*14.4* 标题 *14* 通用命令

## <span id="page-114-0"></span>Some skinparam settings are available to put borders on the title.

**14.4** 标题

@startuml

使用 title 关键字添加标题。你可以在标题描述中使用 \n 添加新行。

skinparam titleBorderRoundCorner 15 skinparam titleBorderThickness 2

skinparam titleBorderColor red

```
skinparam titleBackgroundColor Aqua-CadetBlue
title Simple communication\nexample
```

```
Alice -> Bob: Authentication Request
Bob --> Alice: Authentication Response
```

```
@enduml
```

| Simple communication<br>example                   |     |
|---------------------------------------------------|-----|
| Alice                                             | Bob |
| Authentication Request<br>Authentication Response |     |
| Alice                                             | Bob |

You can use creole formatting in the title. You can also define title on several lines using title and end title keywords.

@startuml

title

<u>Simple</u> communication example

```
on <i>several</i> lines and using <back:cadetblue>creole tags</back>
end title
Alice -> Bob: Authentication Request
Bob -> Alice: Authentication Response
```
@enduml

![](_page_114_Figure_19.jpeg)

![](_page_115_Picture_2.jpeg)

*14.5* 图片标题 *14* 通用命令

## <span id="page-115-0"></span>@startuml

**14.5** 图片标题

caption figure 1

使用 caption 关键字在图像下放置一个标题.

Alice -> Bob: Hello

@enduml

![](_page_115_Figure_8.jpeg)

#### legend 和 end legend 作为关键词,用于配置一个图例 (legend). 支持可选地使用 left,right,center 为

**14.6** 图例说明

<span id="page-115-1"></span>这个图例指定对齐方式. @startuml

Alice -> Bob : Hello

```
legend right
  Short
  legend
endlegend
```
@enduml

![](_page_115_Figure_14.jpeg)

@startuml

Alice -> Bob : Hello

![](_page_115_Picture_17.jpeg)

*PlantUML* 语言参考指引 *(1.2019.6)* 115 / 173

endlegend @enduml

legend

![](_page_116_Figure_3.jpeg)

*14.6* 图例说明 *14* 通用命令

*15 SALT*

#### <span id="page-117-0"></span>可以用 @startsalt 关键字,或者使用 @startuml 紧接着下一行使用 salt 关键字.

**15 Salt**

**15.1** 基本部件

#### <span id="page-117-1"></span>• 按钮用 [ 和 ]。

• 单选按钮用 ( 和 )。

一个窗口必须以中括号开头和结尾。接着可以这样定义:

**Salt** 是 PlantUML 下面的子项目用来帮助用户来设计图形接口.

- 复选框用 [ 和 ]。
- 用户文字域用 "。
- @startuml
- salt

```
{
  Just plain text
  [This is my button]
  () Unchecked radio
  (X) Checked radio
  [] Unchecked box
  [X] Checked box
  "Enter text here "
  ^This is a droplist^
}
@enduml
```
这个工具是用来讨论简单的示例窗口。

# **15.2** 使用表格 当在输入关键词 {后,会自动建立一个表格

```
当输入 | 说明一个单元格
例子如下
@startsalt
{
 Login | "MyName "
 Password | "**** "
 [Cancel] | [ OK ]
}
@endsalt
```
![](_page_117_Picture_14.jpeg)

! 显示所有垂直线

| Symbol | Result    |
|--------|-----------|
| #      | 显示所有垂直水平线 |
| !      | 显示所有垂直线   |
| -      | 显示所有水平线   |
| +      | 显示外框线     |

# 显示所有垂直水平线

#### [Cancel] | [ OK ]

| Login            |  | "MyName |   | " |
|------------------|--|---------|---|---|
| Password   "**** |  |         |   | " |
| [Cancel]   [     |  | OK      | ] |   |
| }                |  |         |   |   |
|                  |  |         |   |   |

| Login    | MyName |
|----------|--------|
| Password | אראראי |
| Cancel   | OK     |

*15.3 Group box 15 SALT*

#### <span id="page-118-0"></span>more info @startsalt

**15.3 Group box**

```
{^"My group box"
```

```
Login | "MyName "
 Password | "**** "
 [Cancel] | [ OK ]
}
@endsalt
```

| -My group box |         |
|---------------|---------|
| Login         | MyName  |
| Password      | אראראיא |
| Cancel        | OK      |

# **15.4** 使用分隔符 你可以使用几条横线表示分隔符

```
@startsalt
```

```
{
  Text1
  ..
  "Some field"
  ==
  Note on usage
  ~~
  Another text
  --
  [Ok]
}
@endsalt
```
![](_page_119_Figure_2.jpeg)

*15.5* 树形外挂 *15 SALT*

#### <span id="page-119-0"></span>@startsalt

**15.5** 树形外挂

{ {T

使用树结构,你必须要以 {T 进行起始,然后使用 + 定义层次。

```
+ World
 ++ America
 +++ Canada
 +++ USA
 ++++ New York
 ++++ Boston
 +++ Mexico
 ++ Europe
 +++ Italy
 +++ Germany
 ++++ Berlin
 ++ Africa
}
}
@endsalt
```
![](_page_119_Figure_6.jpeg)

# **15.6 Enclosing brackets** You can define subelements by opening a new opening bracket.

<span id="page-119-1"></span>@startsalt

```
{
Name | " "
Modifiers: | { (X) public | () default | () private | () protected
          [] abstract | [] final | [] static }
Superclass: | { "java.lang.Object " | [Browse...] }
}
@endsalt
```
#### <span id="page-120-0"></span>@startsalt {+

{/ <b>General | Fullscreen | Behavior | Saving }

你可以通过 {/ 标记增加对应的选项卡。注意:可以使用 HTML 代码来增加粗体效果。

*15.7* 添加选项卡 *15 SALT*

```
{
{ Open image in: | ^Smart Mode^ }
[X] Smooth images when zoomed
[X] Confirm image deletion
[ ] Show hidden images
}
[Close]
}
@endsalt
可以定义垂直选项卡,如下:
@startsalt
{+
{/ <b>General
Fullscreen
Behavior
Saving } |
{
{ Open image in: | ^Smart Mode^ }
[X] Smooth images when zoomed
[X] Confirm image deletion
[ ] Show hidden images
[Close]
}
}
@endsalt
```
# **15.8** 使用菜单

```
你可以使用记号 {* 来添加菜单。
@startsalt
{+
{* File | Edit | Source | Refactor }
{/ General | Fullscreen | Behavior | Saving }
{
{ Open image in: | ^Smart Mode^ }
[X] Smooth images when zoomed
```
}

```
[Close]
}
@endsalt
你也可以打开一个菜单:
@startsalt
{+
{* File | Edit | Source | Refactor
 Refactor | New | Open File | - | Close | Close All }
{/ General | Fullscreen | Behavior | Saving }
{
{ Open image in: | ^Smart Mode^ }
[X] Smooth images when zoomed
[X] Confirm image deletion
[ ] Show hidden images
}
[Close]
}
@endsalt
```
*15.9* 高级表格 *15 SALT*

**15.9** 高级表格 对于表格有两种特殊的标记:

<span id="page-121-0"></span>• \* 单元格同时具备 span 和 left 两个属性

- . 是空白单元格
- @startsalt

```
{#
. | Column 2 | Column 3
Row header 1 | value 1 | value 2
Row header 2 | A long cell | *
}
@endsalt
```

|                         | Column 2 Column 3 |
|-------------------------|-------------------|
| Row header 1 value 1    | value 2           |
| Row header 2A long cell |                   |

#### <span id="page-122-0"></span>can use them out-of-the-box. You can use the following syntax: <&ICON\_NAME>.

@startsalt {

*15.10 OpenIconic 15 SALT*

OpenIconic is an very nice open source icon set. Those icons have been integrated into the creole parser, so you

Login<&person> | "MyName "

```
Password<&key> | "**** "
 [Cancel <&circle-x>] | [OK <&account-login>]
}
@endsalt
```

| Login &       | MyName |
|---------------|--------|
| Password ***  |        |
| Cancel 0 OK = |        |

listopeniconic

@enduml

@startuml

| List Open Iconic           | A bell           | a cloud                     | = excerpt          | ≡ justify-right        | musical-note      | * star                  |
|----------------------------|------------------|-----------------------------|--------------------|------------------------|-------------------|-------------------------|
| Credit to                  | * bluetooth      | Coudy                       | E expand-down      | ê key                  | @ paperclip       | sun                     |
| https://useiconic.com/open | B bold           | «» code                     | l+1 expand-left    | a laptop               | ¿ pencil          | a tablet                |
|                            | + bolt           | & coa                       | I+ expand-right    | a layers               | si people         | & taq                   |
| account-login              | book             | = collapse-down             | Z expand-up        | \$ lightbulb           | e person          | ss tags                 |
| = account-logout           | bookmark         | 14 collapse-left            | & external-link    | 2? link-broken         | a phone           | @ target                |
| > action-redo              | DOX              | I·I collapse-right          | @ eye              | @ link-intact          | >> pie-chart      | E task                  |
| c action-undo              | e briefcase      | = collapse-up               | & eyedropper       | == list-rich           | 平 pin             | terminal                |
| = align-center             | £ british-pound  | # command                   | file               | 를 list                 | o play-circle     | T text                  |
| = align-left               | a browser        | comment-square              | * fire             | 4 ocation              | + plus            | thumb-down              |
| ≡ align-right              | r brush          | @ compass                   | l « flag           | a lock-locked          | e power-standby   | & thumb-up              |
| a aperture                 | * bug            | O contrast                  | ؛ flash            | 2 lock-unlocked        | = print           | 6 timer                 |
| + arrow-bottom             | e bullhorn       | = copywriting               | folder             | <> loop-circular       | Isl project       | = transfer              |
| O arrow-circle-bottom      | ca culator       | credit-card                 | r fork             | G loop-square          | * pulse           | i trash                 |
| C arrow-circle-left        | calendar         | a crop                      | * fullscreen-enter | = 00p                  | A puzzle-piece    | u underline             |
| C arrow-circle-right       | camera-sir       | @ dashboard                 | * fullscreen-exit  | Q magnifying-glass     | ? question-mark   | 1 vertical-align-bottom |
| O arrow-circle-top         | - caret-bottom   | & data-transfer-download    | @ globe            | o map-marker           | A rain            | M vertical-align-center |
| ← arrow-left               | Caret-left       | 7 data-transfer-upload      | < graph            | e map                  | × random          | m vertical-align-top    |
| → arrow-right              | > caret-right    | s de lete                   | !!! grid-four-up   | ။ media-pause          | C reload          | video                   |
| 4 arrow-thick-bottom       | - caret-top      | a dial                      | !!! grid-three-up  | > media-play           | 2 resize-both     | 1 volume-high           |
| + arrow-thick-left         | cart             | & document                  | grid-two-up        | · media-record         | # resize-height   | volume-low              |
| -> arrow-thick-right       | chat             | s dollar                    | = hard-drive       | ** media-skip-backward | * resize-width    | < volume-off            |
| ↑ arrow-thick-top          | v check          | " double-quote-sans-left    | H header           | * media-skip-forward   | a rss-alt         | A warning               |
| ↑ arrow-top                | * chevron-bottom | ** double-quote-sans-right  | n headphones       | 14 media-step-backward | SSI W             | - wifi                  |
| ·Il audio-spectrum         | < chevron-left   | َ < double-quote-serif-left | ♥ heart            | H media-step-forward   | script            | & wrench                |
| olphic "o                  | > chevron-right  | 99 double-quote-serif-right | a home             | media-stop             | & share-boxed     | × ×                     |
| : badge                    | ^ chevron-top    | · droplet                   | a image            | * medical-cross        | * share           | � yen                   |
| Ø ban                      | C circle-check   | ے eject                     | inbox              | = menu                 | o shield          | 2 zoom-in               |
| الا bar-chart              | Circle-x         | * elevator                  | ∞ infinity         | & microphone           | all signal        | @ zoom-out              |
| & basket                   | clipboard        | ** ellipses                 | z info             | — minus                | + signpost        |                         |
| o battery-empty            | Oclock           | envelope-closed             | I italic           | monitor                | F sort-ascending  |                         |
| = battery-full             | 4 cloud-download | envelope-open               | = justify-center   | C moon                 | F sort-descending |                         |
| A beaker                   | 4 cloud-upload   | € euro                      | = justify-left     | + move                 | ■ spreadsheet     |                         |

# **15.11 Include Salt**

see: http://forum.plantuml.net/2427/salt-with-minimum-flowchat-capabilities?show=2427#q2427 @startuml

```
(*) --> "
{{
salt
{+
<b>an example
choose one option
```
choose -right-> "

<b>please wait

<&clock> [cancel]

" as wait wait -right-> "

[ok] } }}

{{ salt {+

} }}

{{

" as choose

```
operation in progress
```
*15.11 Include Salt 15 SALT*

salt {+ <b>success congratulations! [ok] } }} " as success wait -down-> " {{ salt {+ <b>error failed, sorry [ok] } }} " @enduml

![](_page_123_Figure_4.jpeg)

It can also be combined with define macro.

"{{ salt

*15.11 Include Salt 15 SALT*

```
%invoke_void_func("_"+$x)
}}" as $x
!endfunction
!function _choose()
{+
<b>an example
choose one option
()one
()two
[ok] }
!endfunction
!function _wait()
{+
<b>please wait
operation in progress
<&clock>
[cancel] }
!endfunction
!function _success()
{+
<b>success
congratulations!
[ok] }
!endfunction
!function _error()
{+
<b>error
failed, sorry
[ok] }
!endfunction
(*) --> SALT(choose)
-right-> SALT(wait)
wait -right-> SALT(success)
wait -down-> SALT(error)
@enduml
```
![](_page_125_Figure_2.jpeg)

*15.12 Scroll Bars 15 SALT*

#### <span id="page-125-0"></span>You can use "S" as scroll bar like in following examples: @startsalt

{S

![](_page_125_Figure_5.jpeg)

@endsalt

![](_page_126_Picture_2.jpeg)

*15.12 Scroll Bars 15 SALT*

![](_page_126_Figure_4.jpeg)

*16 CREOLE*

#### <span id="page-127-0"></span>All diagrams are now supporting this syntax.

@startuml

**16 Creole**

Note that ascending compatibility with HTML syntax is preserved.

A light Creole engine has been integrated into PlantUML to have a standardized way of defining text style.

**16.1 Emphasized text**

#### <span id="page-127-1"></span>Alice -> Bob : hello --there-- ... Some ~~long delay~~ ...

```
Bob -> Alice : ok
note left
  This is **bold**
  This is //italics//
  This is ""monospaced""
  This is --stroked--
  This is __underlined__
  This is ~~waved~~
end note
@enduml
```
![](_page_127_Figure_7.jpeg)

# **16.2 List** @startuml

```
object demo {
  * Bullet list
  * Second item
}
note left
  * Bullet list
  * Second item
  ** Sub item
end note
legend
  # Numbered list
  # Second item
  ## Sub item
  ## Another sub item
```
@enduml

![](_page_128_Figure_3.jpeg)

*16.3 Escape character 16 CREOLE*

#### You can use the tilde ~ to escape special creole characters. @startuml

**16.3 Escape character**

<span id="page-128-0"></span>object demo { This is not ~\_\_\_underscored\_\_.

```
This is not ~""monospaced"".
}
@enduml
```

| demo                                                      |  |
|-----------------------------------------------------------|--|
| This is not<br>underscored<br>This is not ""monospaced"". |  |

#### @startuml

**16.4 Horizontal lines**

```
database DB1 as "
You can have horizontal line
----
Or double line
====
Or strong line
____
Or dotted line
..My title..
Enjoy!
"
note right
  This is working also in notes
  You can also add title in all these lines
  ==Title==
  --Another title--
end note
@enduml
```
![](_page_128_Picture_11.jpeg)

![](_page_129_Figure_2.jpeg)

*16.5 Headings 16 CREOLE*

#### <span id="page-129-0"></span>usecase UC1 as "

= Extra-large heading

**16.5 Headings**

@startuml

```
Some text
== Large heading
Other text
=== Medium heading
Information
....
==== Small heading"
@enduml
```
![](_page_129_Picture_5.jpeg)

# **16.6 Legacy HTML** Some HTML tags are also working:

<span id="page-129-1"></span>• <b> for bold text

- <u> or <u:#AAAAAA> or <u:colorName> for underline
- <i> for italic
- <s> or <s:#AAAAAA> or <s:colorName> for strike text
- <w> or <w:#AAAAAA> or <w:colorName> for wave underline text
- <color:#AAAAAA> or <color:colorName>
- <back:#AAAAAA> or <back:colorName> for background color
- <size:nn> to change font size
- 
- <img:file> : the file must be accessible by the filesystem
- <img:http://plantuml.com/logo3.png> : the URL must be available from the Internet

## @startuml

- :\* You can change <color:red>text color</color>
- \* You can change <back:cadetblue>background color</back>
- \* You can change <size:18>size</size>

----

```
;
@enduml
```
\* Use image : <img:http://plantuml.com/logo3.png>

![](_page_130_Figure_3.jpeg)

*16.7 Table 16 CREOLE*

### It is possible to build table.

**16.7 Table**

<span id="page-130-0"></span>@startuml skinparam titleFontSize 14

```
title
  Example of simple table
  |= |= table |= header |
  | a | table | row |
  | b | table | row |
end title
[*] --> State1
@enduml
```

```
You can specify background colors for cells and lines.
```
@startuml

```
start
:Here is the result
|= |= table |= header |
| a | table | row |
|<#FF8080> red |<#80FF80> green |<#8080FF> blue |
<#yellow>| b | table | row |;
@enduml
```
![](_page_130_Figure_10.jpeg)

![](_page_131_Figure_2.jpeg)

*16.8 Tree 16 CREOLE*

### <span id="page-131-0"></span>@startuml

**16.8 Tree**

skinparam titleFontSize 14 title

You can use |\_ characters to build a tree.

```
Example of Tree
  |_ First line
  |_ **Bom(Model)**
|_ prop1
|_ prop2
|_ prop3
  |_ Last line
end title
[*] --> State1
@enduml
```
![](_page_131_Figure_6.jpeg)

# **16.9 Special characters** It's possible to use any unicode characters with &# syntax or <U+XXXX>

<span id="page-131-1"></span>@startuml

```
usecase foo as "this is ∞ long"
usecase bar as "this is also <U+221E> long"
@enduml
```
# **16.10 OpenIconic**

<span id="page-131-2"></span>OpenIconic is an very nice open source icon set. Those icons have been integrated into the creole parser, so you can use them out-of-the-box.

![](_page_131_Figure_12.jpeg)

class Wifi note left

Click on <&wifi> end note @enduml

title: <size:20><&heart>Use of OpenIconic<&heart></size>

*16.10 OpenIconic 16 CREOLE*

![](_page_132_Picture_5.jpeg)

listopeniconic @enduml

@startuml

| List Open Iconic           | a bell           | a cloud                     | = excerpt          | ≡ justify-right        | musical-note      | * star                  |
|----------------------------|------------------|-----------------------------|--------------------|------------------------|-------------------|-------------------------|
| Credit to                  | * bluetooth      | Coudy                       | E expand-down      | ê key                  | @ paperclip       | sun                     |
| https://useiconic.com/open | B bold           | «» code                     | I+I expand-left    | a laptop               | ¿ pencil          | a tablet                |
|                            | 4 bolt           | o cog                       | I+ expand-right    | a layers               | si people         | � tag                   |
| account-login              | book             | = collapse-down             | Z expand-up        | * lightbulb            | e person          | spēj sa                 |
| = account-logout           | bookmark         | 14 collapse-left            | L external-link    | 2? link-broken         | a phone           | @ target                |
| action-redo                | ox               | I·I collapse-right          | @ eye              | @ link-intact          | <> pie-chart      | e task                  |
| c action-undo              | @ briefcase      | 三 collapse-up               | & eyedropper       | # list-rich            | 平 pin             | terminal                |
| = alian-center             | £ british-pound  | # command                   | h file             | َ list                 | o play-circle     | T text                  |
| ≡ align-left               | 日 browser        | comment-square              | * fire             | 4 location             | + plus            | thumb-down              |
| ≡ align-right              | r brush          | @ compass                   | l « flag           | a lock-locked          | c power-standby   | & thumb-up              |
| a aperture                 | * bug            | C contrast                  | ؛ flash            | 2 lock-unlocked        | = print           | 6 timer                 |
| + arrow-bottom             | e bullhorn       | = copywriting               | folder             | <> loop-circular       | lst project       | = transfer              |
| O arrow-circle-bottom      | calculator       | credit-card                 | r fork             | € loop-square          | * pulse           | w trash                 |
| C arrow-circle-left        | calendar         | a crop                      | * fullscreen-enter | = 00p                  | A puzzle-piece    | u underline             |
| C arrow-circle-right       | camera-sir       | @ dashboard                 | * fullscreen-exit  | Q magnifying-glass     | ? question-mark   | 1 vertical-align-bottom |
| O arrow-circle-top         | ▼ caret-bottom   | ± data-transfer-download    | @ globe            | o map-marker           | a rain            | M vertical-align-center |
| ← arrow-left               | 4 caret-left     | 7 data-transfer-upload      | < graph            | e map                  | × random          | m vertical-align-top    |
| → arrow-right              | > caret-right    | s delete                    | III grid-four-up   | " media-pause          | C reload          | - video                 |
| ↓ arrow-thick-bottom       | - caret-top      | a dial                      | !!! grid-three-up  | > media-play           | & resize-both     | ( volume-high           |
| + arrow-thick-left         | cart             | & document                  | " grid-two-up      | · media-record         | # resize-height   | 4 volume-low            |
| → arrow-thick-right        | chat             | s dollar                    | hard-drive         | 4 media-skip-backward  | + resize-width    | < volume-off            |
| ↑ arrow-thick-top          | v check          | " double-quote-sans-left    | H header           | * media-skip-forward   | a rss-alt         | A warning               |
| ↑ arrow-top                | * chevron-bottom | ** double-quote-sans-right  | n headphones       | 14 media-step-backward | SSI W             | - wifi                  |
| ·Il audio-spectrum         | < chevron-left   | « double-quote-serif-left   | ♥ heart            | H media-step-forward   | script            | & wrench                |
| olphe on                   | > chevron-right  | 99 double-quote-serif-right | a home             | media-stop             | e share-boxed     | × x                     |
| : badge                    | ^ chevron-top    | · droplet                   | a image            | medical-cross          | + share           | ir yen                  |
| 0 ban                      | C circle-check   | ے eject                     | inbox              | = menu                 | ↑ shield          | 2 zoom-in               |
| ا bar-chart                | circle-x         | * elevator                  | ∞ infinity         | & microphone           | all signal        | Q zoom-out              |
| & basket                   | clipboard        | *** ellipses                | z info             | - minus                | + signpost        |                         |
| o battery-empty            | Sclock           | envelope-closed             | I italic           | monitor                | J= sort-ascending |                         |
| - battery-full             | 4 cloud-download | envelope-open               | = justify-center   | C moon                 | F sort-descending |                         |
| Z beaker                   | A cloud-upload   | € euro                      | = justify-left     | + move                 | ■ spreadsheet     |                         |

*17 DEFINING AND USING SPRITES*

#### <span id="page-133-0"></span>In PlantUML, sprites are monochrome and can have either 4, 8 or 16 gray level.

**17 Defining and using sprites**

Then you can use the sprite using <\$XXX> where XXX is the name of the sprite.

A *Sprite* is a small graphic element that can be used in diagrams.

@startuml

To define a sprite, you have to use a hexadecimal digit between 0 and F per pixel.

sprite \$foo1 {

FFFFFFFFFFFFFFF

```
F0123456789ABCF
  F0123456789ABCF
  F0123456789ABCF
  F0123456789ABCF
  F0123456789ABCF
  F0123456789ABCF
  F0123456789ABCF
  F0123456789ABCF
  FFFFFFFFFFFFFFF
}
Alice -> Bob : Testing <$foo1>
@enduml
You can scale the sprite.
@startuml
sprite $foo1 {
  FFFFFFFFFFFFFFF
  F0123456789ABCF
  F0123456789ABCF
  F0123456789ABCF
  F0123456789ABCF
  F0123456789ABCF
  F0123456789ABCF
  F0123456789ABCF
  F0123456789ABCF
  FFFFFFFFFFFFFFF
}
Alice -> Bob : Testing <$foo1{scale=3}>
@enduml
```
![](_page_133_Figure_7.jpeg)

## <span id="page-134-0"></span>java -jar plantuml.jar -encodesprite 16z foo.png

where foo.png is the image file you want to use (it will be converted to gray automatically). After -encodesprite, you have to specify a format: 4, 8, 16, 4z, 8z or 16z.

To encode sprite, you can use the command line like:

The number indicates the gray level and the optional z is used to enable compression in sprite definition.

**17.2 Importing Sprite**

*17.1 Encoding Sprite 17 DEFINING AND USING SPRITES*

## <span id="page-134-1"></span>Click in the menubar then on File/Open Sprite Window.

After copying an image into you clipboard, several possible definitions of the corresponding sprite will be displayed

You can also launch the GUI to generate a sprite from an existing image.

: you will just have to pickup the one you want.

**17.3 Examples**

#### @startuml sprite \$printer [15x15/8z] NOtH3W0W208HxFz\_kMAhj7lHWpa1XC716sz0Pq4MVPEWfBHIuxP3L6kbTcizR8tAhzaqFvXwvFfPEqm0

```
start
:click on <$printer> to print the page;
@enduml
```
![](_page_134_Picture_14.jpeg)

```
sprite $bug [15x15/16z] PKzR2i0m2BFMi15p__FEjQEqB1z27aeqCqixa8S4OT7C53cKpsHpaYPDJY_12MHM-BLRyywPhrrlw3qumqNThmXgd1TOterAZmOW8sgiJafogofWRwtV3nCF
```
@startuml

```
sprite $printer [15x15/8z] NOtH3W0W208HxFz_kMAhj7lHWpa1XC716sz0Pq4MVPEWfBHIuxP3L6kbTcizR8tAhzaqFvXwvFfPEqm0
 sprite $disk {
   444445566677881
   436000000009991
   43600000000ACA1
   53700000001A7A1
   53700000012B8A1
   53800000123B8A1
   63800001233C9A1
   634999AABBC99B1
   744566778899AB1
   7456AAAAA99AAB1
   8566AFC228AABB1
   8567AC8118BBBB1
   867BD4433BBBBB1
   39AAAAABBBBBBC1
}
 title Use of sprites (<$printer>, <$bug>...)
 class Example {
 Can have some bug : <$bug>
 Click on <$disk> to save
 }
```
![](_page_134_Figure_17.jpeg)

@enduml

![](_page_135_Figure_4.jpeg)

*17.3 Examples 17 DEFINING AND USING SPRITES*

*18 SKINPARAM* 命令

### <span id="page-136-0"></span><blockquote> 原文: You can change colors and font of the drawing using the skinparam command. </blockquote>

**18 Skinparam** 命令

示例: skinparam backgroundColor transparent

你可以使用 skinparam 命令来改变绘图的颜色和字体。

**18.1** 使用

### <span id="page-136-1"></span>• 在图 (diagram) 的定义中,和其他命令类似

• 在一个包含文件中

你可以(以以下方式)使用本命令:

- 在一个配置文件中,提供给命令行或者 ANT 任务使用。
- <blockquote> You can use this command : \* In the diagram definition, like any other commands, \* In an included
- file, \* In a configuration file, provided in the command line or the ANT task. </blockquote>

**18.2** 内嵌

## 为了避免重复 (xxxx 的部分),允许内嵌(相关的)定义。

<span id="page-136-2"></span>因此,如下的定义:

<blockquote> To avoid repetition, it is possible to nest definition. So the following definition : </blockquote>

skinparam xxxxParam1 value1 skinparam xxxxParam2 value2

```
skinparam xxxxParam3 value3
skinparam xxxxParam4 value4
严格等价于: <blockquote> is strictly equivalent to: </blockquote>
```
skinparam xxxx { Param1 value1

```
Param2 value2
    Param3 value3
    Param4 value4
}
```
**18.3** 黑白 **(Black and White)** 你可以强制使用黑白输出格式,通过 skinparam monochrome true 命令。<blockquote> You can force the

skinparam monochrome true

<span id="page-136-3"></span>use of a black&white output using skinparam monochrome true command. </blockquote> @startuml

```
actor User
participant "First Class" as A
participant "Second Class" as B
participant "Last Class" as C
User -> A: DoWork
activate A
A -> B: Create Request
```
![](_page_136_Figure_21.jpeg)

activate C C --> B: WorkDone

B -> C: DoWork

destroy C B --> A: Request Created deactivate B

A --> User: Done deactivate A

@enduml

![](_page_137_Figure_7.jpeg)

*18.4* 颜色翻转 *(Reverse colors) 18 SKINPARAM* 命令

## 可以通过 skinparam monochrome reverse 命令,强制使用黑和白的输出,在黑色背景的环境下,尤其

**18.4** 颜色翻转 **(Reverse colors)**

<span id="page-137-0"></span>适用。 <blockquote> You can force the use of a black&white output using skinparam monochrome reverse command.

This can be useful for black background environment. </blockquote> @startuml

skinparam monochrome reverse

```
actor User
participant "First Class" as A
participant "Second Class" as B
participant "Last Class" as C
User -> A: DoWork
activate A
A -> B: Create Request
activate B
B -> C: DoWork
```
destroy C

B --> A: Request Created deactivate B

A --> User: Done deactivate A

@enduml

![](_page_138_Figure_6.jpeg)

*18.5* 颜色 *(Colors) 18 SKINPARAM* 命令

#### 你可以使用标准颜色名称或者 RGB 码

**18.5** 颜色 **(Colors)**

<span id="page-138-0"></span><blockquote> You can use either standard color name or RGB code. </blockquote>

| APPLICATION    | Crimson        | DeepPink       | Indigo               | LightYellow       | Navy          | RoyalBlue   | Turquoise   |
|----------------|----------------|----------------|----------------------|-------------------|---------------|-------------|-------------|
| AliceBlue      | Cyan           | DeepSkyBlue    | lvory                | Lime              | OldLace       | STRATEGY    | Violet      |
| AntiqueWhite   | DarkBlue       | DimGray        | Khaki                | LimeGreen         | Olive         | SaddleBrown | Wheat       |
| Aqua           | DarkCyan       | DimGrey        | Lavender             | Linen             | OliveDrab     | Salmon      | White       |
| Aquamarine     | DarkGoldenRod  | DodgerBlue     | LavenderBlush        | MOTIVATION        | Orange        | SandyBrown  | WhiteSmoke  |
| Azure          | DarkGray       | Fire Brick     | LawnGreen            | Magenta           | OrangeRed     | SeaGreen    | Yellow      |
| BUSINESS       | DarkGreen      | FloralWhite    | Lemon Chiffon        | Maroon            | Orchid        | SeaShell    | YellowGreen |
| Beige          | DarkGrey       | ForestGreen    | LightBlue            | MediumAquaMarine  | PHYSICAL      | Sienna      |             |
| Bisque         | DarkKhaki      | Fuchsia        | LightCoral           | MediumBlue        | PaleGoldenRod | Silver      |             |
| Black          | DarkMagenta    | Gainsboro      | LightCyan            | MediumOrchid      | PaleGreen     | SkyBlue     |             |
| BlanchedAlmond | DarkOliveGreen | GhostWhite     | LightGoldenRodYellow | MediumPurple      | PaleTurquoise | SlateBlue   |             |
| Blue           | DarkOrchid     | Gold           | LightGray            | MediumSeaGreen    | PaleVioletRed | Slate Gray  |             |
| BlueViolet     | DarkRed        | GoldenRod      | LightGreen           | MediumSlateBlue   | PapayaWhip    | SlateGrey   |             |
| Brown          | DarkSalmon     | Gray           | LightGrey            | MediumSpringGreen | PeachPuff     | Snow        |             |
| BurlyWood      | DarkSeaGreen   | Green          | LightPink            | MediumTurquoise   | Peru          | SpringGreen |             |
| CadetBlue      | DarkSlateBlue  | Green Yellow   | LightSalmon          | MediumVioletRed   | Pink          | SteelBlue   |             |
| Chartreuse     | DarkSlateGray  | Grey           | LightSeaGreen        | MidnightBlue      | Plum          | TECHNOLOGY  |             |
| Chocolate      | DarkSlateGrey  | HoneyDew       | LightSkyBlue         | MintCream         | PowderBlue    | Tan         |             |
| Cora           | DarkTurquoise  | HotPink        | LightSlateGray       | MistyRose         | Purple        | Teal        |             |
| CornflowerBlue | DarkViolet     | IMPLEMENTATION | LightSlateGrey       | Moccasin          | Red           | Thistle     |             |
| Cornsilk       | Darkorange     | IndianRed      | LightSteelBlue       | NavajoWhite       | RosyBrown     | Tomato      |             |

transparent 只能用于图片背景

![](_page_138_Figure_12.jpeg)

#### <span id="page-139-0"></span>名称)。 <blockquote> You can change the font for the drawing using xxxFontColor, xxxFontSize and xxxFontName

**18.6** 字体颜色、名称、大小 **(Font color, name and size)**

parameters. </blockquote> 示例:

可以通过使用 xxxFontColor, xxxFontSize , xxxFontName 三个参数,来修改绘图中的字体 (颜色、大小、

*18.6* 字体颜色、名称、大小 *(Font color, name and size) 18 SKINPARAM* 命令

skinparam classFontColor red skinparam classFontSize 10

skinparam classFontName Aapex

也可以使用 skinparam defaultFontName 命令, 来修改默认的字体。 <blockquote> You can also change the default font for all fonts using skinparam defaultFontName. </block-

quote>

Example: skinparam defaultFontName Aapex

请注意:字体名称高度依赖于操作系统,因此不要过度使用它,当你考虑到可移植性时。Helvetica and

Courier 应该是全平台可用。

<blockquote> Please note the fontname is highly system dependent, so do not over use it, if you look for portability. Helvetica and Courier should be available on all system. </blockquote>

还有更多的参数可用,你可以通过下面的命令打印它们: java -jar plantuml.jar -language

<blockquote> A lot of parameters are available. You can list them using the following command: java -jar plan-

tuml.jar -language </blockquote>

**18.7** 文本对齐 **(Text Alignment)**

#### 通过 left, right or center, 可以设置文本对齐.

<span id="page-139-1"></span>也可以 sequenceMessageAlign 指令赋值为 direction 或 reverseDirection 以便让文本对齐与箭头方 向一致。

<blockquote> Text alignment can be set up to left, right or center. You can also use direction or reverseDirection

values for sequenceMessageAlign which align text depending on arrow direction. </blockquote> **Param name Default value Comment**

| Param name             | Default value | Comment                |
|------------------------|---------------|------------------------|
| sequenceMessageAlign   | left          | 用于时序图中的消息<br>(message) |
| sequenceReferenceAlign | center        | 在时序图中用于<br>ref over    |

skinparam sequenceMessageAlign center

Alice -> Bob : Hi Alice -> Bob : This is very long @enduml

![](_page_139_Picture_24.jpeg)

@startuml

#### <span id="page-140-0"></span>skinparam backgroundColor #EEEBDC skinparam handwritten true

*18.8 Examples 18 SKINPARAM* 命令

```
skinparam sequence {
ArrowColor DeepSkyBlue
ActorBorderColor DeepSkyBlue
LifeLineBorderColor blue
LifeLineBackgroundColor #A9DCDF
ParticipantBorderColor DeepSkyBlue
ParticipantBackgroundColor DodgerBlue
ParticipantFontName Impact
ParticipantFontSize 17
ParticipantFontColor #A9DCDF
ActorBackgroundColor aqua
ActorFontColor DeepSkyBlue
ActorFontSize 17
ActorFontName Aapex
}
actor User
participant "First Class" as A
participant "Second Class" as B
participant "Last Class" as C
User -> A: DoWork
activate A
A -> B: Create Request
activate B
B -> C: DoWork
activate C
C --> B: WorkDone
destroy C
B --> A: Request Created
deactivate B
A --> User: Done
deactivate A
@enduml
```
@startuml

![](_page_141_Picture_2.jpeg)

*18.8 Examples 18 SKINPARAM* 命令

```
skinparam actor {
BorderColor black
FontName Courier
    BackgroundColor<< Human >> Gold
}
skinparam usecase {
BackgroundColor DarkSeaGreen
BorderColor DarkSlateGray
BackgroundColor<< Main >> YellowGreen
BorderColor<< Main >> YellowGreen
ArrowColor Olive
}
User << Human >>
:Main Database: as MySql << Application >>
(Start) << One Shot >>
(Use the application) as (Use) << Main >>
User -> (Start)
User --> (Use)
MySql --> (Use)
@enduml
```
![](_page_142_Figure_2.jpeg)

*18.8 Examples 18 SKINPARAM* 命令

```
@startuml
[AA] <<static lib>>
[BB] <<shared lib>>
[CC] <<static lib>>
node node1
node node2 <<shared node>>
database Production
skinparam component {
backgroundColor<<static lib>> DarkKhaki
backgroundColor<<shared lib>> Green
}
skinparam node {
borderColor Green
backgroundColor Yellow
backgroundColor<<shared node>> Magenta
}
skinparam databaseBackgroundColor Aqua
@enduml
```
# **18.9** 所有 **skinparam** 的参数列表 **(List of all skinparam parameters)** <blockquote> 本文档并不总能保持最新,你可以使用下面命令查看完成的参数列表 </blockquote>

<span id="page-143-0"></span><blockquote> Since the documentation is not always up to date, you can have the complete list of parameters using

this command: </blockquote> java -jar plantuml.jar -language

或者可以使用命令,产生一幅有所有 skinparam 参数的图: <blockquote> Or you can generate a "diagram" with a list of all the skinparam parameters using: </blockquote>

@startuml help skinparams

$$\mathbb{3}$$

- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- 
- *PlantUML* 语言参考指引 *(1.2019.6)* 145 / 173
	-
	-
	-

$$\vec{\otimes}$$

*19 PREPROCESSING*

#### <span id="page-147-0"></span>Those functionalities are very similar to the C language preprocessor, except that the special character # has been changed to the exclamation mark !.

**19 Preprocessing**

Some minor preprocessing capabilities are included in **PlantUML**, and available for *all* diagrams.

**19.1 Migration notes**

#### <span id="page-147-1"></span>Even if some legacy feature are still supported with the actual preprocessor, you should not use them any more

(they might be finally removed in some long term future).

The actual preprocessor is an update from some legacy preprocessor.

• You should not use !define and !definelong anymore. Use !function and variable definition instead • !include allows now multiple inclusions : you don't have to use !include\_many anymore

- !include now accept URL, so you don't need !includeurl
- Some features (like %date%) have been replaced by builtin functions (for example %date())
- When calling a legacy !definelong macro with no arguments, you do have to use parenthesis. That is you
- have to use my\_own\_definelong() because my\_own\_definelong without parenthesis is not recognized
- by the new preprocessor. Please contact us if you have any issues.

**19.2 Variable definition**

#### Although this is not mandatory, we highly suggest that variable name start with a \$. There are two kind of data:

<span id="page-147-2"></span>• Integer number • String, that must be surrender by simple quote or double quote.

- 
- Variable created outside function are **global**, that is you can access to them from everywhere (including from functions). You can emphasize this by using the optional global keyword when defining a variable.

@startuml !\$ab = "foo1"

```
!$cd = "foo2"
!global $ef = $ab + $cd
Alice -> Bob : $ab
Alice -> Bob : $cd
Alice -> Bob : $ef
```

```
@enduml
```
![](_page_147_Figure_20.jpeg)

# **19.3 Conditions**

<span id="page-147-3"></span>• You can use expression in condition.

!\$a = 10

```
!$ijk = "foo"
Alice -> Bob : A
```

```
!if ($ijk == "foo") && ($a+10>=4)
Alice -> Bob : yes
!else
Alice -> Bob : This should not appear
!endif
Alice -> Bob : B
@enduml
```
![](_page_148_Figure_4.jpeg)

*19.4 Void function 19 PREPROCESSING*

#### <span id="page-148-0"></span>• Function name *should* start by a \$

**19.4 Void function**

- Argument names *should* start by a \$ • Void functions can call other void functions
- 
- Example:

#### @startuml !function msg(\$source, \$destination)

```
$source --> $destination
!endfunction
!function init_class($name)
class $name {
$addCommonMethod()
}
!endfunction
!function $addCommonMethod()
  toString()
  hashCode()
!endfunction
```

```
init_class("foo2")
msg("foo1", "foo2")
@enduml
```
init\_class("foo1")

![](_page_148_Figure_12.jpeg)

![](_page_149_Figure_2.jpeg)

*19.5 Return function 19 PREPROCESSING*

**19.5 Return function**

#### A return function does not output any text. It just define a function that you can call: • directly in variable definition or in diagram text

• from other return function

- from other void function
- Function name *should* start by a \$
- Argument names *should* start by a \$
- @startuml
- !function \$double(\$a)

```
!return $a + $a
!endfunction
Alice -> Bob : The double of 3 is $double(3)
@enduml
It is possible to shorten simple function definition in one line:
@startuml
!function $double($a) return $a + $a
Alice -> Bob : The double of 3 is $double(3)
Alice -> Bob : $double("This work also for strings.")
@enduml
```
![](_page_149_Figure_12.jpeg)

if ever a global variable exists with the same name.

@startuml !function \$dummy() !local \$ijk = "local"

*19.6 Default argument value 19 PREPROCESSING*

```
Alice -> Bob : $ijk
!endfunction
!global $ijk = "foo"
Alice -> Bob : $ijk
$dummy()
Alice -> Bob : $ijk
@enduml
```
![](_page_150_Picture_4.jpeg)

#### In both return and void function, you can define default value for argument.

**19.6 Default argument value**

<span id="page-150-0"></span>@startuml !function \$inc(\$value, \$step=1)

```
!if $step==0
!return $value
!endif
!return $value + $step
!endfunction
Alice -> Bob : Just one more $inc(3)
Alice -> Bob : Add two to three : $inc(3, 2)
@enduml
```
# **19.7 Unquoted function**

<span id="page-150-1"></span>By default, you have to put quotes when you call a function. It is possible to use the unquoted keyword to indicate that a function does not require quotes for its arguments.

```
@startuml
!unquoted function id($text1, $text2="FOO") return $text1 + $text2
```
@enduml

![](_page_151_Figure_2.jpeg)

![](_page_151_Picture_3.jpeg)

*19.8 Including files or URL 19 PREPROCESSING*

#### Use the !include directive to include file in your diagram. Using URL, you can also include file from Internet/Intranet.

**19.8 Including files or URL**

Imagine you have the very same class that appears in many diagrams. Instead of duplicating the description of this class, you can define a file that contains the description.

@startuml

!include List.iuml List <|.. ArrayList

```
@enduml
```
![](_page_151_Picture_9.jpeg)

#### **File List.iuml** interface List

List : int size() List : void clear() The file List.iuml can be included in many diagrams, and any modification in this file will change all diagrams

that include it. You can also put several @startuml/@enduml text block in an included file and then specify which block you

want to include adding !0 where 0 is the block number. The !0 notation denotes the first diagram. For example, if you use !include foo.txt!1, the second @startuml/@enduml block within foo.txt will be

included. You can also put an id to some @startuml/@enduml text block in an included file using @startuml(id=MY\_OWN\_ID)

syntax and then include the block adding !MY\_OWN\_ID when including the file, so using something like !include foo.txt!MY\_OWN\_ID.

By default, a file can only be included once. You can use !include\_many instead of !include if you want to include some file several times. Note that there is also a !include\_once directive that raises an error if a file is included several times.

![](_page_151_Figure_17.jpeg)

#### <span id="page-152-0"></span>!includesub. For example: **file1.puml:**

@startuml

*19.9 Including Subpart 19 PREPROCESSING*

You can also use !startsub NAME and !endsub to indicate sections of text to include from other files using

#### A -> A : stuff1

!startsub BASIC B -> B : stuff2

```
!endsub
C -> C : stuff3
!startsub BASIC
D -> D : stuff4
!endsub
@enduml
file1.puml would be rendered exactly as if it were:
@startuml
```
A -> A : stuff1

B -> B : stuff2

C -> C : stuff3 D -> D : stuff4 @enduml However, this would also allow you to have another file2.puml like this:

**file2.puml** @startuml

title this contains only B and D

```
@enduml
This file would be rendered exactly as if:
```
!includesub file1.puml!BASIC

@startuml

title this contains only B and D

```
B -> B : stuff2
D -> D : stuff4
@enduml
```
# **19.10 Builtin functions** Some functions are defined by default. Their name starts by %

<span id="page-152-1"></span>

| Name                | Description                                                            |                                                    |
|---------------------|------------------------------------------------------------------------|----------------------------------------------------|
| %strlen             | Calculate the length of a String                                       | %strlen("foo")                                     |
| %substr             | Extract a substring. Takes 2 or 3 arguments  %substr("abcdef", 3, 2)   | "de" in the example                                |
| %strpos             | Search a substring in a string                                         | %strpos("abcdef", "ef")                            |
| %inval              | Convert a String to Int                                                | %intval("42")                                      |
| %file_exists        | Check if a file exists on the local filesystem                         | %file_exists("c:/foo/dummy.txt")                   |
| %function_exists    | Check if a function exists                                             | %function_exists("\$some_function")                |
| %variable_exists    | Check if a variable exists                                             | %variable_exists("\$my_variable")                  |
| %set_variable_value | Set a global variable                                                  | %set_variable_value("\$my_variable", "some_value") |
| %get_variable_value | Retrieve some variable value                                           | %get_variable_value("\$my_variable")               |
| %getenv             | Retrieve environment variable value                                    | %getenv("OS")                                      |
| %dirpath            | Retrieve current dirpath                                               |                                                    |
| %filename           | Retrieve current filename                                              |                                                    |
| %date               | Retrieve current date. You can provide an optional format for the date | %date("yyyy.MM.dd at HH:mm")                       |
| %true               | Return always true                                                     |                                                    |
| %false              | Return always false                                                    |                                                    |
| %not                | Return the logical negation of an expression                           | %not(2+2==4)                                       |

%substr Extract a substring. Takes 2 or 3 arguments| %substr("abcdef", 3, 2) "de" in the example

#### You can use !log to add some log output when generating the diagram. This has no impact at all on the diagram itself. However, those logs are printed in the command line's output stream. This could be useful for debug purpose.

<span id="page-153-0"></span>@startuml !function bold(\$text)

*19.11 Logging 19 PREPROCESSING*

```
!$result = "<b>"+ $text +"</b>"
!log Calling bold function with $text. The result is $result
!return $result
!endfunction
Alice -> Bob : This is bold("bold")
Alice -> Bob : This is bold("a second call")
@enduml
```
# **19.12 Memory dump**

<span id="page-153-1"></span>string can be put after !memory\_dump. This has no impact at all on the diagram itself. This could be useful for debug purpose. @startuml

You can use !memory\_dump to dump the full content of the memory when generating the diagram. An optional

```
!function $inc($string)
!$val = %intval($string)
!log value is $val
!dump_memory
!return $val+1
!endfunction
Alice -> Bob : 4 $inc("3")
```
![](_page_153_Figure_9.jpeg)

@enduml

![](_page_154_Figure_3.jpeg)

*19.13 Assertion 19 PREPROCESSING*

## <span id="page-154-0"></span>@startuml

**19.13 Assertion**

Alice -> Bob : Hello !assert %strpos("abcdef", "cd")==3 : "This always fail"

You can put assertion in your diagram.

```
@enduml
```
# It's possible to package a set of included files into a single .zip or .jar archive. This single zip/jar can then be

!import /path/to/customLibrary.zip

**19.14 Building custom library**

<span id="page-154-1"></span>imported into your diagram using !import directive. Once the library has been imported, you can !include file from this single zip/jar.

**Example:**

#### @startuml

```
' This just adds "customLibrary.zip" in the search path
!include myFolder/myFile.iuml
' Assuming that myFolder/myFile.iuml is located somewhere
' either inside "customLibrary.zip" or on the local filesystem
...
```
![](_page_154_Figure_13.jpeg)

### <span id="page-155-0"></span>For example:

java -Dplantuml.include.path="c:/mydir" -jar plantuml.jar atest1.txt Note the this -D option has to put before the -jar option. -D options after the -jar option will be used to define

You can specify the java property plantuml.include.path in the command line.

constants within plantuml preprocessor.

**19.16 Argument concatenation**

*19.15 Search path 19 PREPROCESSING*

#### <span id="page-155-1"></span>@startuml

!unquoted function COMP\_TEXTGENCOMP(name) [name] << Comp >>

It is possible to append text to a macro argument using the ## syntax.

```
interface Ifc << IfcType >> AS name##Ifc
name##Ifc - [name]
!endfunction
COMP_TEXTGENCOMP(dummy)
@enduml
```
![](_page_155_Figure_11.jpeg)

#### You can dynamically invoke a void function using the special %invoke\_void\_func() void function. This function

**19.17 Dynamic function invocation**

called function. For example, you can have:

<span id="page-155-2"></span>takes as first argument the name of the actual void function to be called. The following argument are copied to the

@startuml !function \$go()

```
Bob -> Alice : hello
!endfunction
!$wrapper = "$go"
```
@enduml

%invoke\_void\_func(\$wrapper)

![](_page_155_Figure_17.jpeg)

For return functions, you can use the corresponding special function %call\_user\_func() : @startuml

```
!function bold($text)
!return "<b>"+ $text +"</b>"
!endfunction
```
![](_page_155_Picture_20.jpeg)

![](_page_156_Picture_3.jpeg)

*19.17 Dynamic function invocation 19 PREPROCESSING*

![](_page_156_Figure_4.jpeg)

*20 UNICODE*

#### <span id="page-157-0"></span>But *letters* are not only A-Z latin characters, it could be *any kind of letter from any language*.

**20 Unicode**

**20.1 Examples**

The PlantUML language use *letters* to define actor, usecase and soon.

#### <span id="page-157-1"></span>skinparam handwritten true skinparam backgroundColor #EEEBDC

@startuml

```
actor 使用者
participant "頭等艙" as A
participant "第二類" as B
participant "最後一堂課" as 別的東西
使用者 -> A: 完成這項工作
activate A
A -> B: 創建請求
activate B
B -> 別的東西: 創建請求
activate 別的東西
別的東西 --> B: 這項工作完成
destroy 別的東西
B --> A: 請求創建
deactivate B
A --> 使用者: 做完
deactivate A
@enduml
```
![](_page_157_Figure_6.jpeg)

@startuml

(\*) --> "膩平台" --> === S1 ===

--> (\*)

skinparam backgroundColor #AAFFFF skinparam activityStartColor red skinparam activityBarColor SaddleBrown

skinparam activityEndColor Silver skinparam activityBackgroundColor Peru skinparam activityBorderColor Peru @enduml

![](_page_158_Picture_4.jpeg)

*20.1 Examples 20 UNICODE*

skinparam usecaseBackgroundColor DarkSeaGreen

@startuml

skinparam usecaseArrowColor Olive skinparam actorBorderColor black skinparam usecaseBorderColor DarkSlateGray 使用者 << 人類 >> "主數據庫" as 數據庫 << 應用程式 >> (草創) << 一桿 >> "主数据燕" as (贏余) << 基本的 >> 使用者 -> (草創) 使用者 --> (贏余) 數據庫 --> (贏余) @enduml

$$\$$$

![](_page_159_Figure_2.jpeg)

#### The default charset used when *reading* the text files containing the UML text description is system dependent.

**20.2 Charset**

<span id="page-159-0"></span>Normally, it should just be fine, but in some case, you may want to the use another charset. For example, with the

*20.2 Charset 20 UNICODE*

command line: java -jar plantuml.jar -charset UTF-8 files.txt

Or, with the ant task:

<!-- Put images in c:/images directory -->

<target name="main"> <plantuml dir="./src" charset="UTF-8" /> Depending of your Java installation, the following charset should be available: ISO-8859-1, UTF-8, UTF-16BE,

UTF-16LE, UTF-16.

*21 STANDARD LIBRARY*

#### <span id="page-160-0"></span>releases of PlantUML. Including files follows the C convention for "C standard library" (see https://en.wikipedia. org/wiki/C\_standard\_library )

**21 Standard Library**

Contents of the library come from third party contributors. We thank them for their usefull contribution!

This page explains the official Standard Library for PlantUML This Standard Library is now included in official

**21.1 AWS library**

#### <span id="page-160-1"></span>The AWS library consists of Amazon AWS icons, it provides icons of two different sizes.

Use it by including the file that contains the sprite, eg: !include <aws/Storage/AmazonS3/AmazonS3>. When

https://github.com/milo-minderbinder/AWS-PlantUML

imported, you can use the sprite as normally you would, using <\$sprite\_name>.

You may also include the common.puml file, eg: !include <aws/common>, which contains helper macros defined. With the common.puml imported, you can use the NAME\_OF\_SPRITE(parameters...) macro.

Example of usage: @startuml

!include <aws/common>

```
!include <aws/Storage/AmazonS3/AmazonS3>
!include <aws/Storage/AmazonS3/bucket/bucket>
AMAZONS3(s3_internal)
AMAZONS3(s3_partner,"Vendor's S3")
```

```
s3_internal <- s3_partner
@enduml
```
![](_page_160_Figure_12.jpeg)

# **21.2 Azure library** https://github.com/RicardoNiepel/Azure-PlantUML/

<span id="page-160-2"></span>The Azure library consists of Microsoft Azure icons.

Use it by including the file that contains the sprite, eg: !include <azure/Analytics/AzureEventHub.puml>.

When imported, you can use the sprite as normally you would, using <\$sprite\_name>. You may also include the AzureCommon.puml file, eg: !include <azure/AzureCommon.puml>, which contains

helper macros defined. With the AzureCommon.puml imported, you can use the NAME\_OF\_SPRITE(parameters...) macro. Example of usage:

```
@startuml
!include <azure/AzureCommon.puml>
!include <azure/Analytics/AzureEventHub.puml>
!include <azure/Analytics/AzureStreamAnalytics.puml>
!include <azure/Databases/AzureCosmosDb.puml>
```
left to right direction

#### AzureStreamAnalytics(streamAnalytics, "Stream Processing", "6 SUs")

AzureCosmosDb(outputCosmosDb, "Output Database", "1,000 RUs") devices --> fareDataEventHub devices --> tripDataEventHub fareDataEventHub --> streamAnalytics

*21.3 Cloud Insight 21 STANDARD LIBRARY*

AzureEventHub(fareDataEventHub, "Fare Data", "PK: Medallion HackLicense VendorId; 3 TUs") AzureEventHub(tripDataEventHub, "Trip Data", "PK: Medallion HackLicense VendorId; 3 TUs")

```
tripDataEventHub --> streamAnalytics
streamAnalytics --> outputCosmosDb
@enduml
```
![](_page_161_Figure_5.jpeg)

#### https://github.com/rabelenda/cicon-plantuml-sprites

**21.3 Cloud Insight**

<span id="page-161-0"></span>This repository contains PlantUML sprites generated from Cloudinsight icons, which can easily be used in Plan-

tUML diagrams for nice visual representation of popular technologies. @startuml

```
!include <cloudinsight/tomcat>
!include <cloudinsight/kafka>
!include <cloudinsight/java>
!include <cloudinsight/cassandra>
title Cloudinsight sprites example
skinparam monochrome true
rectangle "<$tomcat>\nwebapp" as webapp
queue "<$kafka>" as kafka
rectangle "<$java>\ndaemon" as daemon
database "<$cassandra>" as cassandra
webapp -> kafka
kafka -> daemon
daemon --> cassandra
```
![](_page_161_Figure_10.jpeg)

![](_page_162_Figure_3.jpeg)

*21.4 Devicons and Font Awesome library 21 STANDARD LIBRARY*

#### <span id="page-162-0"></span>https://github.com/tupadr3/plantuml-icon-font-sprites These two library consists respectively of Devicons and Font Awesome libraries of icons.

Use it by including the file that contains the sprite, eg: !include <font-awesome/align\_center>. When

imported, you can use the sprite as normally you would, using <\$sprite\_name>.

You may also include the common.puml file, eg: !include <font-awesome/common>, which contains helper macros defined. With the common.puml imported, you can use the NAME\_OF\_SPRITE(parameters...) macro.

Example of usage: @startuml

!include <tupadr3/common>

```
!include <tupadr3/font-awesome/server>
!include <tupadr3/font-awesome/database>
title Styling example
FA_SERVER(web1,web1) #Green
FA_SERVER(web2,web2) #Yellow
FA_SERVER(web3,web3) #Blue
FA_SERVER(web4,web4) #YellowGreen
FA_DATABASE(db1,LIVE,database,white) #RoyalBlue
FA_DATABASE(db2,SPARE,database) #Red
db1 <--> db2
web1 <--> db1
web2 <--> db1
web3 <--> db1
web4 <--> db1
@enduml
```
![](_page_162_Picture_11.jpeg)

![](_page_163_Figure_2.jpeg)

*21.5 Google Material Icons 21 STANDARD LIBRARY*

!include <tupadr3/devicons/mysql> DEV\_MYSQL(db1) DEV\_MYSQL(db2,label of db2)

@startuml

DEV\_MYSQL(db3,label of db3,database) DEV\_MYSQL(db4,label of db4,database,red) #DeepSkyBlue @enduml

![](_page_163_Picture_5.jpeg)

# **21.5 Google Material Icons**

https://github.com/Templarian/MaterialDesign This library consists of a free Material style icons from Google and other artists.

Use it by including the file that contains the sprite, eg: !include <material/ma\_folder\_move>. When im-

ported, you can use the sprite as normally you would, using <\$ma\_sprite\_name>. Notice that this library requires an ma\_ preffix on sprites names, this is to avoid clash of names if multiple sprites have the same name on different libraries.

You may also include the common.puml file, eg: !include <material/common>, which contains helper macros defined. With the common.puml imported, you can use the MA\_NAME\_OF\_SPRITE(parameters...) macro, note

![](_page_163_Figure_11.jpeg)

@startuml

!include <material/common>

' To import the sprite file you DON'T need to place a prefix!

```
!include <material/folder_move>
MA_FOLDER_MOVE(Red, 1, dir, rectangle, "A label")
@enduml
```
![](_page_164_Picture_6.jpeg)

*21.6 Office 21 STANDARD LIBRARY*

along with classes. In those cases, add { and } after the macro to create the empty rectangle.

Notes

Example of usage: @startuml

!include <material/common>

```
' To import the sprite file you DON'T need to place a prefix!
!include <material/folder_move>
MA_FOLDER_MOVE(Red, 1, dir, rectangle, "A label") {
}
class foo {
bar
}
@enduml
```
# **21.6 Office** https://github.com/Roemer/plantuml-office

There are sprites (\*.puml) and colored png icons available. Be aware that the sprites are all only monchrome even

if they have a color in their name (due to automatically generating the files). You can either color the sprites with the macro (see examples below) or directly use the fully colored pngs. See the following examples on how to use the sprites, the pngs and the macros. Example of usage:

```
@startuml
!include <tupadr3/common>
!include <office/Servers/database_server>
!include <office/Servers/application_server>
!include <office/Concepts/firewall_orange>
!include <office/Clouds/cloud_disaster_red>
```
*PlantUML* 语言参考指引 *(1.2019.6)* 164 / 173

OFF\_DATABASE\_SERVER(db,DB) OFF\_APPLICATION\_SERVER(app,App-Server)

package "Sprites" {

```
OFF_FIREWALL_ORANGE(fw,Firewall)
OFF_CLOUD_DISASTER_RED(cloud,Cloud)
db <-> app
app <--> fw
fw <.left.> cloud
}
@enduml
```
@startuml

*21.6 Office 21 STANDARD LIBRARY*

![](_page_165_Figure_6.jpeg)

```
!include <tupadr3/common>
!include <office/servers/database_server>
```

```
!include <office/servers/application_server>
!include <office/Concepts/firewall_orange>
!include <office/Clouds/cloud_disaster_red>
' Used to center the label under the images
skinparam defaultTextAlignment center
title Extended Office Icons Example
package "Use sprite directly" {
[Some <$cloud_disaster_red> object]
}
package "Different makro usages" {
OFF_CLOUD_DISASTER_RED(cloud1)
OFF_CLOUD_DISASTER_RED(cloud2,Default with text)
OFF_CLOUD_DISASTER_RED(cloud3,Other shape,Folder)
OFF_CLOUD_DISASTER_RED(cloud4,Even another shape,Database)
OFF_CLOUD_DISASTER_RED(cloud5,Colored,Rectangle, red)
OFF_CLOUD_DISASTER_RED(cloud6,Colored background) #red
}
@enduml
```
![](_page_166_Figure_2.jpeg)

*21.7 ArchiMate 21 STANDARD LIBRARY*

#### https://github.com/ebbypeter/Archimate-PlantUML This repository contains ArchiMate PlantUML macros and other includes for creating Archimate Diagrams easily

and consistanly.

@startuml Internet Browser Example !includeurl https://raw.githubusercontent.com/ebbypeter/Archimate-PlantUML/master/Archimate.puml

```
title Archimate Sample - Internet Browser
' Elements
Business_Object(businessObject, "A Business Object")
Business_Process(someBusinessProcess,"Some Business Process")
Business_Service(itSupportService, "IT Support for Business (Application Service)")
Application_DataObject(dataObject, "Web Page Data \n 'on the fly'")
Application_Function(webpageBehaviour, "Web page behaviour")
Application_Component(ActivePartWebPage, "Active Part of the web page \n 'on the fly'")
Technology_Artifact(inMemoryItem,"in memory / 'on the fly' html/javascript")
Technology_Service(internetBrowser, "Internet Browser Generic & Plugin")
Technology_Service(internetBrowserPlugin, "Some Internet Browser Plugin")
Technology_Service(webServer, "Some web server")
'Relationships
Rel_Flow_Left(someBusinessProcess, businessObject, "")
Rel_Serving_Up(itSupportService, someBusinessProcess, "")
Rel_Specilization_Up(webpageBehaviour, itSupportService, "")
Rel_Flow_Right(dataObject, webpageBehaviour, "")
Rel_Specilization_Up(dataObject, businessObject, "")
Rel_Assignment_Left(ActivePartWebPage, webpageBehaviour, "")
Rel_Specilization_Up(inMemoryItem, dataObject, "")
Rel_Realization_Up(inMemoryItem, ActivePartWebPage, "")
Rel_Specilization_Right(inMemoryItem,internetBrowser, "")
Rel_Serving_Up(internetBrowser, webpageBehaviour, "")
Rel_Serving_Up(internetBrowserPlugin, webpageBehaviour, "")
Rel_Aggregation_Right(internetBrowser, internetBrowserPlugin, "")
Rel_Access_Up(webServer, inMemoryItem, "")
```
@enduml

| [From string (line 24) ]                                                                                                                                                                                                                                                                                                                                                                                                           |
|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| @startuml Internet Browser Example                                                                                                                                                                                                                                                                                                                                                                                                 |
| skinparam defaultTextAlignment center<br>skinparam wrapWidth 400                                                                                                                                                                                                                                                                                                                                                                   |
| ( skipping 48 lines )                                                                                                                                                                                                                                                                                                                                                                                                              |
|                                                                                                                                                                                                                                                                                                                                                                                                                                    |
| title Archimate Sample - Internet Browser                                                                                                                                                                                                                                                                                                                                                                                          |
| archimate #BUSINESS "A Business Object" < <business-object>&gt; as businessObject<br/>archimate #BUSINESS "Some Business Process" &lt;<business-process>&gt; as someBusinessProcess</business-process></business-object>                                                                                                                                                                                                           |
| archimate #BUSINESS "IT Support for Business (Application Service)" << business-service>> as itSupportService                                                                                                                                                                                                                                                                                                                      |
| archimate #APPLICATION "Web Page Data \n 'on the fly" < <application-data-object>&gt; as dataObject</application-data-object>                                                                                                                                                                                                                                                                                                      |
| archimate #APPLICATION "Web page behaviour" < <application>&gt; as webpageBehaviour<br/>archimate #APPLICATION "Active Part of the web page in 'on the fly" &lt;&lt; application-component&gt;&gt; as ActivePartWebPage</application>                                                                                                                                                                                              |
| archimate #TECHNOLOGY "in memory   'on the fly' html/javascript" << < inMemorytem<br>archinate #TECHNOLOGY "Internet Browser Generic & Plugin" << technology-infra-service>> as internetBrowser<br>archinate #TECHNOLOGY "Some Internet Browser Plugin" << technology-infra-service>> as internetBrowserPlugin<br>archimate #TECHNOLOGY "Some web server" < <technology-infra-service>&gt; as webServer</technology-infra-service> |
| someBusinessProcess .LEFT.>> businessObject : ""                                                                                                                                                                                                                                                                                                                                                                                   |
| itSupportService -UP-> someBusinessProcess : ""                                                                                                                                                                                                                                                                                                                                                                                    |
| Rel Specilization Up(webpageBehaviour, itSupportService, "")<br>Syntax Error?                                                                                                                                                                                                                                                                                                                                                      |

*21.8 Miscellaneous 21 STANDARD LIBRARY*

### You can list standard library folders using the special diagram:

**21.8 Miscellaneous**

@startuml

stdlib @enduml

*21.8 Miscellaneous 21 STANDARD LIBRARY*

![](_page_168_Picture_20.jpeg)

Finally, you can extract the full standard library sources using java -jar plantuml.jar -extractstdlib. All files will be extracted in the folder stdlib.

Sources used to build official PlantUML releases are hosted here https://github.com/plantuml/plantuml-stdlib.You can create Pull Request to update or add some library if you find it relevant.

| 1 | 时序图 |                                        |                  |  |  |  |        |  |  |  |  |  |  |  | 1        |
|---|-----|----------------------------------------|------------------|--|--|--|--------|--|--|--|--|--|--|--|----------|
|   | 1.1 | 简单示例                                   | .                |  |  |  |        |  |  |  |  |  |  |  | 1        |
|   | 1.2 | 声明参与者                                  | .                |  |  |  |        |  |  |  |  |  |  |  | 1        |
|   | 1.3 | 在参与者中使用非字母符号                           |                  |  |  |  | .      |  |  |  |  |  |  |  | 3        |
|   | 1.4 | 给自己发消息                                 |                  |  |  |  | .      |  |  |  |  |  |  |  | 3        |
|   | 1.5 | 修改箭头样式                                 |                  |  |  |  | .      |  |  |  |  |  |  |  | 3        |
|   | 1.6 | 修改箭头颜色                                 |                  |  |  |  | .      |  |  |  |  |  |  |  | 4        |
|   | 1.7 | 对消息序列编号                                |                  |  |  |  | .      |  |  |  |  |  |  |  | 4        |
|   | 1.8 | Page Title, Header and Footer<br>分割示意图 |                  |  |  |  | .      |  |  |  |  |  |  |  | 6        |
|   | 1.9 | 1.10 组合消息                              | .                |  |  |  |        |  |  |  |  |  |  |  | 7        |
|   |     | 1.11 给消息添加注释                           | .                |  |  |  | .      |  |  |  |  |  |  |  | 8<br>9   |
|   |     | 1.12 其他的注释                             | .                |  |  |  |        |  |  |  |  |  |  |  | 10       |
|   |     | 1.13 改变备注框的形状                          |                  |  |  |  | .      |  |  |  |  |  |  |  | 10       |
|   |     | 1.14 Creole 和<br>HTML                  |                  |  |  |  | .      |  |  |  |  |  |  |  | 11       |
|   |     | 1.15 分隔符                               | .                |  |  |  |        |  |  |  |  |  |  |  | 12       |
|   |     | 1.16 引用<br>.                           |                  |  |  |  |        |  |  |  |  |  |  |  | 13       |
|   |     | 1.17 延迟<br>.                           |                  |  |  |  |        |  |  |  |  |  |  |  | 13       |
|   |     | 1.18 空间<br>.                           |                  |  |  |  |        |  |  |  |  |  |  |  | 14       |
|   |     | 1.19 生命线的激活与撤销                         |                  |  |  |  | .      |  |  |  |  |  |  |  | 15       |
|   |     | 1.20 Return                            |                  |  |  |  |        |  |  |  |  |  |  |  | 16       |
|   |     | 1.21 创建参与者                             | .                |  |  |  |        |  |  |  |  |  |  |  | 16       |
|   |     | 1.22 进入和发出消息                           |                  |  |  |  | .      |  |  |  |  |  |  |  | 17       |
|   |     | 1.23 构造类型和圈点                           |                  |  |  |  | .      |  |  |  |  |  |  |  | 18       |
|   |     | 1.24 更多标题信息                            |                  |  |  |  | .      |  |  |  |  |  |  |  | 19       |
|   |     | 1.25 包裹参与者                             | .                |  |  |  |        |  |  |  |  |  |  |  | 20       |
|   |     | 1.26 移除脚注                              | .                |  |  |  |        |  |  |  |  |  |  |  | 21       |
|   |     | 1.27 外观参数<br>1.28 填充区设置                | (skinparam)<br>. |  |  |  | .      |  |  |  |  |  |  |  | 21<br>23 |
|   |     |                                        |                  |  |  |  |        |  |  |  |  |  |  |  |          |
| 2 | 用例图 |                                        |                  |  |  |  |        |  |  |  |  |  |  |  | 25       |
|   |     |                                        |                  |  |  |  |        |  |  |  |  |  |  |  | 25       |
|   | 2.1 | 用例<br>.                                |                  |  |  |  |        |  |  |  |  |  |  |  | 25       |
|   | 2.2 | 角色<br>.                                |                  |  |  |  |        |  |  |  |  |  |  |  |          |
|   | 2.3 | 用例描述                                   | .                |  |  |  |        |  |  |  |  |  |  |  | 26       |
|   | 2.4 | 基础示例                                   | .                |  |  |  |        |  |  |  |  |  |  |  | 26       |
|   | 2.5 | 继承<br>.                                |                  |  |  |  |        |  |  |  |  |  |  |  | 27       |
|   | 2.6 | 使用注释                                   | .                |  |  |  |        |  |  |  |  |  |  |  | 27       |
|   | 2.7 | 构造类型                                   | .                |  |  |  |        |  |  |  |  |  |  |  | 28       |
|   | 2.8 | 改变箭头方向                                 |                  |  |  |  | .      |  |  |  |  |  |  |  | 29       |
|   | 2.9 | 分割图示                                   | .                |  |  |  |        |  |  |  |  |  |  |  | 30       |
|   |     | 2.10 从左向右方向                            |                  |  |  |  | .      |  |  |  |  |  |  |  | 30       |
|   |     | 2.11 显示参数                              | .                |  |  |  |        |  |  |  |  |  |  |  | 31       |
|   |     | 2.12 一个完整的例子                           |                  |  |  |  | .      |  |  |  |  |  |  |  | 32       |
| 3 | 类图  |                                        |                  |  |  |  |        |  |  |  |  |  |  |  | 33       |
|   | 3.1 | 类之间的关系                                 |                  |  |  |  | .      |  |  |  |  |  |  |  | 33       |
|   | 3.2 | 关系上的标识                                 |                  |  |  |  | .      |  |  |  |  |  |  |  | 34       |
|   | 3.3 | 添加方法                                   | .                |  |  |  |        |  |  |  |  |  |  |  | 35       |
|   | 3.4 | 定义可访问性                                 |                  |  |  |  | .      |  |  |  |  |  |  |  | 36       |
|   | 3.5 | 抽象与静态                                  | .                |  |  |  |        |  |  |  |  |  |  |  | 36       |
|   | 3.6 | 高级类体                                   | .                |  |  |  |        |  |  |  |  |  |  |  | 37       |
|   | 3.7 | 备注和模板                                  | .                |  |  |  |        |  |  |  |  |  |  |  | 38       |
|   | 3.8 | 更多注释                                   | .                |  |  |  |        |  |  |  |  |  |  |  | 38       |
|   | 3.9 | 链接的注释                                  | .                |  |  |  |        |  |  |  |  |  |  |  | 39       |
|   |     | 3.10 抽象类和接口                            |                  |  |  |  | .      |  |  |  |  |  |  |  | 40       |
|   |     | 3.11 使用非字母字符<br>3.12 隐藏属性、函数等          |                  |  |  |  | .<br>. |  |  |  |  |  |  |  | 41<br>41 |

|   |        | 3.13 隐藏类                      | .     |   |  |  |  |  |   |  |  |  |  |  | 42       |
|---|--------|-------------------------------|-------|---|--|--|--|--|---|--|--|--|--|--|----------|
|   |        | 3.14 泛型(generics)             |       | . |  |  |  |  |   |  |  |  |  |  | 43       |
|   |        | 3.15 指定标记(Spot)               |       |   |  |  |  |  | . |  |  |  |  |  | 43       |
|   | 3.16 包 | .                             |       |   |  |  |  |  |   |  |  |  |  |  | 43       |
|   |        | 3.17 包样式                      | .     |   |  |  |  |  |   |  |  |  |  |  | 44       |
|   |        | 3.18 命名空间(Namespaces)         |       |   |  |  |  |  | . |  |  |  |  |  | 45       |
|   |        | 3.19 自动创建命名空间                 |       | . |  |  |  |  |   |  |  |  |  |  | 46       |
|   |        | 3.20 棒棒糖接口                    | .     |   |  |  |  |  |   |  |  |  |  |  | 47       |
|   |        | 3.21 改变箭头方向                   |       |   |  |  |  |  |   |  |  |  |  |  |          |
|   |        |                               |       | . |  |  |  |  |   |  |  |  |  |  | 47       |
|   |        | 3.22 "关系"类                    | .     |   |  |  |  |  |   |  |  |  |  |  | 48       |
|   |        | 3.23 皮肤参数                     | .     |   |  |  |  |  |   |  |  |  |  |  | 49       |
|   |        | 3.24 Skinned Stereotypes      |       |   |  |  |  |  |   |  |  |  |  |  | 50       |
|   |        | 3.25 Color gradient           |       |   |  |  |  |  |   |  |  |  |  |  | 50       |
|   |        | 3.26 辅助布局                     | .     |   |  |  |  |  |   |  |  |  |  |  | 51       |
|   |        | 3.27 拆分大文件                    | .     |   |  |  |  |  |   |  |  |  |  |  | 52       |
|   |        |                               |       |   |  |  |  |  |   |  |  |  |  |  |          |
| 4 | 活动图    |                               |       |   |  |  |  |  |   |  |  |  |  |  | 54       |
|   | 4.1    | 简单活动                          | .     |   |  |  |  |  |   |  |  |  |  |  | 54       |
|   | 4.2    | 箭头上的标签                        |       | . |  |  |  |  |   |  |  |  |  |  | 54       |
|   | 4.3    | 改变箭头方向                        |       | . |  |  |  |  |   |  |  |  |  |  | 54       |
|   | 4.4    | 分支<br>.                       |       |   |  |  |  |  |   |  |  |  |  |  | 55       |
|   | 4.5    | 更多分支                          | .     |   |  |  |  |  |   |  |  |  |  |  | 56       |
|   | 4.6    | 同步<br>.                       |       |   |  |  |  |  |   |  |  |  |  |  | 57       |
|   | 4.7    | 长的活动描述                        |       | . |  |  |  |  |   |  |  |  |  |  | 58       |
|   | 4.8    | 注释<br>.                       |       |   |  |  |  |  |   |  |  |  |  |  | 58       |
|   |        | 分区                            |       |   |  |  |  |  |   |  |  |  |  |  |          |
|   | 4.9    | .                             |       |   |  |  |  |  |   |  |  |  |  |  | 59       |
|   |        | 4.10 显示参数                     | .     |   |  |  |  |  |   |  |  |  |  |  | 60       |
|   |        | 4.11 八边形活动                    | .     |   |  |  |  |  |   |  |  |  |  |  | 61       |
|   |        | 4.12 一个完整的例子                  |       | . |  |  |  |  |   |  |  |  |  |  | 61       |
|   |        |                               |       |   |  |  |  |  |   |  |  |  |  |  |          |
|   |        |                               |       |   |  |  |  |  |   |  |  |  |  |  |          |
| 5 | 活动图    | (新语法)                         |       |   |  |  |  |  |   |  |  |  |  |  | 64       |
|   | 5.1    | 简单活动图                         | .     |   |  |  |  |  |   |  |  |  |  |  | 64       |
|   | 5.2    | 开始/结束                         | .     |   |  |  |  |  |   |  |  |  |  |  | 64       |
|   | 5.3    | 条件语句                          | .     |   |  |  |  |  |   |  |  |  |  |  | 65       |
|   | 5.4    | 重复循环                          | .     |   |  |  |  |  |   |  |  |  |  |  | 66       |
|   | 5.5    | while 循环                      | .     |   |  |  |  |  |   |  |  |  |  |  | 66       |
|   | 5.6    | 并行处理                          | .     |   |  |  |  |  |   |  |  |  |  |  | 67       |
|   | 5.7    | 注释<br>.                       |       |   |  |  |  |  |   |  |  |  |  |  | 68       |
|   |        | 颜色                            |       |   |  |  |  |  |   |  |  |  |  |  |          |
|   | 5.8    | .<br>箭头                       |       |   |  |  |  |  |   |  |  |  |  |  | 68       |
|   | 5.9    | .                             |       |   |  |  |  |  |   |  |  |  |  |  | 69       |
|   |        | 5.10 连接器<br>(Connector)       |       |   |  |  |  |  |   |  |  |  |  |  | 70       |
|   |        | 5.11 组合<br>(grouping)         |       |   |  |  |  |  |   |  |  |  |  |  | 70       |
|   |        | 5.12 泳道<br>(Swimlanes)        |       |   |  |  |  |  |   |  |  |  |  |  | 71       |
|   |        | 5.13 分离<br>(detach)           | .     |   |  |  |  |  |   |  |  |  |  |  | 72       |
|   |        | 5.14 特殊领域语言                   | (SDL) |   |  |  |  |  |   |  |  |  |  |  | 73       |
|   |        | 5.15 一个完整的例子                  |       | . |  |  |  |  |   |  |  |  |  |  | 74       |
|   |        |                               |       |   |  |  |  |  |   |  |  |  |  |  |          |
| 6 | 组件图    |                               |       |   |  |  |  |  |   |  |  |  |  |  | 76       |
|   | 6.1    | 组件<br>.                       |       |   |  |  |  |  |   |  |  |  |  |  | 76       |
|   | 6.2    | 接口<br>.                       |       |   |  |  |  |  |   |  |  |  |  |  | 76       |
|   | 6.3    | 基础的示例                         | .     |   |  |  |  |  |   |  |  |  |  |  | 77       |
|   | 6.4    | 使用注释                          | .     |   |  |  |  |  |   |  |  |  |  |  | 77       |
|   | 6.5    | 组合组件                          | .     |   |  |  |  |  |   |  |  |  |  |  | 77       |
|   | 6.6    | 改变箭头方向                        |       | . |  |  |  |  |   |  |  |  |  |  | 79       |
|   | 6.7    | 使用<br>UML2 标记符                |       |   |  |  |  |  | . |  |  |  |  |  | 80       |
|   | 6.8    | 长描述                           | .     |   |  |  |  |  |   |  |  |  |  |  | 81       |
|   | 6.9    | 不同的颜色表示                       |       | . |  |  |  |  |   |  |  |  |  |  | 81       |
|   |        |                               |       |   |  |  |  |  |   |  |  |  |  |  |          |
|   |        | 6.10 在定型组件中使用精灵图<br>6.11 显示参数 | .     |   |  |  |  |  | . |  |  |  |  |  | 81<br>82 |

| 7 | 状态图     |                                         |  |       |  |  |  |  |  | 84  |
|---|---------|-----------------------------------------|--|-------|--|--|--|--|--|-----|
|   | 7.1     | 简单状态<br>.                               |  |       |  |  |  |  |  | 84  |
|   | 7.2     | Change state rendering                  |  | .     |  |  |  |  |  | 84  |
|   | 7.3     | 合成状态<br>.                               |  |       |  |  |  |  |  | 85  |
|   | 7.4     | 长名字<br>.                                |  |       |  |  |  |  |  | 86  |
|   | 7.5     | 并发状态<br>.                               |  |       |  |  |  |  |  | 87  |
|   | 7.6     | 箭头方向<br>.                               |  |       |  |  |  |  |  | 88  |
|   | 7.7     | 注释<br>.                                 |  |       |  |  |  |  |  | 89  |
|   | 7.8     | 更多注释<br>.                               |  |       |  |  |  |  |  | 90  |
|   | 7.9     | 显示参数<br>.                               |  |       |  |  |  |  |  | 90  |
|   |         |                                         |  |       |  |  |  |  |  |     |
| 8 | 对象图     |                                         |  |       |  |  |  |  |  | 92  |
|   | 8.1     | 对象的定义<br>.                              |  |       |  |  |  |  |  | 92  |
|   | 8.2     | 对象之间的关系<br>.                            |  |       |  |  |  |  |  | 92  |
|   | 8.3     | 添加属性<br>.                               |  |       |  |  |  |  |  | 92  |
|   | 8.4     | 类图中的通用特性<br>.                           |  |       |  |  |  |  |  | 93  |
| 9 | 时序图     |                                         |  |       |  |  |  |  |  | 94  |
|   | 9.1     | 声明参与者<br>.                              |  |       |  |  |  |  |  | 94  |
|   | 9.2     | 增加消息<br>.                               |  |       |  |  |  |  |  | 94  |
|   | 9.3     | 相对时间<br>.                               |  |       |  |  |  |  |  | 95  |
|   | 9.4     | Participant oriented                    |  |       |  |  |  |  |  | 96  |
|   | 9.5     | Setting scale                           |  |       |  |  |  |  |  | 96  |
|   | 9.6     | Initial state<br>.                      |  |       |  |  |  |  |  | 96  |
|   | 9.7     | Intricated state                        |  |       |  |  |  |  |  | 97  |
|   | 9.8     | Hidden state                            |  |       |  |  |  |  |  | 98  |
|   | 9.9     | Adding constraint                       |  |       |  |  |  |  |  | 98  |
|   |         | 9.10 Adding texts                       |  |       |  |  |  |  |  | 99  |
|   |         |                                         |  |       |  |  |  |  |  |     |
|   |         |                                         |  |       |  |  |  |  |  |     |
|   |         | 10 Gantt Diagram                        |  |       |  |  |  |  |  | 100 |
|   |         | 10.1 Declaring tasks<br>. 100           |  |       |  |  |  |  |  |     |
|   |         | 10.2 Adding constraints<br>. 100        |  |       |  |  |  |  |  |     |
|   |         | 10.3 Short names 100                    |  |       |  |  |  |  |  |     |
|   |         | 10.4 Customize colors<br>. 101          |  |       |  |  |  |  |  |     |
|   |         | 10.5 Milestone<br>. 101                 |  |       |  |  |  |  |  |     |
|   |         | 10.6 Calendar 101                       |  |       |  |  |  |  |  |     |
|   |         | 10.7 Close day<br>. 101                 |  |       |  |  |  |  |  |     |
|   |         | 10.8 Simplified task succession         |  | . 102 |  |  |  |  |  |     |
|   |         | 10.9 Separator<br>. 102                 |  |       |  |  |  |  |  |     |
|   |         | 10.10Working with resources 102         |  |       |  |  |  |  |  |     |
|   |         | 10.11Complex example 103                |  |       |  |  |  |  |  |     |
|   |         |                                         |  |       |  |  |  |  |  |     |
|   |         | 11 MindMap                              |  |       |  |  |  |  |  | 104 |
|   |         | 11.1 OrgMode syntax<br>. 104            |  |       |  |  |  |  |  |     |
|   |         | 11.2 Removing box 104                   |  |       |  |  |  |  |  |     |
|   |         | 11.3 Arithmetic notation 105            |  |       |  |  |  |  |  |     |
|   |         | 11.4 Markdown syntax 105                |  |       |  |  |  |  |  |     |
|   |         | 11.5 Changing diagram direction         |  | . 106 |  |  |  |  |  |     |
|   |         | 11.6 Complete example<br>. 106          |  |       |  |  |  |  |  |     |
|   |         | 12 Work Breakdown Structure             |  |       |  |  |  |  |  | 108 |
|   |         | 12.1 OrgMode syntax<br>. 108            |  |       |  |  |  |  |  |     |
|   |         | 12.2 Change direction<br>. 108          |  |       |  |  |  |  |  |     |
|   |         | 12.3 Arithmetic notation 109            |  |       |  |  |  |  |  |     |
|   |         |                                         |  |       |  |  |  |  |  |     |
|   | 13 = 简介 | =                                       |  |       |  |  |  |  |  | 111 |
|   |         | 13.1 独立图<br>.<br>13.2 这是如何工作的?<br>. 112 |  |       |  |  |  |  |  | 111 |

| 14 通用命令                                                                   | 113 |
|---------------------------------------------------------------------------|-----|
|                                                                           |     |
| 14.1 注释<br>. 113                                                          |     |
| 14.2 Footer and header 113                                                |     |
| 14.3 缩放<br>. 113                                                          |     |
| 14.4 标题<br>. 114                                                          |     |
| 14.5 图片标题                                                                 |     |
| . 115                                                                     |     |
| 14.6 图例说明<br>. 115                                                        |     |
|                                                                           |     |
| 15 Salt                                                                   | 117 |
| 15.1 基本部件<br>. 117                                                        |     |
| 15.2 使用表格<br>. 117                                                        |     |
|                                                                           |     |
| 15.3 Group box 118                                                        |     |
| 15.4 使用分隔符<br>. 118                                                       |     |
| 15.5 树形外挂<br>. 119                                                        |     |
| 15.6 Enclosing brackets<br>. 119                                          |     |
|                                                                           |     |
| 15.7 添加选项卡<br>. 120                                                       |     |
| 15.8 使用菜单<br>. 120                                                        |     |
| 15.9 高级表格<br>. 121                                                        |     |
| 15.10OpenIconic<br>. 122                                                  |     |
| 15.11 Include Salt<br>. 122                                               |     |
|                                                                           |     |
| 15.12Scroll Bars<br>. 125                                                 |     |
|                                                                           |     |
| 16 Creole                                                                 | 127 |
| 16.1 Emphasized text 127                                                  |     |
| 16.2 List<br>. 127                                                        |     |
| 16.3 Escape character<br>. 128                                            |     |
|                                                                           |     |
| 16.4 Horizontal lines 128                                                 |     |
| 16.5 Headings<br>. 129                                                    |     |
| 16.6 Legacy HTML<br>. 129                                                 |     |
| 16.7 Table<br>. 130                                                       |     |
| 16.8 Tree<br>. 131                                                        |     |
|                                                                           |     |
| 16.9 Special characters 131                                               |     |
| 16.10OpenIconic<br>. 131                                                  |     |
|                                                                           |     |
| 17 Defining and using sprites                                             | 133 |
| 17.1 Encoding Sprite 134                                                  |     |
| 17.2 Importing Sprite 134                                                 |     |
|                                                                           |     |
| 17.3 Examples<br>. 134                                                    |     |
|                                                                           |     |
| 18 Skinparam 命令                                                           | 136 |
| 18.1 使用<br>. 136                                                          |     |
| 18.2 内嵌<br>. 136                                                          |     |
| 18.3 黑白<br>(Black and White) 136                                          |     |
|                                                                           |     |
| 18.4 颜色翻转<br>(Reverse colors)<br>. 137                                    |     |
| 18.5 颜色<br>(Colors)<br>. 138                                              |     |
| 18.6 字体颜色、名称、大小<br>(Font color, name and size)<br>. 139                   |     |
| 18.7 文本对齐<br>(Text Alignment)<br>. 139                                    |     |
| 18.8 Examples<br>. 140                                                    |     |
|                                                                           |     |
| 18.9 所有<br>skinparam 的参数列表<br>(List of all skinparam parameters)<br>. 143 |     |
|                                                                           |     |
| 19 Preprocessing                                                          | 147 |
| 19.1 Migration notes 147                                                  |     |
| 19.2 Variable definition<br>. 147                                         |     |
|                                                                           |     |
| 19.3 Conditions 147                                                       |     |
| 19.4 Void function<br>. 148                                               |     |
| 19.5 Return function<br>. 149                                             |     |
| 19.6 Default argument value 150                                           |     |
| 19.7 Unquoted function<br>. 150                                           |     |
| 19.8 Including files or URL<br>. 151                                      |     |
|                                                                           |     |

*CONTENTS CONTENTS*

14.2 Footer and header . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113

| 19.9 Including Subpart 152                 |     |
|--------------------------------------------|-----|
| 19.10Builtin functions<br>. 152            |     |
| 19.11Logging 153                           |     |
| 19.12Memory dump<br>. 153                  |     |
| 19.13Assertion<br>. 154                    |     |
| 19.14Building custom library 154           |     |
| 19.15Search path<br>. 155                  |     |
| 19.16Argument concatenation<br>. 155       |     |
| 19.17Dynamic function invocation 155       |     |
| 20 Unicode                                 | 157 |
| 20.1 Examples<br>. 157                     |     |
| 20.2 Charset<br>. 159                      |     |
| 21 Standard Library                        | 160 |
| 21.1 AWS library 160                       |     |
| 21.2 Azure library<br>. 160                |     |
| 21.3 Cloud Insight<br>. 161                |     |
| 21.4 Devicons and Font Awesome library 162 |     |
| 21.5 Google Material Icons<br>. 163        |     |
| 21.6 Office<br>. 164                       |     |
| 21.7 ArchiMate 166                         |     |
| 21.8 Miscellaneous 167                     |     |

*CONTENTS CONTENTS*

19.11Logging . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 153