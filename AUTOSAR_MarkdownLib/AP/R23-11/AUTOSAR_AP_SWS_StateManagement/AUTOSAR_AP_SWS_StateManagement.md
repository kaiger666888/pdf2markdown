**Document Title** Specification of State

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 908

Management

**Document Change History**

5

1 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

• Add Update and Configuration

StateMachine approach

StateMachine approach

Interface by C++ API

• Harmonized error codes for UpdateRequest interface

• Fixed wrong description in UpdateRequest interface

approach

approach

Management support to StateMachine

• Add Network Management support to

• Add Controller/Agent StateMachine

• Add UpdateAllowed service interface

• Extend StartStartMachine feature of

• Replace Network Management service

• Introduction of StateMachine design

• Removed LastResetCause Interface

• Updated method name in Interface towards Update And Configuration

• Added new error codes in Interface towards Update And Configuration

• Fixed error handling in Interface towards Update And Configuration Management

• Removed timeout supervision for update

LastResetCause in Interface towards

• Added references from chapter 7 to

Configuration Management updated

• Introduced Diagnostic Reset based on

• Interface towards Platform Health

• Error reactions for supervised entity failures moved to State Management

• Introduced PowerModes based on

• RequestState and ReleaseRequest

• Interface with ExecutionManagement

• RequestState and ReleaseRequest kept

• Changed Document Status from Final to

• Removed items regarding

Diagnostic Management

• Interface towards Update And

• Interface towards Diagnostic Management updated

Communication Groups

Management updated

Communication Groups

changed to StateClient

interface removed

deprecated

published

5

2 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

Management

Management

session

chapter 9

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

• RequestState and ReleaseRequest are

• State Managements internal states can now be influenced by "Trigger" and are

distributed by "Notifier" fields

• Removed components

now deprecated

• Initial release

4

3 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

AUTOSAR Release Management

AUTOSAR Release Management

2019-03-29 19-03

2018-10-31 18-10

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Further applicable specification](#page-11-0) 12

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other Functional Clusters](#page-13-0) 14

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-19-0) 20

[7.1 State Management Responsibilities](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [7.1.1 Machine State](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.1.1 Startup](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.1.2 Shutdown](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.1.3 Restart](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.2 Function Group State](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.3 State Management Architecture](#page-26-0) . . . . . . . . . . . . . . . . 27 [7.2 State Management and Adaptive \(Platform\) Applications](#page-27-0) . . . . . . . . 28 [7.2.1 Interaction between the SM and Adaptive Applications](#page-27-1) . . . . 28 [7.2.2 Synchronization across multiple Adaptive Applications](#page-29-0) . . . . 30 [7.2.2.1 PowerModes for Adaptive \(Platform\) Applications](#page-31-0) . . 32 [7.2.2.2 Diagnostic Reset for Adaptive \(Platform\) Applications](#page-32-0) 33

[7.3 Interaction with Platform Health Management](#page-32-1) . . . . . . . . . . . . . . 33 [7.4 Interaction with Diagnostic Management](#page-33-0) . . . . . . . . . . . . . . . . . 34 [7.5 Interaction with Update and Configuration Management](#page-34-0) . . . . . . . . 35 [7.6 Interaction with Network Management](#page-37-0) . . . . . . . . . . . . . . . . . . 38 [7.7 Interaction with Execution Management](#page-38-0) . . . . . . . . . . . . . . . . . 39 [7.8 State Management in a virtualized/hierarchical environment](#page-40-0) . . . . . . 41 [7.9 StateManagement lifecyle](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.9.1 Startup](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.9.2 Shutdown](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.9.3 Restart](#page-41-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.10 Configuration](#page-41-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.11 StateManagement StateMachine](#page-41-5) . . . . . . . . . . . . . . . . . . . . . 42 [7.11.1 StateMachine introduction](#page-41-6) . . . . . . . . . . . . . . . . . . . 42 [7.11.2 Controlling application for StateMachine States](#page-43-0) . . . . . . . . 44

5 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12

[4.1 Known limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 Provided Interfaces](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Required Interfaces](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[1.1 Interaction with AUTOSAR Runtime for Adaptive](#page-7-1) . . . . . . . . . . . . 8

**Contents**

[7.11.3 StateMachine design considerations](#page-46-0) . . . . . . . . . . . . . . 47 [7.11.4 StateMachine general conditions](#page-48-0) . . . . . . . . . . . . . . . . 49 [7.11.5 StateMachine state changes](#page-49-0) . . . . . . . . . . . . . . . . . . 50 [7.11.6 StateMachine ActionLists](#page-52-0) . . . . . . . . . . . . . . . . . . . . 53 [7.11.7 StateMachine ActionListItems](#page-52-1) . . . . . . . . . . . . . . . . . 53 [7.11.8 Controlling multiple StateMachine Instances](#page-55-0) . . . . . . . . . 56 [7.11.9 ActionListItem Sleep](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . 58 [7.11.10 ActionListItem SetNetworkHandle](#page-58-0) . . . . . . . . . . . . . . . 59 [7.11.11 StateMachine State notification](#page-59-0) . . . . . . . . . . . . . . . . . 60

[7.11.12 StateMachine support for Update and Configuration Man-](#page-60-0)

[8 API specification](#page-68-0) 69

[9 Service Interfaces](#page-69-0) 70

[9.1 Type definitions](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [9.1.1 Data types for Update And Configuration Management inter-](#page-69-2)

[9.4 Application Errors](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [9.4.1 StateManagement Error Domain](#page-79-1) . . . . . . . . . . . . . . . . 80

[A Interfunctional Cluster Interfaces](#page-80-0) 81

[B Not applicable requirements](#page-81-0) 82

[C Mentioned Manifest Elements](#page-82-0) 83

[D History of Constraints and Specification Items](#page-92-0) 93

6 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[to AUTOSAR Release R23-11](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . 93 [D.1.1 Added Specification Items in R23-11](#page-92-2) . . . . . . . . . . . . . . 93 [D.1.2 Changed Specification Items in R23-11](#page-93-0) . . . . . . . . . . . . 94 [D.1.3 Deleted Specification Items in R23-11](#page-94-0) . . . . . . . . . . . . . 95 [D.1.4 Added Constraints in R23-11](#page-94-1) . . . . . . . . . . . . . . . . . . 95 [D.1.5 Changed Constraints in R23-11](#page-94-2) . . . . . . . . . . . . . . . . 95

[D.1 Constraint and Specification Item History of this document according](#page-92-1)

[9.1.2 Data types for StateMachine interaction](#page-69-3) . . . . . . . . . . . . 70 [9.1.3 Data types for UpdateAllowed service interface](#page-70-0) . . . . . . . . 71 [9.2 Provided Service Interfaces](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 [9.2.1 State Management TriggerIn](#page-71-1) . . . . . . . . . . . . . . . . . . 72 [9.2.2 State Management TriggerOut](#page-72-0) . . . . . . . . . . . . . . . . . 73 [9.2.3 State Management TriggerInOut](#page-73-0) . . . . . . . . . . . . . . . . 74 [9.2.4 UpdateRequest](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . 75 [9.2.5 StateMachine service](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . 77 [9.2.6 StateMachine UpdateAllowed service](#page-77-0) . . . . . . . . . . . . . 78 [9.3 Required Service Interfaces](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . 79 [9.3.1 Network Management](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . 79 [9.3.1.1 NetworkManagement NetworkState](#page-78-2) . . . . . . . . . 79

[agement](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61

[action](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70

[D.1.6 Deleted Constraints in R23-11](#page-95-0) . . . . . . . . . . . . . . . . . 96

[to AUTOSAR Release R22-11](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . 96 [D.2.1 Added Specification Items in R22-11](#page-95-2) . . . . . . . . . . . . . . 96 [D.2.2 Changed Specification Items in R22-11](#page-96-0) . . . . . . . . . . . . 97 [D.2.3 Deleted Specification Items in R22-11](#page-96-1) . . . . . . . . . . . . . 97 [D.2.4 Added Constraints in R22-11](#page-97-0) . . . . . . . . . . . . . . . . . . 98 [D.2.5 Changed Constraints in R22-11](#page-97-1) . . . . . . . . . . . . . . . . 98 [D.2.6 Deleted Constraints in R22-11](#page-97-2) . . . . . . . . . . . . . . . . . 98

[to AUTOSAR Release R21-11](#page-97-3) . . . . . . . . . . . . . . . . . . . . . . . 98 [D.3.1 Added Specification Items "in R21-11"](#page-97-4) . . . . . . . . . . . . . 98 [D.3.2 Changed Specification Items "in R21-11"](#page-99-0) . . . . . . . . . . . 100 [D.3.3 Deleted Specification Items "in R21-11"](#page-99-1) . . . . . . . . . . . . 100 [D.3.4 Added Constraints "in R21-11"](#page-99-2) . . . . . . . . . . . . . . . . . 100 [D.3.5 Changed Constraints "in R21-11"](#page-99-3) . . . . . . . . . . . . . . . 100 [D.3.6 Deleted Constraints "in R21-11"](#page-99-4) . . . . . . . . . . . . . . . . 100

[to AUTOSAR Release R20-11](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . 101 [D.4.1 Added Specification Items in R20-11](#page-100-1) . . . . . . . . . . . . . . 101 [D.4.2 Changed Specification Items in R20-11](#page-101-0) . . . . . . . . . . . . 102 [D.4.3 Deleted Specification Items in R20-11](#page-101-1) . . . . . . . . . . . . . 102 [D.4.4 Added Constraints in R20-11](#page-101-2) . . . . . . . . . . . . . . . . . . 102 [D.4.5 Changed Constraints in R20-11](#page-101-3) . . . . . . . . . . . . . . . . 102 [D.4.6 Deleted Constraints in R20-11](#page-101-4) . . . . . . . . . . . . . . . . . 102

[to AUTOSAR Release R19-11](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . 103 [D.5.1 Added Specification Items in 19-11](#page-102-1) . . . . . . . . . . . . . . 103 [D.5.2 Changed Specification Items in 19-11](#page-102-2) . . . . . . . . . . . . . 103 [D.5.3 Deleted Specification Items in 19-11](#page-102-3) . . . . . . . . . . . . . . 103 [D.5.4 Added Constraints in 19-11](#page-102-4) . . . . . . . . . . . . . . . . . . . 103 [D.5.5 Changed Constraints in 19-11](#page-102-5) . . . . . . . . . . . . . . . . . 103 [D.5.6 Deleted Constraints in 19-11](#page-102-6) . . . . . . . . . . . . . . . . . . 103

[to AUTOSAR Release R19-03](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . 104 [D.6.1 Added Specification Items in 19-03](#page-103-1) . . . . . . . . . . . . . . 104 [D.6.2 Changed Specification Items in 19-03](#page-103-2) . . . . . . . . . . . . . 104 [D.6.3 Deleted Specification Items in 19-03](#page-103-3) . . . . . . . . . . . . . . 104 [D.6.4 Added Constraints in 19-03](#page-104-0) . . . . . . . . . . . . . . . . . . . 105 [D.6.5 Changed Constraints in 19-03](#page-104-1) . . . . . . . . . . . . . . . . . 105 [D.6.6 Deleted Constraints in 19-03](#page-104-2) . . . . . . . . . . . . . . . . . . 105

[D.2 Constraint and Specification Item History of this document according](#page-95-1)

[D.3 Constraint and Specification Item History of this document according](#page-97-3)

[D.4 Constraint and Specification Item History of this document according](#page-100-0)

[D.5 Constraint and Specification Item History of this document according](#page-102-0)

[D.6 Constraint and Specification Item History of this document according](#page-103-0)

7 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-7-0"></span>**1 Introduction and functional overview**

cluster within the [Adaptive Platform Services](#page-10-0).

[workHandle](#page-8-2)) of [Network Management](#page-8-3).

[Network Managements](#page-8-3) State.

configured to have write permissions).

[AUTOSAR Adaptive Platform](#page-10-1).

[Foundation](#page-10-4)

[Platform](#page-10-1) [Application](#page-10-2) or [Adaptive Application](#page-10-3).

This document is the software specification of the [State Management](#page-8-1) functional

[State Management](#page-8-1) is responsible for determination the state of any of its internal statemachines, based on information received from other [AUTOSAR Adaptive](#page-10-1)

[State Management](#page-8-1) controls state of (partial networks using provided fields ([Net-](#page-8-2)

[State Management](#page-8-1) interacts with the [Execution Management](#page-8-4) to request [Func](#page-8-5)[tion Groups](#page-8-5) and the [Machine State](#page-8-6) to enter specific states that are determined by project requirements. [Function Group States](#page-8-7) might additionally depend on

[State Management](#page-8-1) provides access to its internal state via ara::com services. A particular service implements one of standardized service interfaces. The service interfaces have fields for getting current state (field "Notifier" (see section [9.2.2\)](#page-72-0) ) and requesting new state (field "Trigger" (see section [9.2.1\)](#page-71-1)). [AUTOSAR Adaptive](#page-10-1) [Platform](#page-10-1) [Applications](#page-10-2) or [Adaptive Applications](#page-10-3) can use the fields for reacting on the system state changes or for influencing the system state(when they are

Chapter [7](#page-19-0) describes how [State Management](#page-8-1) concepts are realized within the

The set of programming interfaces to the [Adaptive Applications](#page-10-3) is called AUTOSAR Runtime for Adaptive (ARA). APIs accessed by [State Management](#page-8-1) using the interfunctional cluster API is described in Appendix [A](#page-80-0) which is not part of ARA.

The Adaptive AUTOSAR Services are provided via mechanisms provided by the [Communication Management](#page-8-8) functional cluster [\[1\]](#page-11-2) of the [Adaptive Platform](#page-10-4)

8 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-7-1"></span>**1.1 Interaction with AUTOSAR Runtime for Adaptive**

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Terms: Description:**

<span id="page-8-8"></span>Communication Management

<span id="page-8-13"></span>Update And Configuration Man-

[\[1\]](#page-11-2)

agement [\[7\]](#page-11-8)

The glossary below includes acronyms and abbreviations relevant to the [State Man-](#page-8-1)

<span id="page-8-1"></span>State Management The element defining modes of operation for [AUTOSAR Adap-](#page-10-1)

<span id="page-8-4"></span>Execution Management [\[3\]](#page-11-4) The element of the [AUTOSAR Adaptive Platform](#page-10-1) responsi-

<span id="page-8-11"></span>Platform Health Management [\[4\]](#page-11-5) A [Functional Cluster](#page-10-5) within the [Adaptive Platform](#page-10-4)

<span id="page-8-3"></span>Network Management [\[5\]](#page-11-6) A [Functional Cluster](#page-10-5) within the [Adaptive Platform](#page-10-0)

<span id="page-8-12"></span>Diagnostic Management [\[6\]](#page-11-7) A [Functional Cluster](#page-10-5) within the [Adaptive Platform](#page-10-0)

<span id="page-8-2"></span>Network Handle Network Handles are provided by [Network Management](#page-8-3). A

<span id="page-8-5"></span>Function Group A [Function Group](#page-8-5) is a set of coherent [Modelled Pro-](#page-8-10)

<span id="page-8-7"></span>Function Group State The element of [State Management](#page-8-1) that characterizes the cur-

<span id="page-8-6"></span>[Machine Manifest](#page-9-0) [\[8\]](#page-11-9). Machine State The state of [Function Group](#page-8-5) "MachineFG" with some pre-

[cation](#page-10-3).

<span id="page-8-14"></span>Execution Manifest [Manifest](#page-10-8) file to configure execution of an [Adaptive Appli-](#page-10-3)

9 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-8-9"></span>process A [process](#page-8-9) refers to the OS concept of a running process.

<span id="page-8-10"></span>[Modelled Process](#page-8-10). Modelled Process A [Modelled Process](#page-8-10) is an instance of an [Executable](#page-10-6) to

are active on the platform at any given time.

[tive Platform](#page-10-1) and [Adaptive Applications](#page-10-3).

[Services](#page-10-0). Part of [Communication Management](#page-8-8).

handle represents a set of (partial) networks.

to refer to the OS concept of a running process.

[Modelled Processes](#page-8-10)) are started or terminated.

control [processes](#page-8-9) of user level [Applications](#page-10-2).

defined states (Startup/Shutdown/Restart).

[Group State](#page-8-7) (but at exactly one [Function Group](#page-8-5)).

[tive Platform](#page-10-1). It allows flexible definition of functions which

ble for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-10-1)

A [Functional Cluster](#page-10-5) within the [Adaptive Platform](#page-10-4)

A [Functional Cluster](#page-10-5) within the [Adaptive Platform](#page-10-0)

**Attention:** [process](#page-8-9) is **not equal** to [Modelled Process](#page-8-10) (see below). Hence each [Modelled Process](#page-8-10) has at some time a related (OS) process but a process may not always have a related

be executed on a [Machine](#page-10-7) and has a 1:1 association with the ARXML/Meta-Model element [Modelled Process](#page-8-10). This document also uses the term process (without the "modelled" prefix)

[cesses](#page-8-10) which need to be controlled consistently. Depending on the state of the [Function Group](#page-8-5), [processes](#page-8-9) (related to the

[Modelled Processes](#page-8-10) can belong to more than one [Function](#page-8-7)

"MachineFG" is a [Function Group](#page-8-5) with a predefined name, which is mainly used to control [Machine](#page-10-7) lifecycle and [pro](#page-8-9)[cesses](#page-8-9) of platform level [Applications](#page-10-2). Other [Function](#page-8-5) [Groups](#page-8-5) are sort of general purpose tools used (for example) to

rent status of a set of (functionally coherent) user-level [Appli](#page-10-2)[cations](#page-10-2). The set of [Function Groups](#page-8-5) and their [Function](#page-8-7) [Group States](#page-8-7) is machine specific and are configured in the

[agement](#page-8-1) module that are not included in the AUTOSAR glossary[\[2\]](#page-11-3).

[Foundation](#page-10-4)

[Foundation](#page-10-4)

[Services](#page-10-0)

[Services](#page-10-0)

[ifest](#page-9-0) holds all configuration information which cannot be as-

[chine States](#page-9-1).[StateMachine](#page-9-2) is modeled as a [ModeDecla-](#page-84-0)

[List](#page-9-3). [StateMachine State](#page-9-1) is represented by meta-class

ically entered, when a [StateMachine](#page-9-2) starts/ is instantiated.

ically entered, when a [StateMachine](#page-9-2) stops/ is destroyed.

[StateMachine](#page-9-2). Contains an arbitrary number of [ActionLis](#page-9-4)[tItems](#page-9-4). Entity is represented by meta-class [StateManage-](#page-88-0)

[StateMachine State](#page-9-1) is entered. Entity is represented by

on current [StateMachine State](#page-9-1) and on value passed via

[Health Management](#page-8-11) or [Execution Management](#page-8-4) to inform [StateMachine](#page-9-2) about a problem in a [Function Group](#page-8-5). Notifi-

ErrorEvent value passed in [StateMachine error notifi-](#page-9-5)

information from the system to request [StateMachine State](#page-9-1) changes from a [StateMachine](#page-9-2) via [StateMachineService](#page-76-1)

notification from [Platform Health Management](#page-8-11) or [Execu](#page-8-4)[tion Management](#page-8-4). Flag is reset, when all Actions to recover

Exists only once in an Adaptive machine (when [StateMachine](#page-9-2) is configured). The Controller is the main [StateMachine](#page-9-2) which

tional [StateMachines](#page-9-2) (beside [Controller](#page-9-6)). Life-cycle of [Agents](#page-9-7) is managed by [Controller](#page-9-6). Caring about set of

cation will lead to a change in [StateMachine State](#page-9-1).

signed to a specific [Executable](#page-10-6) or [process](#page-8-9).

<span id="page-9-0"></span>Machine Manifest [Manifest](#page-10-8) file to configure a [Machine](#page-10-7). The [Machine Man-](#page-9-0)

<span id="page-9-2"></span>StateMachine Identifiable entity which consists of at least two [StateMa-](#page-9-1)

<span id="page-9-8"></span>Initial State [StateMachine State](#page-9-1) of a [StateMachine](#page-9-2), which is automat-

<span id="page-9-9"></span>Final State [StateMachine State](#page-9-1) of a [StateMachine](#page-9-2), which is automat-

<span id="page-9-3"></span>ActionList Entity which references a [StateMachine State](#page-9-1) of a

<span id="page-9-4"></span>ActionListItem Item of an [ActionList](#page-9-3). Items will be executed when a

<span id="page-9-11"></span>TransitionRequestTable Table which defines next [StateMachine State](#page-9-1), depending

<span id="page-9-5"></span>StateMachine error notification Notification towards a [StateMachine](#page-9-2) triggered by [Platform](#page-8-11)

<span id="page-9-12"></span>ErrorRecoveryTable Table which defines next [StateMachine State](#page-9-1), depending on

<span id="page-9-10"></span>SMControlApplication Project-specific [Adaptive Application](#page-10-3)(s) which evaluates

<span id="page-9-13"></span>ErrorRecoveryOngoing [StateMachine](#page-9-2) internal flag, which is set, when it receives error

<span id="page-9-6"></span>Controller [StateMachine](#page-9-2) with the role Controller (also known as Master).

<span id="page-9-7"></span>Agent [StateMachine](#page-9-2) with the role Agent (also known as Slave). Op-

10 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[Function Groups](#page-8-5).

from this situation are successfully done.

is responsible for the machine life-cycle.

[cation](#page-9-5).

interface.

[StateMachineService](#page-76-1) interface.

meta-class [StateManagementActionItem](#page-87-0)

<span id="page-9-1"></span>[rationGroupPrototype](#page-84-0) StateMachine State State of a [StateMachine](#page-9-2), which is referenced by an [Action-](#page-9-3)

[ModeDeclaration](#page-84-1)

[mentActionList](#page-88-0)

**Table 2.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[2\]](#page-11-3) AUTOSAR Glossary or [\[8\]](#page-11-9) TPS Manifest Specification – they are repeated here for

**Table 2.2: Glossary-defined Technical Terms**

11 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

tracing purposes.

**Term Description**

<span id="page-10-11"></span><span id="page-10-10"></span><span id="page-10-9"></span><span id="page-10-6"></span><span id="page-10-5"></span>Identity and Access Manage-

<span id="page-10-8"></span><span id="page-10-4"></span><span id="page-10-3"></span><span id="page-10-2"></span><span id="page-10-1"></span><span id="page-10-0"></span>Adaptive Application see [\[2\]](#page-11-3) AUTOSAR Glossary Application see [\[2\]](#page-11-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-11-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-11-3) AUTOSAR Glossary Adaptive Platform Services see [\[2\]](#page-11-3) AUTOSAR Glossary Manifest see [\[2\]](#page-11-3) AUTOSAR Glossary Executable see [\[2\]](#page-11-3) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-11-3) AUTOSAR Glossary Software Cluster see [\[2\]](#page-11-3) AUTOSAR Glossary Diagnostic Address see [\[2\]](#page-11-3) AUTOSAR Glossary

<span id="page-10-7"></span>ment see [\[2\]](#page-11-3) AUTOSAR Glossary Machine see [\[2\]](#page-11-3) AUTOSAR Glossary Service see [\[2\]](#page-11-3) AUTOSAR Glossary Service Interface see [\[2\]](#page-11-3) AUTOSAR Glossary Service Discovery see [\[2\]](#page-11-3) AUTOSAR Glossary

<span id="page-11-0"></span>**3 Further applicable specification**

<span id="page-11-2"></span>[1] Specification of Communication Management

AUTOSAR\_AP\_SWS\_ExecutionManagement

AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-11-8"></span>[7] Specification of Update and Configuration Management

<span id="page-11-10"></span>[9] Explanation of Adaptive Platform Software Architecture

AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

12 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-11-5"></span>[4] Specification of Platform Health Management

AUTOSAR\_AP\_SWS\_NetworkManagement

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR\_AP\_RS\_StateManagement

<span id="page-11-11"></span>[10] Requirements of State Management

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-4"></span>[3] Specification of Execution Management

<span id="page-11-6"></span>[5] Specification of Network Management

AUTOSAR\_AP\_SWS\_Diagnostics

<span id="page-11-7"></span>[6] Specification of Diagnostics

<span id="page-11-9"></span>[8] Specification of Manifest

AUTOSAR\_AP\_SWS\_CommunicationManagement

[ment](#page-8-1) are:

<span id="page-11-3"></span>[2] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

The main documents that serve as input for the specification of the [State Manage-](#page-8-1)

<span id="page-12-0"></span>**4 Constraints and assumptions**

cussed with [Diagnostic Management](#page-8-12).

back this feature in upcoming release.

<span id="page-12-2"></span>**4.2 Applicability to car domains**

This section lists known limitations of [State Management](#page-8-1) and their relation to this release of the [AUTOSAR Adaptive Platform](#page-10-1) with the intent to provide an indication how [State Management](#page-8-1) within the context of the [AUTOSAR Adaptive Platform](#page-10-1)

The following functionality is mentioned within this document but is not (fully) specified

• Section [7.2](#page-27-0) This document will show the basic principles of the intended functionality of [State Management](#page-8-1). To enable [State Management](#page-8-1) to be portable, in future versions of this document standardized fields and values shall be intro-

• Section [7.4](#page-33-0) Communication Control for Diagnostic reasons this is not yet dis-

• Section [7.11](#page-41-5) The introduced [StateMachine](#page-9-2) feature does not yet cover how the DiagnosticReset requests from [Diagnostic Management](#page-8-12) will be handled. This fact will be improved in R24-11 when the [StateMachine](#page-9-2) approach is sta-

• Section [7.2.2](#page-29-0) is referencing the feature CommunicationGroups, which is removed from AP-SWS-CommunicationManagement with R23-11 release. Up to now no replacement is available. The section is kept intentionally to remember to bring

If a superior [State Management](#page-8-1) instance to the one from the ECU is available in a hierarchical car context, the [State Management](#page-8-1) of the ECU shall also evaluate events generated by the superior instance of [State Management](#page-8-1). Section [7.8](#page-40-0) will

13 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-12-1"></span>**4.1 Known limitations**

will evolve in future releases.

in this release:

duced.

bilized.

give further details.

«aapPortInterface,aapAPI» RecoveryAction

«aapProvidedPort»

This interface is used to interact with State Management

of the Adaptive Platform during an update.

«use»

«aapFunctionalCluster» Platform Health Management

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

daemon-based

<span id="page-13-0"></span>**5 Dependencies to other Functional Clusters**

[Interfaces"](#page-14-0) lists the interfaces required by State Management.

provided in [\[9\]](#page-11-10).

form.

<span id="page-13-1"></span>**5.1 Provided Interfaces**

«aapFunctionalClust... Diagnostic Management daemon-based

«aapPortInterface,aapAPI» EcuResetRequest + EnableRapidShutdown() + ExecuteReset() + Offer() + RequestReset() + StopOffer()

«use» «aapRequiredPort»

<span id="page-13-2"></span>daemon-based

UpdateRequest Update and Configuration

<span id="page-13-3"></span>*Interface Functional Cluster Purpose*

Management

This chapter provides an overview of the dependencies to other Functional Clusters in the AUTOSAR Adaptive Platform. Section [5.1](#page-13-1) ["Provided Interfaces"](#page-13-1) lists the interfaces provided by State Management to other Functional Clusters. Section [5.2](#page-14-0) ["Required](#page-14-0)

A detailed technical architecture documentation of the AUTOSAR Adaptive Platform is

«aapFunctionalCluster» State Management

**Figure 5.1: Interfaces provided by State Management to other Functional Clusters**

Figure [5.1](#page-13-2) shows interfaces provided by State Management to other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-13-3) [5.1](#page-13-3) provides a complete list of interfaces provided to other Functional Clusters within the AUTOSAR Adaptive Plat-

EcuResetRequest Diagnostic Management This interface is used to handle reset requests.

RecoveryAction Platform Health Management Platform Health Management uses this interface to

**Table 5.1: Interfaces provided to other Functional Clusters**

14 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

trigger failure recovery.

«aapProvidedPort»

«aapAraComServiceInterface,aapInte... UpdateRequest «aapAccessControlled, aapServiceMe...

«use» «aapRequiredPort»

«aapFunctionalCluster» Update and Configuration Management

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

daemon-based

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use» «aapRequiredPort»

«aapFunctionalClust... Persistency

<span id="page-14-0"></span>**5.2 Required Interfaces**

daemon-based

«aapFunctionalCluster» State Management

+ GetNetworkRequestedState() + GetNetworkState()

«aapAPI,aapPortInterface» NetworkHandle

«use» «aapRequiredPort»

+ RegisterNetworkRequestedStateChangeNotifier() + RegisterNetworkStateChangeNotifier() + SetNetworkRequestedState()

+ UnregisterNetworkRequestedStateChangeNotifier() + UnregisterNetworkStateChangeNotifier()

> «aapFunctionalCluster» Network Management

**Figure 5.2: Interfaces required by State Management from other Functional Clusters**

Figure [5.2](#page-14-1) shows the interfaces required by State Management from other Func-

«aapFunctionalCluster» State Management

> «aapAPI,aapPortInterface» FunctionGroupState

«use» «aapRequiredPort»

«aapFunctionalCluster» Execution Management

**Figure 5.3: Interfaces required by State Management from Execution Management**

Figure [5.3](#page-14-2) shows interfaces required by State Management from Execution Management within the AUTOSAR Adaptive Platform. [Table](#page-14-3) [5.2](#page-14-3) provides a complete list of required interfaces from other Functional Clusters within the AUTOSAR Adaptive

ExecutionClient This interface shall be used to report the state of the

FunctionGroupState This interface shall be used to request

5

15 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

State Management process(es).

FunctionGroupState transitions and to check their status.

«aapFunctionalCluster» Platform Health Management

tional Clusters within the AUTOSAR Adaptive Platform.

«aapAPI,aapNativeInterface» StateClient

«use»

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

daemon-based

+ Create(function) + GetExecutionError()

<span id="page-14-2"></span>daemon-based

<span id="page-14-3"></span>*Functional Cluster Interface Purpose*

«aapAPI,aapPortInterface» SupervisedEntity

«use» «aapRequiredPort»

+ ReportCheckpoint()

<span id="page-14-1"></span>daemon-based

Platform.

Execution Management

Execution Management

4

Log and Trace Logger State Management shall use this interface to log

Network Management NetworkHandle This interface shall be used to retrieve information about

Persistency KeyValueStorageOperations This interface should be used to persist information (e.g.

Persistency KeyValueStorage This interface should be used to persist information (e.g.

**Table 5.2: Interfaces required from other Functional Clusters**

16 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

StateClient This interface shall be used to request

FunctionGroupState transitions.

the network status of a NetworkHandle.

supervision of its process(es) by Platform Health

standardized messages.

update session).

update session).

SupervisedEntity State Management shall use this interface to enable

Management.

*Functional Cluster Interface Purpose*

Execution Management

Platform Health Management

[\[SWS\\_SM\\_91008\]](#page-72-1) [\[SWS\\_SM\\_91009\]](#page-73-1)

[\[SWS\\_SM\\_91001\]](#page-71-3) [\[SWS\\_SM\\_91002\]](#page-72-2) [\[SWS\\_SM\\_91003\]](#page-73-2) [\[SWS\\_SM\\_91004\]](#page-78-3) [\[SWS\\_SM\\_91007\]](#page-71-2) [\[SWS\\_SM\\_91008\]](#page-72-1) [\[SWS\\_SM\\_91009\]](#page-73-1) [\[SWS\\_SM\\_91010\]](#page-79-2) [\[SWS\\_SM\\_91016\]](#page-74-2) [\[SWS\\_SM\\_91017\]](#page-74-1) [\[SWS\\_SM\\_91018\]](#page-69-4) [\[SWS\\_SM\\_91019\]](#page-69-5) [\[SWS\\_SM\\_91021\]](#page-76-2) [\[SWS\\_SM\\_91023\]](#page-69-6)

[\[SWS\\_SM\\_00001\]](#page-25-2) [\[SWS\\_SM\\_00005\]](#page-26-1) [\[SWS\\_SM\\_00006\]](#page-26-2) [\[SWS\\_SM\\_00400\]](#page-39-0) [\[SWS\\_SM\\_00401\]](#page-39-1) [\[SWS\\_SM\\_00600\]](#page-45-0) [\[SWS\\_SM\\_00601\]](#page-49-1) [\[SWS\\_SM\\_00602\]](#page-50-0) [\[SWS\\_SM\\_00603\]](#page-50-1) [\[SWS\\_SM\\_00604\]](#page-50-2) [\[SWS\\_SM\\_00605\]](#page-50-3) [\[SWS\\_SM\\_00606\]](#page-50-4) [\[SWS\\_SM\\_00607\]](#page-50-5) [\[SWS\\_SM\\_00608\]](#page-52-2) [\[SWS\\_SM\\_00609\]](#page-52-3) [\[SWS\\_SM\\_00610\]](#page-53-0) [\[SWS\\_SM\\_00611\]](#page-53-1) [\[SWS\\_SM\\_00612\]](#page-56-0) [\[SWS\\_SM\\_00613\]](#page-56-1) [\[SWS\\_SM\\_00614\]](#page-57-1) [\[SWS\\_SM\\_00615\]](#page-57-2) [\[SWS\\_SM\\_00616\]](#page-60-1) [\[SWS\\_SM\\_00617\]](#page-60-2) [\[SWS\\_SM\\_00618\]](#page-45-1) [\[SWS\\_SM\\_00619\]](#page-45-2) [\[SWS\\_SM\\_00620\]](#page-51-0) [\[SWS\\_SM\\_00621\]](#page-51-1) [\[SWS\\_SM\\_00622\]](#page-56-2) [\[SWS\\_SM\\_00623\]](#page-56-3) [\[SWS\\_SM\\_00624\]](#page-57-3) [\[SWS\\_SM\\_00625\]](#page-58-1) [\[SWS\\_SM\\_00626\]](#page-58-2) [\[SWS\\_SM\\_00627\]](#page-65-0) [\[SWS\\_SM\\_00628\]](#page-65-1) [\[SWS\\_SM\\_00629\]](#page-61-0) [\[SWS\\_SM\\_00630\]](#page-61-1) [\[SWS\\_SM\\_00631\]](#page-62-0) [\[SWS\\_SM\\_00632\]](#page-62-1) [\[SWS\\_SM\\_00633\]](#page-63-0) [\[SWS\\_SM\\_00634\]](#page-63-1) [\[SWS\\_SM\\_00635\]](#page-63-2) [\[SWS\\_SM\\_00636\]](#page-63-3) [\[SWS\\_SM\\_00637\]](#page-64-0) [\[SWS\\_SM\\_00638\]](#page-64-1) [\[SWS\\_SM\\_00639\]](#page-65-2) [\[SWS\\_SM\\_00640\]](#page-65-3) [\[SWS\\_SM\\_00641\]](#page-66-0) [\[SWS\\_SM\\_00642\]](#page-66-1) [\[SWS\\_SM\\_00643\]](#page-66-2) [\[SWS\\_SM\\_00644\]](#page-66-3) [\[SWS\\_SM\\_00645\]](#page-66-4) [\[SWS\\_SM\\_00646\]](#page-66-5) [\[SWS\\_SM\\_00647\]](#page-67-0) [\[SWS\\_SM\\_00648\]](#page-46-1) [\[SWS\\_SM\\_00649\]](#page-65-4) [\[SWS\\_SM\\_91016\]](#page-74-2) [\[SWS\\_SM\\_91017\]](#page-74-1) [\[SWS\\_SM\\_91021\]](#page-76-2) [\[SWS\\_SM\\_91022\]](#page-76-3) [\[SWS\\_SM\\_91023\]](#page-69-6) [\[SWS\\_SM\\_91024\]](#page-77-1) [\[SWS\\_SM\\_91025\]](#page-77-2)

[\[SWS\\_SM\\_91026\]](#page-70-1) [\[SWS\\_SM\\_CONSTR\\_00001\]](#page-41-7) 5

[\[SWS\\_SM\\_91017\]](#page-74-1)

[\[SWS\\_SM\\_91024\]](#page-77-1)

<span id="page-16-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[10\]](#page-11-11) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

<span id="page-16-4"></span>**[RS\_AP\_00115]** Public namespaces. [\[SWS\\_SM\\_91004\]](#page-78-3) [\[SWS\\_SM\\_91007\]](#page-71-2)

<span id="page-16-7"></span>**[RS\_AP\_00119]** Return values / application errors. [\[SWS\\_SM\\_91010\]](#page-79-2) [\[SWS\\_SM\\_91017\]](#page-74-1)

<span id="page-16-3"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_SM\\_91018\]](#page-69-4) [\[SWS\\_SM\\_91019\]](#page-69-5)

<span id="page-16-6"></span>**[RS\_AP\_00142]** Handling of unsuccessful operations. [\[SWS\\_SM\\_91010\]](#page-79-2) [\[SWS\\_SM\\_91017\]](#page-74-1)

5

17 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**Requirement Description Satisfied by**

<span id="page-16-8"></span><span id="page-16-5"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_SM\\_91017\]](#page-74-1) **[RS\_AP\_00121]** Parameter names. [\[SWS\\_SM\\_91017\]](#page-74-1)

<span id="page-16-9"></span>**[RS\_AP\_00125]** Enumerator and constant names. [\[SWS\\_SM\\_91010\]](#page-79-2)

<span id="page-16-10"></span>**[RS\_AP\_00149]** Guidance on error handling. [\[SWS\\_SM\\_91010\]](#page-79-2)

intended to be used by AUTOSAR applications and other Functional

coordinate and control multiple sets

of Applications.

<span id="page-16-2"></span>**[RS\_AP\_00150]** Provide only interfaces that are

<span id="page-16-1"></span>**[RS\_SM\_00001]** State Management shall

Clusters.

4

[\[SWS\\_SM\\_CONSTR\\_00020\]](#page-61-2) [\[SWS\\_SM\\_CONSTR\\_00021\]](#page-62-2) [\[SWS\\_SM\\_CONSTR\\_00022\]](#page-64-2) [\[SWS\\_SM\\_CONSTR\\_00023\]](#page-66-6)

[\[SWS\\_SM\\_91026\]](#page-70-1)

[\[SWS\\_SM\\_00020\]](#page-28-0) [\[SWS\\_SM\\_00021\]](#page-28-1) [\[SWS\\_SM\\_00202\]](#page-35-0) [\[SWS\\_SM\\_00204\]](#page-35-1) [\[SWS\\_SM\\_00205\]](#page-36-0) [\[SWS\\_SM\\_00206\]](#page-36-1) [\[SWS\\_SM\\_00207\]](#page-36-2) [\[SWS\\_SM\\_00208\]](#page-36-3) [\[SWS\\_SM\\_00209\]](#page-35-2) [\[SWS\\_SM\\_91001\]](#page-71-3) [\[SWS\\_SM\\_91002\]](#page-72-2) [\[SWS\\_SM\\_91003\]](#page-73-2) [\[SWS\\_SM\\_91004\]](#page-78-3) [\[SWS\\_SM\\_91007\]](#page-71-2) [\[SWS\\_SM\\_91008\]](#page-72-1) [\[SWS\\_SM\\_91009\]](#page-73-1) [\[SWS\\_SM\\_91010\]](#page-79-2) [\[SWS\\_SM\\_91016\]](#page-74-2) [\[SWS\\_SM\\_91017\]](#page-74-1) [\[SWS\\_SM\\_91018\]](#page-69-4) [\[SWS\\_SM\\_91019\]](#page-69-5) [\[SWS\\_SM\\_91021\]](#page-76-2) [\[SWS\\_SM\\_91022\]](#page-76-3) [\[SWS\\_SM\\_91023\]](#page-69-6) [\[SWS\\_SM\\_91024\]](#page-77-1) [\[SWS\\_SM\\_91025\]](#page-77-2)

[\[SWS\\_SM\\_00600\]](#page-45-0) [\[SWS\\_SM\\_00601\]](#page-49-1) [\[SWS\\_SM\\_00602\]](#page-50-0) [\[SWS\\_SM\\_00603\]](#page-50-1) [\[SWS\\_SM\\_00604\]](#page-50-2) [\[SWS\\_SM\\_00605\]](#page-50-3) [\[SWS\\_SM\\_00606\]](#page-50-4) [\[SWS\\_SM\\_00607\]](#page-50-5) [\[SWS\\_SM\\_00608\]](#page-52-2) [\[SWS\\_SM\\_00609\]](#page-52-3) [\[SWS\\_SM\\_00610\]](#page-53-0) [\[SWS\\_SM\\_00611\]](#page-53-1) [\[SWS\\_SM\\_00612\]](#page-56-0) [\[SWS\\_SM\\_00613\]](#page-56-1) [\[SWS\\_SM\\_00614\]](#page-57-1) [\[SWS\\_SM\\_00615\]](#page-57-2) [\[SWS\\_SM\\_00616\]](#page-60-1) [\[SWS\\_SM\\_00617\]](#page-60-2) [\[SWS\\_SM\\_00618\]](#page-45-1) [\[SWS\\_SM\\_00619\]](#page-45-2) [\[SWS\\_SM\\_00620\]](#page-51-0) [\[SWS\\_SM\\_00621\]](#page-51-1) [\[SWS\\_SM\\_00622\]](#page-56-2) [\[SWS\\_SM\\_00623\]](#page-56-3) [\[SWS\\_SM\\_00624\]](#page-57-3) [\[SWS\\_SM\\_00625\]](#page-58-1) [\[SWS\\_SM\\_00626\]](#page-58-2) [\[SWS\\_SM\\_00627\]](#page-65-0) [\[SWS\\_SM\\_00628\]](#page-65-1) [\[SWS\\_SM\\_00629\]](#page-61-0) [\[SWS\\_SM\\_00630\]](#page-61-1) [\[SWS\\_SM\\_00631\]](#page-62-0) [\[SWS\\_SM\\_00632\]](#page-62-1) [\[SWS\\_SM\\_00633\]](#page-63-0) [\[SWS\\_SM\\_00634\]](#page-63-1) [\[SWS\\_SM\\_00635\]](#page-63-2) [\[SWS\\_SM\\_00636\]](#page-63-3) [\[SWS\\_SM\\_00637\]](#page-64-0) [\[SWS\\_SM\\_00638\]](#page-64-1) [\[SWS\\_SM\\_00639\]](#page-65-2) [\[SWS\\_SM\\_00640\]](#page-65-3) [\[SWS\\_SM\\_00641\]](#page-66-0) [\[SWS\\_SM\\_00642\]](#page-66-1) [\[SWS\\_SM\\_00643\]](#page-66-2) [\[SWS\\_SM\\_00644\]](#page-66-3) [\[SWS\\_SM\\_00645\]](#page-66-4) [\[SWS\\_SM\\_00646\]](#page-66-5) [\[SWS\\_SM\\_00647\]](#page-67-0) [\[SWS\\_SM\\_00648\]](#page-46-1) [\[SWS\\_SM\\_00649\]](#page-65-4) [\[SWS\\_SM\\_91001\]](#page-71-3) [\[SWS\\_SM\\_91002\]](#page-72-2) [\[SWS\\_SM\\_91003\]](#page-73-2) [\[SWS\\_SM\\_91007\]](#page-71-2) [\[SWS\\_SM\\_91008\]](#page-72-1) [\[SWS\\_SM\\_91009\]](#page-73-1) [\[SWS\\_SM\\_CONSTR\\_00020\]](#page-61-2) [\[SWS\\_SM\\_CONSTR\\_00021\]](#page-62-2) [\[SWS\\_SM\\_CONSTR\\_00022\]](#page-64-2) [\[SWS\\_SM\\_CONSTR\\_00023\]](#page-66-6)

[\[SWS\\_SM\\_00101\]](#page-34-1) [\[SWS\\_SM\\_00106\]](#page-34-2) [\[SWS\\_SM\\_00107\]](#page-34-3) [\[SWS\\_SM\\_00203\]](#page-34-4)

[\[SWS\\_SM\\_00500\]](#page-40-1) [\[SWS\\_SM\\_00501\]](#page-40-2)

[\[SWS\\_SM\\_00005\]](#page-26-1) [\[SWS\\_SM\\_00006\]](#page-26-2)

4

<span id="page-17-2"></span>**[RS\_SM\_00005]** State Management internal states. [\[SWS\\_SM\\_00020\]](#page-28-0) [\[SWS\\_SM\\_00021\]](#page-28-1)

**Requirement Description Satisfied by**

standardized interfaces.

<span id="page-17-1"></span>**[RS\_SM\_00004]** State Management shall provide

<span id="page-17-3"></span>**[RS\_SM\_00100]** State Management shall support ECU reset

<span id="page-17-4"></span>**[RS\_SM\_00200]** State Management shall provide

<span id="page-17-0"></span>**[RS\_SM\_00300]** State Management shall support

data.

an interface between State Management instances.

variant handling based on calibration

5

18 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[\[SWS\\_SM\\_00300\]](#page-38-1) [\[SWS\\_SM\\_00301\]](#page-38-2) [\[SWS\\_SM\\_00303\]](#page-38-3) [\[SWS\\_SM\\_00304\]](#page-38-4)

[\[SWS\\_SM\\_00302\]](#page-38-5) [\[SWS\\_SM\\_00620\]](#page-51-0) [\[SWS\\_SM\\_00621\]](#page-51-1) [\[SWS\\_SM\\_00625\]](#page-58-1)

[\[SWS\\_SM\\_91004\]](#page-78-3)

[\[SWS\\_SM\\_00626\]](#page-58-2)

4

**Table 6.1: RequirementsTracing**

19 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**Requirement Description Satisfied by**

communication paths dynamically.

Applications depending on dynamic communication paths .

<span id="page-18-0"></span>**[RS\_SM\_00400]** State Management shall establish

<span id="page-18-1"></span>**[RS\_SM\_00401]** State Management shall control

<span id="page-19-0"></span>**7 Functional specification**

specific timeout.

interacts with.

faces of [Execution Management](#page-8-4).

fields provided by [State Management](#page-8-1).

ing the start of [Applications](#page-10-2).

ing execution of different reset types

value of [Network Management](#page-8-3)s NetworkHandle fields.

Please note that the semantics in the following chapter is not yet fully specified.

[State Management](#page-8-1) is a functional cluster contained in the [Adaptive Platform](#page-10-0) [Services](#page-10-0). [State Management](#page-8-1) is responsible for all aspects of Operational [State](#page-8-1) [Management](#page-8-1) including handling of incoming events, prioritization of these events/requests setting the corresponding internal States. Incoming events are issued when [AUTOSAR Adaptive Platform](#page-10-1) or [Adaptive Applications](#page-10-3) which are configured to have write access permissions change the value of "Trigger" fields provided by [State Management](#page-8-1). [State Management](#page-8-1) may consist of one or more state machines, which might be more or less loosely coupled depending on project needs.

Additionally the [State Management](#page-8-1) takes care of not shutting down the system as long as any diagnostic or update session is active as part of [State Managements](#page-8-1) internal State. [State Management](#page-8-1) supervises the shutdown prevention with a project-

In dependency of the current internal States, [State Management](#page-8-1) might decide to request [Function Groups](#page-8-5) or [Machine State](#page-8-6) to enter specific state by using inter-

[State Management](#page-8-1) is responsible for en- and disabling (partial) networks by means of [Network Management](#page-8-3). [Network Management](#page-8-3) provides ara::com fields (NetworkHandle) where each of the fields represents a set of (partial) networks. [State](#page-8-1) [Management](#page-8-1) can influence these fields in dependency of [Function Groups](#page-8-5) states and - vice versa - can set [Function Groups](#page-8-5) to a defined state depending on the

[Adaptive Applications](#page-10-3) and [AUTOSAR Adaptive Platform](#page-10-1) [Applications](#page-10-2) can register to the events of the "Notifier" fields provided by [State Management](#page-8-1). They can change their internal behavior based on the value provided in the fields. [Adaptive Applications](#page-10-3) and [AUTOSAR Adaptive Platform](#page-10-1) [Applications](#page-10-2) can influence the internal States of [State Management](#page-8-1) by writing to the "Trigger"

This chapter describes the functional behavior of [State Management](#page-8-1) and the relation to other [AUTOSAR Adaptive Platform](#page-10-1) [Applications](#page-10-2) [State Management](#page-8-1)

• Section [7.1](#page-21-0) covers the core [State Management](#page-8-1) run-time responsibilities includ-

• Section [7.2](#page-27-0) describes how [Adaptive Applications](#page-10-3) and [AUTOSAR Adap](#page-10-1)[tive Platform](#page-10-1) Applications could be influenced in their behavior based on provided "Notifier" fields of [State Management](#page-8-1) and how they can influence the

• Section [7.4](#page-33-0) covers several topics related to [Diagnostic Management](#page-8-12) includ-

20 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

internal states of [State Management](#page-8-1) by using provided "Trigger" fields.

• Section [7.5](#page-34-0) describes how [Update and Configuration Management](#page-8-13) inter-

• Section [7.6](#page-37-0) documents support provided by [Network Management](#page-8-3) to de- /activate (partial) networks in dependency of [Function Group States](#page-8-7) and

• Section [7.7](#page-38-0) describes how [Execution Management](#page-8-4) is used to change [Func-](#page-8-7)

• Section [7.8](#page-40-0) provides an introduction to how [State Management](#page-8-1) will work within

21 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

acts with [State Management](#page-8-1)

[tion Group State](#page-8-7) or [Machine State](#page-8-6).

a virtualized/hierarchical environment.

vice versa.

<span id="page-21-0"></span>**7.1 State Management Responsibilities**

[tity and Access Management](#page-10-9)).

[Adaptive Platform](#page-10-1) [Applications](#page-10-2):

and to issue resets of the system.

logic based on project-specific requirements.

requirements).

requirements).

[Function Group State](#page-8-7).

back Functionality.

[Management](#page-10-9).

[Management](#page-8-11).

sitions by requesting them from [Execution Management](#page-8-4).

[State Management](#page-8-1) is the functional cluster which is responsible for determining the current internal States, and for initiating [Function Group](#page-8-5) and [Machine State](#page-8-6) tran-

[State Management](#page-8-1) is the central point where any operation event is received that might have an influence to the internal States of [State Management](#page-8-1). The [State](#page-8-1)

• Event type (defined in project specific implementation based on project specific

• Event priority (defined in project specific implementation based on project specific

• Application identifier (Application identifier is not supported in this release. It is under discussion with FT-SEC if such an identifier could be provided by [Iden-](#page-10-9)

If an [State Managements](#page-8-1) internal State change is triggered then [Execution Man](#page-8-4)[agement](#page-8-4) may be requested to set [Function Groups](#page-8-5) or [Machine State](#page-8-6) into new

The state change request for [Function Groups](#page-8-5) can be issued by several [AUTOSAR](#page-10-1)

• [Platform Health Management](#page-8-11) to trigger error recovery, e.g. to activate fall-

• [Diagnostic Management](#page-8-12), to switch the system into different diagnostic states

• [Update and Configuration Management](#page-8-13) to switch the system into states where software or configuration can be updated and updates can be verified.

• [Network Management](#page-8-3) to coordinate required functionality and network state. This is no active request by [Network Management](#page-8-3). [Network Management](#page-8-3) provides several sets of NetworkHandle fields, where [State Management](#page-8-1) registers to and reacts on changes of these fields issued by [Network Management](#page-8-3).

The final decision if any effect is performed is taken by [State Managements](#page-8-1) internal

[Adaptive Applications](#page-10-3) may provide their own property or event via an ara com interface, where the [State Management](#page-8-1) is subscribing to, to trigger [State Manage](#page-8-1)[ment](#page-8-1) internal events. Since [State Management](#page-8-1) functionality is critical, access from other [Adaptive Applications](#page-10-3) must be secured, e.g. by [Identity and Access](#page-10-9)

• [State Management](#page-8-1) shall be monitored and supervised by [Platform Health](#page-8-11)

22 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[Management](#page-8-1) is responsible to evaluate these events and decide based on

• [State Management](#page-8-1) provides ara::com fields as interface to provide information

A [Machine State](#page-8-6) is a specific type of [Function Group State](#page-8-7) (see [7.1.2\)](#page-25-1). [Ma](#page-8-6)[chine States](#page-8-6) and all other [Function Group States](#page-8-7) are determined and requested by the [State Management](#page-8-1) functional cluster, see [7.1.3.](#page-26-0) The set of active States is significantly influenced by vehicle-wide events and modes which are evalu-

The [Function Group States](#page-8-7), including the [Machine State](#page-8-6), define the current set of running [Modelled Processes](#page-8-10). Each [Application](#page-10-2) can declare in its [Execution Manifests](#page-8-14) in which [Function Group States](#page-8-7) its [Modelled Pro-](#page-8-10)

The start-up sequence from initial state Startup to the point where [State Manage](#page-8-1)[ment](#page-8-1), SM, requests the initial running machine state Driving is illustrated in Figure [7.1](#page-23-0) as an example Driving [Function Group State](#page-8-7) is no mandatory [Function](#page-8-7)

23 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[State Management](#page-8-1) is responsible for handling the following states:

about its current internal States

• Function Group State see [7.1.2](#page-25-1)

ated into [State Managements](#page-8-1) internal States.

• Machine State see [7.1.1](#page-22-0)

<span id="page-22-0"></span>**7.1.1 Machine State**

[cesses](#page-8-10) have to be running.

[Group State](#page-8-7).

<span id="page-23-0"></span>**Figure 7.1: Start-up Sequence – from Startup to initial running state Driving**

An arbitrary state change sequence to machine state StateXYZ is illustrated in Figure [7.2.](#page-24-2) Here, on receipt of the state change request, [Execution Management](#page-8-4) terminates running [Modelled Processes](#page-8-10) and then starts [Modelled Processes](#page-8-10) active

24 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

in the new state before confirming the state change to [State Management](#page-8-1).

<span id="page-24-2"></span>**Figure 7.2: State Change Sequence – Transition to machine state StateXYZ**

[Execution Management](#page-8-4) will be controlled by [State Management](#page-8-1) and therefore it should not execute any [Function Group State](#page-8-7) changes on its own. This creates some expectations towards system configuration. The configuration shall be done in this way that [State Management](#page-8-1) will run in every [Machine State](#page-8-6) (this includes Startup, Shutdown and Restart). Above expectation is needed in order to ensure that there is always a software entity that can introduce changes in the current state of the [Machine](#page-10-7). If (for example) system integrator doesn't configure [State Manage](#page-8-1)[ment](#page-8-1) to be started in Startup [Machine State](#page-8-6), then [Machine](#page-10-7) will never be able transit to any other state and will be stuck forever in it. This also applies to any other

As mentioned in [7.1.1.1](#page-24-0) AUTOSAR assumes that [State Management](#page-8-1) will be configured to run in Shutdown. State transition is not a trivial system change and it can fail for a number of reasons. When ever this happens you may want [State Management](#page-8-1) to be still alive, so you can report an error and wait for further instructions. Please note that the very purpose of this state is to shutdown [Machine](#page-10-7) (this includes [State](#page-8-1) [Management](#page-8-1)) in a clean manner. Unfortunately this means that at some point [State](#page-8-1)

25 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[Machine State](#page-8-6) state that doesn't have [State Management](#page-8-1) configured.

<span id="page-24-0"></span>**7.1.1.1 Startup**

<span id="page-24-1"></span>**7.1.1.2 Shutdown**

[Management](#page-8-1) will no longer be available and it will not be able to report errors anymore.

As mentioned in [7.1.1.1](#page-24-0) AUTOSAR assumes that [State Management](#page-8-1) will be config-

If more than one group of functionally coherent [Applications](#page-10-2) is installed on the same machine, the [Machine State](#page-8-6) mechanism is not flexible enough to control these functional clusters individually, in particular if they have to be started and terminated with interleaving lifecycles. Many different [Machine States](#page-8-6) would be required in this

To support this use case, additional [Function Groups](#page-8-5) and [Function Group](#page-8-7) [States](#page-8-7) can be configured. Other use cases where starting and terminating individual groups of [Modelled Processes](#page-8-10) might be necessary including diagnostic and error

In general, [Machine States](#page-8-6) are used to control machine lifecycle (startup/shutdown/restart) and [Modelled Processes](#page-8-10) of platform level [Applications](#page-10-2) while other [Function Group States](#page-8-7) individually control [Modelled Processes](#page-8-10) which

<span id="page-25-2"></span>**[SWS\_SM\_00001]**{DRAFT} **Available Function Group (states)** d[State Manage](#page-8-1)[ment](#page-8-1) shall obtain available [Function Groups](#page-8-5) and their potential states from the [Machine Manifest](#page-9-0) to set-up the [Function Group](#page-8-5) specific state management.c

[Modelled Processes](#page-8-10) reference in their [Execution Manifest](#page-8-14) the states in which they want to be executed. A state can be any [Function Group State](#page-8-7), including a [Machine State](#page-8-6). For details see [\[8\]](#page-11-9), especially "Mode-dependent Startup Configura-

The arbitrary state change sequence as shown in Figure [7.2](#page-24-2) applies to state changes of any [Function Group](#page-8-5) - just replace "MachineState" by the name of the [Function](#page-8-5) [Group](#page-8-5). On receipt of the state change request, [Execution Management](#page-8-4) terminates not longer needed [Modelled Processes](#page-8-10) and then starts [Modelled Processes](#page-8-10) active in the new [Function Group State](#page-8-7) before confirming the state change to

From the point of view of [Execution Management](#page-8-4), [Function Groups](#page-8-5) are independent entities that doesn't influence each other. However from the point of view of [State Management](#page-8-1) this may not always be the true. Let's consider a simple use

26 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

ured to run in Restart. The reasons for doing so are the same as for [7.1.1.2.](#page-24-1)

case to cover all possible combinations of active functional clusters.

belong to groups of functionally coherent user level [Applications](#page-10-2).

Those errors will be handled in a implementation specific way.

<span id="page-25-0"></span>**7.1.1.3 Restart**

recovery.

*[\(RS\\_SM\\_00001\)](#page-16-1)*

[State Management](#page-8-1).

tion" chapter and "Function Groups" chapter.

<span id="page-25-1"></span>**7.1.2 Function Group State**

case of [Machine](#page-10-7) shutdown. From the point of view of [Execution Management](#page-8-4) [State Management](#page-8-1) (at some point in time) will request a [Machine State](#page-8-6) transition to Shutdown state. One of the [Modelled Processes](#page-8-10) configured to run in that particular state, will initiate OS / HW shutdown and the [Machine](#page-10-7) will power off. However from the point of view of [State Management](#page-8-1) you will need to asses, if it's valid to request a [Machine State](#page-8-6) transition to Shutdown state. Even if the assessment was positive and the [Machine](#page-10-7) can be powered off, project specific requirements may mandate to switch all available [Function Groups](#page-8-5) to Off state before we start power off sequence. For this reason we are considering existence of dependencies between [Function Groups](#page-8-5). Please note that currently those dependencies are implementation specific and configurable by integrator (i.e. all [Function Groups](#page-8-5) are

The system might contain calibration data for variant handling. This might include that some of the [Function Groups](#page-8-5) configured in the [Machine Manifest](#page-9-0) are not intended to be executed on this system. therefore [State Management](#page-8-1) has to evaluate calibration data to gather information about [Function Groups](#page-8-5) not configured for the

<span id="page-26-1"></span>**[SWS\_SM\_00005]**{DRAFT} **Function Group Calibration Support** d[State Manage](#page-8-1)[ment](#page-8-1) shall receive information about deactivated [Function Groups](#page-8-5) from calibration

<span id="page-26-2"></span>**[SWS\_SM\_00006]**{DRAFT} **Function Group Calibration Support** d[State Manage](#page-8-1)[ment](#page-8-1) shall decline the request of [Adaptive Applications](#page-10-3) and [AUTOSAR Adap](#page-10-1)[tive Platform](#page-10-1) [Applications](#page-10-2) to change the [Function Group State](#page-8-7) of a [Function Group](#page-8-5) which is not configured to run in this variant.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_-](#page-17-0)*

[State Management](#page-8-1) is the functional cluster which is responsible for determining the current set of active [Function Group States](#page-8-7), including the [Machine State](#page-8-6), and for initiating State transitions by requesting them from [Execution Management](#page-8-4). [Execution Management](#page-8-4) performs the State transitions and controls the actual set

[State Management](#page-8-1) is the central point where new [Function Group States](#page-8-7) can be requested and where the requests are arbitrated, including coordination of contradicting requests from different sources. Additional data and events might need to be

[State Management](#page-8-1) functionality is highly project specific, and AUTOSAR decided against specifying functionality like the Classic Platforms BswM for the Adaptive Platform. It is planned to only specify a set of basic service interfaces, and to encapsulate the actual arbitration logic into project specific code (e.g. a library), which can

27 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

The storage and reception of calibration data is implementation specific.

of running [Modelled Processes](#page-8-10), depending on the current States.

independent unless integrator change this).

data.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00300\)](#page-17-0)*

<span id="page-26-0"></span>**7.1.3 State Management Architecture**

considered for arbitration.

system variant

*[SM\\_00300\)](#page-17-0)*

be plugged into the [State Management](#page-8-1) framework and has standardized interfaces between framework and arbitration logic, so the code can be reused on different plat-

The arbitration logic code might be individually developed or (partly) generated, based

An overview of the interaction of [State Management](#page-8-1), [AUTOSAR Adaptive Plat-](#page-10-1)

<span id="page-27-2"></span>**Figure 7.3: State Management Architecture**

Some [Adaptive Applications](#page-10-3), including [AUTOSAR Adaptive Platform](#page-10-1) [Ap](#page-10-2)[plications](#page-10-2), might have the need to interact with [State Management](#page-8-1). Therefor [State Management](#page-8-1) provides a service interface [TriggerOut](#page-72-3) with a [Notifier](#page-72-4)

28 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-27-0"></span>**7.2 State Management and Adaptive (Platform) Applications**

<span id="page-27-1"></span>**7.2.1 Interaction between the SM and Adaptive Applications**

[form](#page-10-1) [Applications](#page-10-2) and [Adaptive Applications](#page-10-3) is shown in Figure [7.3.](#page-27-2)

forms.

on standardized configuration parameters.

(see section [9.2.2\)](#page-72-0) field, where each [Adaptive Application](#page-10-3) can subscribe to, thus it is informed whenever a [State Managements](#page-8-1) internal State changes. When an [Adaptive Application](#page-10-3) recognizes the change it can carry out the appropriate ac-

In the opposite way each [Adaptive Application](#page-10-3) can influence the behavior of [State Management](#page-8-1) by writing to the [Trigger](#page-71-4) fields provided (as part of the service interface [TriggerIn](#page-71-5)) by [State Management](#page-8-1). Therefore the [Adaptive Applica](#page-10-3)[tion](#page-10-3) has to by configured in a way that write access to [State Managements](#page-8-1) fields is granted. If the [StateMachine](#page-9-2) approach is used, the [Adaptive Applications](#page-10-3) can influence the behavior of [State Management](#page-8-1) via the [RequestState](#page-76-4) method

[State Management](#page-8-1) provides a third service interface([TriggerInOut](#page-73-3)), where both fields are available: [Trigger](#page-73-4) and [Notifier](#page-73-5). This combined field is provided with the intention that whenever the [Trigger](#page-73-4) field changes the [Notifier](#page-73-5) field changes as well after [State Management](#page-8-1) has carried out its operation issued by the [Trigger](#page-73-4)

Please be aware, that this interface is not compatible with the [StateMachine](#page-9-2) approach and shall not be used in combination with the [RequestState](#page-76-4) method from the

<span id="page-28-0"></span>**[SWS\_SM\_00020] InternalState Propagation** d[State Management](#page-8-1) shall support implementation of multiple instances of [TriggerOut](#page-72-3) with a [Notifier](#page-72-4) field which reflect [State Managements](#page-8-1) internal states thus Application can get [State Man-](#page-8-1)

<span id="page-28-1"></span>**[SWS\_SM\_00021] InternalState Influence** d[State Management](#page-8-1) shall support implementation of multiple instances of [TriggerIn](#page-71-5) with a [Trigger](#page-71-4) field which affect [State Managements](#page-8-1) internal states thus Application can influence [State Manage-](#page-8-1)

Please note that the types (and therefore the content) of the provided fields are project-

An overview of the interaction of [State Management](#page-8-1) and [Adaptive Applica-](#page-10-3)

29 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

(as part of the interface [StateMachineService](#page-76-1)).

[agements](#page-8-1) states.c*[\(RS\\_SM\\_00004,](#page-17-1) [RS\\_SM\\_00005\)](#page-17-2)*

[ments](#page-8-1) states.c*[\(RS\\_SM\\_00004,](#page-17-1) [RS\\_SM\\_00005\)](#page-17-2)*

[tions](#page-10-3) for a non-synchronized behavior is shown in Figure [7.4.](#page-29-1)

[StateMachineService](#page-76-1) interface

tion.

change.

specific.

<span id="page-29-1"></span>**Figure 7.4: Non-Synchronized Application State handling**

**Removal of CommunicationGroups from AP-SWS-CommunicationManagement** The informations from this chapter are just kept to remember to bring back this feature in upcoming release. The CommunicationGroup approch is removed from AP-SWS-CommunicationManagement with R23-11 release and up to now no replacement is

Some scenarios in [AUTOSAR Adaptive Platform](#page-10-1) might require a more sophisticated handling, where a change in [State Managements](#page-8-1) internal state could only be finally carried out, when related [Modelled Processes](#page-8-10) have entered a dedicated

These triggers will be probably dedicated to a different set of Processes, depending on the functionality to be achieved. [State Management](#page-8-1) sees currently two different

• addressing all running [Modelled Processes](#page-8-10) in a machine for PowerModes

To have the possibility and flexibility to address different groups of [Modelled Pro](#page-8-10)[cesses](#page-8-10) a new communication pattern called CommunicationGroups (see SWS-

30 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

• addressing running [Modelled Processes](#page-8-10) for diagnostic reset reasons.

<span id="page-29-0"></span>**7.2.2 Synchronization across multiple Adaptive Applications**

'State', which is triggered by [State Management](#page-8-1).

CommunicationManagement [\[1\]](#page-11-2)) was introduced.

available

use-cases:

This pattern defines a kind of compound service with a proxy and a skeleton for the

Please note that it is essential, that a client replies to each server request, indepen-

To have a unique understanding of the messages and replies these will be defined as a template and the tooling will generate corresponding proxies and skeletons.(for details

So now [State Management](#page-8-1) as a server of (multiple) CommunicationGroups can

If any of the clients did not answer or did not reply with the expected answer [State](#page-8-1) [Management](#page-8-1) can retry to achieve the requested state by addressing the misbehaving client directly. When the client still does not answer(or does not answer with expected reply) [State Management](#page-8-1) can do further project-specific actions. Due to the asynchronous nature of CommunicationGroups it is necessary that [State Management](#page-8-1) supervises the reception of the answers from all clients with a project-specific timeout. An overview of the interaction of [State Management](#page-8-1) and [Adaptive Applica-](#page-10-3)

<span id="page-30-0"></span>**Figure 7.5: PowerModes as example of Synchronized Application State handling**

31 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

server as well as for the clients. With this approach a server can:

Conclusively a client can

• broadcast a message to all clients in the group

• receive the replies from all clients in the group

dently if the request could be fulfilled by the client or not.

send a message to all the clients in a group and can check if

[tions](#page-10-3) for a synchronized behavior is shown in Figure [7.5.](#page-30-0)

• can get a list of all clients in the group

• receive messages from the server

see SWS-CommunicationManagement)

• all clients answered the request

• all clients sent the expected answer

• send a reply to the server

• send a message to a dedicated client in the group

<span id="page-31-0"></span>**7.2.2.1 PowerModes for Adaptive (Platform) Applications**

have like an "On" is requested as PowerMode.

[Processes](#page-8-10) which do not support the PowerModes.

introduced in future releases of this document.

The modes are defined as follows:

The PowerModes are intended to influence the internal behavior of all Processes in the system. Currently, there are three modes supported, but there might be more modes

• "On" : A [Modelled Process](#page-8-10) that receives this PowerMode behaves normally as it has been spawned by ExecutionManagement. It is used to "undo" the other PowerMode requests. [Modelled Processes](#page-8-10) that are just spawned should be-

• "Suspend" : This PowerMode is intended to be used as a signal to the [Modelled](#page-8-10) [Processes](#page-8-10) that the system is suspended( e.g. to RAM or to disc). The implementation of the necessary actions(e.g. setting drivers to a proprietary mode, ...) will be project-specific and might depend on the environment(e.g. used OS). • "Off" : A [Modelled Process](#page-8-10) that receives this PowerMode behaves like it re-

ceives a SIGTERM from [Execution Management](#page-8-4), beside exiting.

This PowerMode is used to realize the so called "late-wakeup", where a new wakeup reason is found during a proceeding shutdown(e.g. short-time low voltage). When the new wakeup reason is found an "On" request will be sent to the [Modelled Pro](#page-8-10)[cesses](#page-8-10), thus they can immediately continue with their "normal" work without the need to be spawned again(e.g. from the filesystem). A [Modelled Process](#page-8-10) which has just received the "Off" PowerMode (and carried out the necessary actions) and receives a SIGTERM from [Execution Management](#page-8-4) afterward, can perform its shutdown much faster because it has already done all the necessary steps to be prepared for exiting. [Modelled Processes](#page-8-10) that support the PowerModes are expected to behave like they would have received an "On" request when they are entering "Running" state when being spawned by [Execution Management](#page-8-4) to keep compatibility with [Modelled](#page-8-10)

**Figure 7.6: PowerModes for Adaptive (Platform) Applications**

32 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

Please note that [Modelled Processes](#page-8-10) that support either "Off" or "Suspend" or both

The service interface for the PowerMode, the defined messages and replies are re-

The Diagnostic Reset Service is provided for Diagnostic Reset functionality of [Di](#page-8-12)[agnostic Management](#page-8-12). The rationale behind this is to change the behavior of [Modelled Processes](#page-8-10) without the need to terminate and restart them. This service is intended to influence [Modelled Processes](#page-8-10) that are addressed by [Diagnostic](#page-10-10) [Address](#page-10-10). If all [Modelled Processes](#page-8-10) or only a subset is affected depends on the system design. Therefore it is recommended to limit access to the service by IAM.

The reaction of the Adaptive (Platform) Applications to the request itself is project-

Details for the complete interaction of [Diagnostic Management](#page-8-12) and [State Man-](#page-8-1)

The service interface for the Diagnostic Reset, the defined messages, and replies are

Please note that this interface just provides means to the developer of [State Man-](#page-8-1)

[Platform Health Management](#page-8-11) is responsible for monitoring supervised entities via local supervision(s) and checking the status of health channels. Failures in local super- vision(s) will be accumulated in a global supervision. The scope of a global supervision is a single [Function Group](#page-8-5) (or a part of it). For details see SWS-PlatformHealthManagement[\[4\]](#page-11-5). As soon as a global supervision enters the stopped state or a health channel contains information that is relevant for [State Management](#page-8-1), [Platform Health Management](#page-8-11) will notify [State Management](#page-8-1) via C++ API provided by Platform Health Manager. C++ interface is provided as a class with virtual

When [State Management](#page-8-1) receives notification from [Platform Health Manage](#page-8-11)[ment](#page-8-11) it can evaluate the information from the notification and initiate the project-specific actions to recover from the failure(e.g. request [Execution Management](#page-8-4) to switch a [Function Group](#page-8-5) to another [Function Group State](#page-8-7), request [Execution Man-](#page-8-4)

Note: [Platform Health Management](#page-8-11) monitors the return of the RecoverHandler() with a configurable timeout. If after a configurable amount of retries the [State Man](#page-8-1)[agement](#page-8-1) will still not regularly return from the RecoveryHandler() [Platform Health](#page-8-11)

33 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[agement](#page-8-1) can be found in [7.4](#page-33-0) Interaction with [Diagnostic Management](#page-8-12).

[agement](#page-8-1) to realize the project-specific needs for Diagnostic Reset use cases.

<span id="page-32-1"></span>**7.3 Interaction with Platform Health Management**

functions, which have to be implemented by [State Management](#page-8-1).

[agement](#page-8-4) for a restart of the Machine, ...).

of these PowerModes support the "On" PowerMode, too.

<span id="page-32-0"></span>**7.2.2.2 Diagnostic Reset for Adaptive (Platform) Applications**

moved in this release.

removed in this release.

specific.

[Management](#page-8-11) will do its own countermeasures by wrongly triggering or stop triggering

If [State Management](#page-8-1) is used in Safety Critical Platform, then it is suggested to use Alive/Logical/Deadline supervision(s) and report their checkpoints appropriately

[Diagnostic Management](#page-8-12) is responsible for diagnosing, configuring and resetting [Diagnostic Addresses](#page-10-10). The relation between a [Diagnostic Addresses](#page-10-10) and a Software Cluster is project specific. The interface between [Diagnostic Manage](#page-8-12)[ment](#page-8-12) and [State Management](#page-8-1) is provided by [Diagnostic Management](#page-8-12) as C++ API. The interface is provided as a class with virtual functions, which have to be imple-

[Diagnostic Management](#page-8-12) provides the ara::diag::EcuResetRequest interface to forward ECU Reset service requests to [State Management](#page-8-1). [State Management](#page-8-1) processes the request and executes the reset of the [Diagnostic Address](#page-10-10) related en-

From [Diagnostic Management](#page-8-12) point of view several different reset types have to be carried out to fulfill functionality of [Diagnostic Management](#page-8-12). Because the inter-

is done differently by each OEM, parts of the reset functionality have to be delegated by [State Management](#page-8-1) to [Adaptive Applications](#page-10-3) and AUTOSAR Adaptive Plat-

A "keyOffOnReset" may be translated by [State Managements](#page-8-1) internal logic to stop and start the [Function Group](#page-8-5) which relate to the requested [Diagnostic Ad-](#page-10-10)

A "softReset" may be translated by [State Managements](#page-8-1) internal logic to request [Modelled Processes](#page-8-10) (within the [Function Groups](#page-8-5) which relate to the requested [Diagnostic Address](#page-10-10)) to perform internal functionality without the need to terminate and start them again. Therefor [State Management](#page-8-1) provides a service interface in the scope of a CommunicationGroup. All [Modelled Processes](#page-8-10) which should support this feature have to use the ara::com methods and fields generated from the

34 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

message and reply message definition which is removed in this release.

the serviced watchdog.

to [Platform Health Management](#page-8-11).

mented by [State Management](#page-8-1).

tity.

• hardReset

• softReset

form Applications.

[dresses](#page-10-10).

• customReset

• keyOffOnReset

<span id="page-33-0"></span>**7.4 Interaction with Diagnostic Management**

pretation of the reset types (defined in ISO 14229-1)

<span id="page-34-1"></span>**[SWS\_SM\_00101]**{DRAFT} **Diagnostic Reset** d[State Management](#page-8-1) shall implement means to receive reset requests for [Diagnostic Addresses](#page-10-10) from [Diagnostic](#page-8-12) [Management](#page-8-12). [State Management](#page-8-1) shall carry out the project specific actions for

This functionality is project specific. So therefore the correct mapping has to be done

When [State Management](#page-8-1) does not see any reason(project specific) to keep the machine alive any longer it will normally not shutdown the machine immediately, but will keep it alive for a configurable amount of time. Under some conditions it is needed that this waitingtime is reduced as much as possible (e.g. end of line diagnostics). This has

<span id="page-34-2"></span>**[SWS\_SM\_00106]**{DRAFT}**Enabling of rapid shutdown** d[State Management](#page-8-1) shall implement means to reduce the waitingtime to shutdown the machine as much as

There might be reasons that [Diagnostic Management](#page-8-12) needs to withdraw a previously enabled rapid shutdown. This usecase has to be supported by [State Manage-](#page-8-1)

<span id="page-34-3"></span>**[SWS\_SM\_00107]**{DRAFT} **Disabling of rapid shutdown** d[State Management](#page-8-1) shall implement means to set the waitingtime to shutdown the machine to the con-

[Update and Configuration Management](#page-8-13) is responsible for installing, removing or updating [Software Clusters](#page-10-11) as smallest updatable entity. To enable [Update](#page-8-13) [and Configuration Management](#page-8-13) to fulfill its functionality [State Management](#page-8-1) offers a service interface (see [9.2.4\)](#page-74-0) to be used by [Update and Configuration](#page-8-13)

Please note that system integrator has to limit usage of this interface to [Update and](#page-8-13) [Configuration Management](#page-8-13) by configuring [Identity and Access Manage-](#page-10-9)

In a first step [Update and Configuration Management](#page-8-13) will ask [State Man](#page-8-1)[agement](#page-8-1) if it is allowed to perform an update. The decision will depend on current state of the machine (or whole vehicle) and has to be done in a project specific way.

<span id="page-34-4"></span>**[SWS\_SM\_00203] Start update session** d[State Management](#page-8-1) shall provide the service interface [UpdateRequest](#page-74-3) to [Update and Configuration Management](#page-8-13) with the method call [RequestUpdateSession](#page-74-4) to check if an update can be per-

As soon as [State Management](#page-8-1) allows updating, it is necessary that [State Man](#page-8-1)[agement](#page-8-1) denies any further request for a new update session. To assure a higher

35 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-34-0"></span>**7.5 Interaction with Update and Configuration Management**

the specific reset type.c*[\(RS\\_SM\\_00100\)](#page-17-3)*

to be supported by [State Management](#page-8-1) too.

by the project specific code.

possiblec*[\(RS\\_SM\\_00100\)](#page-17-3)*

figured valuec*[\(RS\\_SM\\_00100\)](#page-17-3)*

[ment](#page-8-1) too.

[Management](#page-8-13).

formed.c*[\(RS\\_SM\\_00100\)](#page-17-3)*

[ment](#page-10-9).

consistency in the [AUTOSAR Adaptive Platform](#page-10-1), multiple update sessions at a

<span id="page-35-2"></span>**[SWS\_SM\_00209]**{DRAFT} **Preventing multiple update sessions** d[RequestUp](#page-74-4)[dateSession](#page-74-4) shall return [kNotAllowedMultipleUpdateSessions](#page-79-3) in case the method [RequestUpdateSession](#page-74-4) is called during an already active Update Sessionc

As soon as [State Management](#page-8-1) allows updating, it is necessary that [State Man-](#page-8-1)

However AUTOSAR fully recognizes that there could be valid reasons to restart/shutdown machine even during an active update session (e.g. low voltage, high temperature,...). For that reasons AUTOSAR does not prevent [State Management](#page-8-1) from restarting/shutting down machine, but advises that such a decision should be carefully evaluated before being executed. Please note that AUTOSAR also recognizes that projects could have an arbitrary timeout restriction on the duration of the update session. This could be done for practical reasons and is allowed from the perspective of

Additionally [State Management](#page-8-1) has to persist the information about an ongoing update session, thus, after a machine restart (independently if restart was expected or not), [Update and Configuration Management](#page-8-13) can continue to update. To continue the update in a consistent way it will be needed that only a few [Function](#page-8-5) [Groups](#page-8-5) will be set to a meaningful [Function Group State](#page-8-7) (project specific). At least [Update and Configuration Management](#page-8-13) has to be in a running state.

<span id="page-35-1"></span>**[SWS\_SM\_00204]**{DRAFT} **Persist session status** d[State Management](#page-8-1) shall persist information about ongoing update session, thus it can be read out after any kind of

In some cases it is needed that [Update and Configuration Management](#page-8-13) issues a reset of the [Machine](#page-10-7) (expected reset), e.g. when [Functional Clusters](#page-10-5) like [State Management](#page-8-1), [Platform Health Management](#page-8-11) or [Execution Manage](#page-8-4)[ment](#page-8-4) are affected by the update. This has to be supported by [State Management](#page-8-1). At least this might be simply implemented by requesting [Machine State](#page-8-6) restart from

<span id="page-35-0"></span>**[SWS\_SM\_00202] Reset Execution** d[State Management](#page-8-1) shall implement the service interface [UpdateRequest](#page-74-3) to [Update and Configuration Management](#page-8-13) with the method call [ResetMachine](#page-74-5) to request a [Machine](#page-10-7) reset.c*[\(RS\\_SM\\_00004\)](#page-17-1)*

[Update and Configuration Management](#page-8-13) has to inform [State Management](#page-8-1) when no more operations for the update have to be done, thus [State Management](#page-8-1) can clear now the information about an ongoing update and can continue its regular job. Please note, that all [State Management](#page-8-1) activities after the [StopUpdateSession](#page-74-6) is requested are fully project specific, like setting the impacted [Function Groups](#page-8-5) into

36 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

time shall be not allowed.

[agement](#page-8-1) prevents system from shutting down.

*[\(RS\\_SM\\_00004\)](#page-17-1)*

the AUTOSAR.

[Machine](#page-10-7) reset.c*[\(RS\\_SM\\_00004\)](#page-17-1)*

[Execution Management](#page-8-4).

a meaningful [Function Group State](#page-8-7).

<span id="page-36-0"></span>**[SWS\_SM\_00205] Stop update session** d[State Management](#page-8-1) shall provide the service interface [UpdateRequest](#page-74-3) to [Update and Configuration Management](#page-8-13) with the method call [StopUpdateSession](#page-74-6) thus it can inform [State Management](#page-8-1)

During the update there will be up to three different steps, depending if a [Software](#page-10-11) [Cluster](#page-10-11) is installed, removed or updated. If and when the steps are done depends additionally on the success or fail of the previous steps. To support [Update and Con](#page-8-13)[figuration Management](#page-8-13) to request these steps [State Management](#page-8-1) provides

<span id="page-36-1"></span>**[SWS\_SM\_00206] prepare update** d[State Management](#page-8-1) shall provide the service interface [UpdateRequest](#page-74-3) to [Update and Configuration Management](#page-8-13) with the method call [PrepareUpdate](#page-75-0) thus it can request [State Management](#page-8-1) to perform a

<span id="page-36-2"></span>**[SWS\_SM\_00207] prepare verify** d[State Management](#page-8-1) shall provide the service interface [UpdateRequest](#page-74-3) to [Update and Configuration Management](#page-8-13) with the method call [VerifyUpdate](#page-75-1) thus it can request [State Management](#page-8-1) to perform a

<span id="page-36-3"></span>**[SWS\_SM\_00208] prepare rollback** d[State Management](#page-8-1) shall provide the service interface [UpdateRequest](#page-74-3) to [Update and Configuration Management](#page-8-13) with the method call [PrepareRollback](#page-75-2) thus it can request [State Management](#page-8-1) to perform a preparation of the given [Function Groups](#page-8-5) to be rolled back.c*[\(RS\\_SM\\_00004\)](#page-17-1)*

For updating a [Software Cluster](#page-10-11) [Update and Configuration Management](#page-8-13) will call the method [PrepareUpdate](#page-75-0) (as part of the service interface [Up](#page-74-3)[dateRequest](#page-74-3)) in a first step. [State Management](#page-8-1) will at least set all the [Function](#page-8-5) [Groups](#page-8-5), given as parameter, to Off state. In next step [Update and Configura](#page-8-13)[tion Management](#page-8-13) will perform the real update (e.g. exchange executable, change manifests,...). As following step [Update and Configuration Management](#page-8-13) uses the [VerifyUpdate](#page-75-1) to request [State Management](#page-8-1) to perform a verification of the update. Therefore [State Management](#page-8-1) will at least set all the [Function Groups](#page-8-5), given as parameter, to Verify state. These request will be reported to [Update and](#page-8-13) [Configuration Management](#page-8-13) as failed when any of the [Function Groups](#page-8-5) could not be set to the requested [Function Group State](#page-8-7). A failure will also be reported when one of these functions is called, before [State Management](#page-8-1) granted the right

When any of these steps fails, [Update and Configuration Management](#page-8-13) can decide to revert previous changes. Therefore [Update and Configuration Manage](#page-8-13)[ment](#page-8-13) uses [PrepareRollback](#page-75-2) function, where [State Management](#page-8-1) will at least set

When a [Software Cluster](#page-10-11) is removed by [Update and Configuration Man](#page-8-13)[agement](#page-8-13), [VerifyUpdate](#page-75-1) will never be called by [Update and Configuration](#page-8-13) [Management](#page-8-13). Contrary to that [PrepareUpdate](#page-75-0) will never be called, when a new

37 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

three different methods as part of the service interface [UpdateRequest](#page-74-3).

preparation of the given [Function Groups](#page-8-5) to be updated.c*[\(RS\\_SM\\_00004\)](#page-17-1)*

verification of the given [Function Groups](#page-8-5).c*[\(RS\\_SM\\_00004\)](#page-17-1)*

all the [Function Groups](#page-8-5), given as parameter, to Off state.

[Software Cluster](#page-10-11) is installed into the [Machine](#page-10-7).

to update.

that the update session is finished.c*[\(RS\\_SM\\_00004\)](#page-17-1)*

For more detail about the update process see sequence diagrams and descriptions in

Please be aware, that the following section is not compatible with the [StateMachine](#page-9-2)

To be portable between different ECUs the [Adaptive Applications](#page-10-3) should not have the need to know which networks are needed to fulfill its functionality, because on different ECUs the networks could be configured differently. To control the availability of networks for several [Adaptive Applications](#page-10-3) [State Management](#page-8-1) interacts with

[Network Management](#page-8-3) provides multiple instances of NetworkHandles, where each

The NetworkHandles are defined in the [Machine Manifest](#page-9-0) and are there assigned

An overview of the interaction of [State Management](#page-8-1), [Network Management](#page-8-3) and

**Figure 7.7: Switching Network State by "Trigger"**

38 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-37-0"></span>**7.6 Interaction with Network Management**

[Network Management](#page-8-3) via a service interface.

[Adaptive Applications](#page-10-3) is shown in Figure [7.8.](#page-39-2)

represents a set of (partial) networks.

to a [Function Group State](#page-8-7).

approach and it will be changed therefore in future releases.

[\[7\]](#page-11-8).

<span id="page-38-1"></span>**[SWS\_SM\_00300]**{DRAFT} **NetworkHandle Configuration** d[State Management](#page-8-1) shall receive information about NetworkHandles and their associated [Function](#page-8-7)

Whenever (partial) networks are activated or deactivated from outside request and this set of (partial) networks is represented by a NetworkHandle in [Machine Manifest](#page-9-0) [Network Management](#page-8-3) will change the value of the corresponding NetworkHandle. [State Management](#page-8-1) is notified about the change, because it has registered to all availabe NetworkHandle fields. When [State Management](#page-8-1) recognizes a change in a fields value it sets the corresponding [Function Group](#page-8-5) in the [Function Group](#page-8-7)

[State](#page-8-7) where the NetworkHandle is configured for in the [Machine Manifest](#page-9-0).

<span id="page-38-2"></span>**[SWS\_SM\_00301]**{DRAFT} **NetworkHandle Registration** d[State Management](#page-8-1) shall register for all NetworkHandles provided by [Network Managements](#page-8-3) which are

<span id="page-38-5"></span>**[SWS\_SM\_00302]**{DRAFT} **NetworkHandle to FunctionGroupState** d[State Man](#page-8-1)[agement](#page-8-1) shall set [Function Groups](#page-8-5) to the corresponding [Function Group](#page-8-7) [State](#page-8-7) which is configured in the [Machine Manifest](#page-9-0) for the NetworkHandle when it

Vice versa [State Managements](#page-8-1) shall change the value of the NetworkHandle when a [Function Group](#page-8-5) has to change its [Function Group State](#page-8-7) and an association between this [Function Group State](#page-8-7) and the Network handle is available in [Machine Manifest](#page-9-0). [Network Management](#page-8-3) will recognize this change and will

<span id="page-38-3"></span>**[SWS\_SM\_00303]**{DRAFT} **FunctionGroupState to NetworkHandle** d[State Man](#page-8-1)[agement](#page-8-1) shall change the value of NetworkHandle when [Function Groups](#page-8-5) changes its [Function Group State](#page-8-7) and a NetworkHandle is associated to this

It might be needed that a [Function Group](#page-8-5) stays longer in its [Function Group](#page-8-7) [State](#page-8-7) when the causing (partial) network set has been switched off or a (partial) network is longer available than the causing [Function Group](#page-8-5) has been switched to [Function Group State](#page-8-7) 'Off'. This is called 'afterrun'. The corresponding timeout-

<span id="page-38-4"></span>**[SWS\_SM\_00304]**{DRAFT} **Network Afterrun** d[State Management](#page-8-1) shall support means to support 'afterrun' to switch off related [Function Groups](#page-8-5) or (partial) networks. The timeout value for this 'afterrun' has to be read from e.g. [Machine Mani-](#page-9-0)

[Execution Management](#page-8-4) is used to execute the [Function Group State](#page-8-7) changes. The decision to change the state of [Machine State](#page-8-6) or the [Function](#page-8-7) [Group State](#page-8-7) of [Function Groups](#page-8-5) might come from inside of [State Manage-](#page-8-1)

39 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

change the state of the (partial) networks accordingly to the NetworkHandle.

[Function Group State](#page-8-7) in the [Machine Manifest](#page-9-0).c*[\(RS\\_SM\\_00400\)](#page-18-0)*

[Group States](#page-8-7) from [Machine Manifest](#page-9-0).c*[\(RS\\_SM\\_00400\)](#page-18-0)*

available from [Machine Manifest](#page-9-0).c*[\(RS\\_SM\\_00400\)](#page-18-0)*

value has to be configured in [Machine Manifest](#page-9-0)

<span id="page-38-0"></span>**7.7 Interaction with Execution Management**

[fest](#page-9-0).c*[\(RS\\_SM\\_00400\)](#page-18-0)*

recognizes a change in NetworkHandle value.c*[\(RS\\_SM\\_00401\)](#page-18-1)*

[ment](#page-8-1) based on [State Managements](#page-8-1) States (or other project specific requirements) or might be requested at [State Management](#page-8-1) from an external [Adaptive Appli-](#page-10-3)

An overview of the interaction of [State Management](#page-8-1), [Execution Management](#page-8-4)

<span id="page-39-2"></span>**Figure 7.8: Switching FunctionGroup State by "Trigger"**

<span id="page-39-0"></span>**[SWS\_SM\_00400] Execution Management** d[State Management](#page-8-1) shall use State-Client API of [Execution Management](#page-8-4) to request a change in the [Function Group](#page-8-7)

[Execution Management](#page-8-4) might not be able to carry out the requested [Function](#page-8-7) [Group State](#page-8-7) change due to several reasons (e.g. corrupted binary). [Execution](#page-8-4)

When [State Management](#page-8-1) gets kIntegrityOrAuthenticityCheckFailed as error to a [Function Group](#page-8-5) SetState request it is expected that every subsequent request for the same [Function Group State](#page-8-7) will fail with the same value. So any further action to solve this issue (e.g. update/fix application) is out of scope of [State Management](#page-8-1). Please note that this error indicates that the trusted platform has been compromised.

<span id="page-39-1"></span>**[SWS\_SM\_00401] Execution Management Results** d[State Management](#page-8-1) shall evaluate the results of request to [Execution Management](#page-8-4). Based on the results

40 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[State Management](#page-8-1) may do project-specific actionsc*[\(RS\\_SM\\_00001\)](#page-16-1)*

[State](#page-8-7) of any [Function Group](#page-8-5)(including [Machine State](#page-8-6)).c*[\(RS\\_SM\\_00001\)](#page-16-1)*

[Management](#page-8-4) returns the result of the request.

and [Adaptive Applications](#page-10-3) is shown in Figure [7.8.](#page-39-2)

[cation](#page-10-3).

Depending on ExecErrc returned by [Execution Management](#page-8-4) during [Function](#page-8-7) [Group State](#page-8-7) transition, [State Management](#page-8-1) can perform variety of countermea-

• request another [Function Group State](#page-8-7) for the same [Function Group](#page-8-5) e.g.

• persist the error information (at least for current power cycle) to not request the [Function Group State](#page-8-7) again, when it is an unrecoverable error e.g. kMeta-

• trigger a system restart (e.g. report wrong supervision checkpoint to PHM, project specific) in case it is a generic unrecoverable error e.g. kGeneralError, kCommu-

Please note that these error reactions are only valid when State Management is individually implemented. When State Machines are used, a change in the StateMachine

Implementation hint: [State Management](#page-8-1) needs to take into account that supervision failures may be reported by [Platform Health Management](#page-8-11) before [Execu](#page-8-4)[tion Management](#page-8-4) has reported that a requested [Function Group State](#page-8-7) has

<span id="page-40-0"></span>**7.8 State Management in a virtualized/hierarchical environment**

On an ECU several machines might run in a virtualized environment. Each of the virtual machines might contain an AUTOSAR Adaptive platform. So therefore each of the virtual machines contain [State Management](#page-8-1). To have coordinated control over the several virtual machines there has to be virtual machine which supervises the whole ECU state. This is not only valid for a virtualized environment, but for a hierarchical

<span id="page-40-1"></span>**[SWS\_SM\_00500]**{DRAFT} **Virtualized/hierarchical State Management** d[State](#page-8-1) [Management](#page-8-1) shall be able to register to the "Trigger" fields of a supervising [State](#page-8-1) [Management](#page-8-1) instance to receive information about the whole ECU state.c*[\(RS\\_SM\\_-](#page-17-4)*

<span id="page-40-2"></span>**[SWS\_SM\_00501]**{DRAFT} **Virtualized/hierarchical State Management internal State** d[State Management](#page-8-1) shall implement means to calculate its internal States based on information from a supervising [State Management](#page-8-1) instance.c*[\(RS\\_SM\\_-](#page-17-4)*

41 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

• request a [Function Group State](#page-8-7) for another [Function Group](#page-8-5)

• ignore the error e.g. kInTransitionToSameState, kAlreadyInState

sures which include but are not limited to following actions

ModelError, kIntegrityOrAuthenticityCheckFailed

state should be configured as error reaction.

nicationError

been reached.

environment, too.

*[00200\)](#page-17-4)*

*[00200\)](#page-17-4)*

set current [Function Group](#page-8-5) to "Off" state

<span id="page-41-0"></span>**7.9 StateManagement lifecyle**

State management lifecycle fully depends on machine state. Details can be found in

State management lifecycle fully depends on machine state. Details can be found in

State management lifecycle fully depends on machine state. Details can be found in

State Management should be configured to run in every Machine State (this includes Startup, Shutdown and Restart) other than Off. This expectation is needed to ensure that there is always a software entity that can introduce changes in the current state of the Machine. If (for example) the system integrator does not configure State Management to be started in Startup Machine State, then Machine will never be able transit to

<span id="page-41-7"></span>**[SWS\_SM\_CONSTR\_00001]**{DRAFT} **Existence of State Management** dAt least one [Modelled Process](#page-8-10) with Process.functionClusterAffinity with the value STATE\_MANAGEMENT shall be configured to run in each MachineFG state except Off, whenever one such [Modelled Process](#page-8-10) is configured to run in MachineFG state

Introducing [StateMachines](#page-9-2) in the scope of [State Management](#page-8-1) will give the integrator the possibility to define which set of [Function Groups](#page-8-5) become active ([Func](#page-8-7)[tion Group State](#page-8-7) != "Off") under a certain condition. The integrator can define

42 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-41-1"></span>**7.9.1 Startup**

<span id="page-41-2"></span>**7.9.2 Shutdown**

<span id="page-41-3"></span>**7.9.3 Restart**

<span id="page-41-4"></span>**7.10 Configuration**

Startup.c*[\(RS\\_SM\\_00001\)](#page-16-1)*

any other state and will be stuck forever in it.

<span id="page-41-5"></span>**7.11 StateManagement StateMachine**

<span id="page-41-6"></span>**7.11.1 StateMachine introduction**

[7.1.1.1](#page-24-0)

[7.1.1.2](#page-24-1)

[7.1.1.3](#page-25-0)

error reactions (violated supervisions, abnormal or unexpected termination) via configuration in the scope of a set of [Function Group States](#page-8-7), reflected by a [StateMa-](#page-9-1)

[StateMachines](#page-9-2) are comprised by set of [StateMachine States](#page-9-1). Each [StateMa](#page-9-2)[chine](#page-9-2) has to have at least five [StateMachine States](#page-9-1): The [Initial State](#page-9-8), [Final State](#page-9-9), PrepareUpdate, VerifyUpdate and PrepareRollback. There probably will be a number of additional project-specific [StateMachine States](#page-9-1) (e.g. degraded States). Each State references an [ActionList](#page-9-3), which is comprised of a set of [ActionListItems](#page-9-4). All [ActionListItems](#page-9-4) in an [ActionList](#page-9-3) are executed as soon as a [StateMachine State](#page-9-1) of a [StateMachine](#page-9-2) is entered. Currently available

• Request [Function Group State](#page-8-7), (represented by meta-class [StateMan-](#page-89-0)

• Start/Stop [StateMachine](#page-9-2), (represented by meta-class [StateManage-](#page-89-1)

• Sleep (represented by meta-class [StateManagementSleepActionItem](#page-89-2)) to

• SetNetworkHandle switches the provided NetworkHandle to the configured state(NoCom or FullCom, see [NmStateRequestEnum](#page-85-0)) (represented by meta-

A [StateMachine State](#page-9-1) change can be triggered by several different types of actors:

• An [Adaptive Application](#page-10-3) (called [SMControlApplication](#page-9-10)) can request [StateMachine State](#page-9-1) change through publicly available interface. Please note

• [Platform Health Management](#page-8-11) and [Execution Management](#page-8-4) can trigger

• [Network Management](#page-8-3) can trigger state change as a result of change in a

• [Update and Configuration Management](#page-8-13) can trigger state change tem-

Current [StateMachine State](#page-9-1) can be published by TriggerOut::Notifier interface

The following figure shows how [Platform Health Management](#page-8-11), [Execution](#page-8-4) [Management](#page-8-4), [Network Management](#page-8-3), [Update and Configuration Manage](#page-8-13)[ment](#page-8-13), [SMControlApplication](#page-9-10) and a [StateMachine](#page-9-2) as part of [State Manage-](#page-8-1)

43 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

• SYNC, (represented by meta-class [StateManagementSyncActionItem](#page-91-0))

[agementSetFunctionGroupStateActionItem](#page-89-0))

delay processing the next [ActionListItems](#page-9-4)

class [StateManagementNmActionItem](#page-88-1))

that IAM configuration may be applied here.

porary caused by processing an update.

state change as a result of an error.

[NmNetworkHandle](#page-85-1).

which is configurable.

[ment](#page-8-1) interact:

[chine State](#page-9-1) of [State Management](#page-8-1).

Types for an [ActionListItem](#page-9-4) are:

[mentStateMachineActionItem](#page-89-1))

**Figure 7.9: Interactions with StateMachine**

**[StateMachines](#page-9-2) are an optional element of [State Management](#page-8-1). However, the integrator can decide to implement [State Management](#page-8-1) fully by its own. This is**

As [State Management](#page-8-1) shall not contain any project-specific logic (under which condition a [StateMachine State](#page-9-1) is requested) it is assumed that a project-specific Process ([SMControlApplication](#page-9-10) ) exists. As [SMControlApplication](#page-9-10) and [StateMachine](#page-9-2) within [State Management](#page-8-1) instance belong together it would make

• The [process](#page-8-9) is configured to run in the same [Function Group State](#page-8-7) like

44 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**achieved by keeping interfaces towards [State Management](#page-8-1) public.**

<span id="page-43-0"></span>**7.11.2 Controlling application for StateMachine States**

sense to instantiate them somehow together like follows:

the [process](#page-8-9) which contains the [StateMachine](#page-9-2).

**Figure 7.10: SMControllApplication and StateManagement Process started together**

**Figure 7.11: SMControllApplication started in initial State of StateManagements**

Even if it would make sense to start these [processs](#page-8-9) as shown above, they could be part of different, decoupled [Function Group States](#page-8-7), depending on project needs.

[SMControlApplication](#page-9-10) is needed when arbitrary state changes could be requested as per [StateMachine](#page-9-2) configuration. If the only functionality provided by [StateMachine](#page-9-2) is the reaction to errors reported by [Platform Health Manage](#page-8-11)[ment](#page-8-11) and/or [Execution Management](#page-8-4), or reaction to changes in NetworkHandles,

45 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

• The [process](#page-8-9) is configured to run in a [Function Group State](#page-8-7), as [Action-](#page-9-4)[ListItem](#page-9-4) in the [ActionList](#page-9-3) referenced by the [Initial State](#page-9-8) of the

[StateMachine](#page-9-2).

**StateMachine**

then there is no need to have a [SMControlApplication](#page-9-10). In that case, [StateMa-](#page-9-2)

<span id="page-45-3"></span>**[SWS\_SM\_CONSTR\_00010]**{DRAFT} **ActionItems in initial StateMachine State** dWhen there is no [SMControlApplication](#page-9-10) at least one [ActionListItem](#page-9-4) in the [ActionList](#page-9-3), referencing the [Initial State](#page-9-8) of the [StateMachine](#page-9-2), shall reference a [Function Group State](#page-8-7) different than "Off" or a Start [StateMachine](#page-9-2) [Ac-](#page-9-4)

The [SMControlApplication](#page-9-10), uses the RequestState method of [StateMachi](#page-76-1)[neService](#page-76-1)(modelled as meta-class [ServiceInterface](#page-86-0)) to request another [StateMachine State](#page-9-1). As not all transitions might be possible(project-specific) a mapping table ([TransitionRequestTable](#page-9-11)) is introduced which maps the input value provided by [SMControlApplication](#page-9-10) to [StateMachines](#page-9-2) next state, depend-

**Figure 7.12: TransitionRequestTable**

Please note that appendix A.10 of TPS Manifest Specification [\[8\]](#page-11-9) shows in detail how the [TransitionRequestTable](#page-9-11) and the [ErrorRecoveryTable](#page-9-12) can be build with

<span id="page-45-0"></span>**[SWS\_SM\_00600]**{DRAFT} **StateMachine service interface** d[State Management](#page-8-1) shall provide an ara::com based service ([StateMachineService](#page-76-1)) for each instance

<span id="page-45-1"></span>**[SWS\_SM\_00618]**{DRAFT} **StateMachine service interface - Offer** dEach configured ara::com based service ([StateMachineService](#page-76-1)) for a [StateMachine](#page-9-2) shall be available (offered) at the time when processing of [ActionListItem](#page-9-4) "StartStateMa-

<span id="page-45-2"></span>**[SWS\_SM\_00619]**{DRAFT} **StateMachine service interface - StopOffer** dEach configured ara::com based service ([StateMachineService](#page-76-1)) for a [StateMachine](#page-9-2) shall be no longer available (offered) at the time when processing of [ActionListItem](#page-9-4)

46 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

of the [StateMachine](#page-9-2) configured.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

"StopStateMachine" is finished.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

chine" is finished.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

[chine](#page-9-2) should start intended functionality when it enters the [Initial State](#page-9-8).

[tionListItem](#page-9-4).c*()*

ing on current [StateMachine State](#page-9-1).

the available meta-class elements.

<span id="page-46-0"></span>**7.11.3 StateMachine design considerations**

[chine](#page-90-1).[category](#page-83-0).

• the whole [Machine](#page-10-7)

[chine State](#page-8-6) ("MachineFG").

Group State" for MachineFG.c*()*

down or Restart state.

• [StateMachine](#page-9-2) [Agents](#page-9-7)(if configured)

of

Even if it is possible to manage all [Function Groups](#page-8-5) within a single [StateMa](#page-9-2)[chine](#page-9-2), it makes sense to control [Function Group States](#page-8-7) of a sub-set of [Func](#page-8-5)[tion Groups](#page-8-5) in separate [StateMachine](#page-9-2) instances. This design decision is heavily project-specific and depends e.g. on the number of installed [Software Clus](#page-10-11)[ters](#page-10-11), amount of [Function Groups](#page-8-5) and their [Function Group States](#page-8-7). With an increasing number of these items and the needed combinations (project-specific), the number of states within a single [StateMachine](#page-9-2) might become very hard to manage. For this reason [State Management](#page-8-1) supports multiple [StateMachine](#page-9-2) instances: As soon as any [StateMachine](#page-9-2) is configured exactly one [StateMachine](#page-9-2) has to have the role of a [Controller](#page-9-6). All other - optionally - configured [StateMachines](#page-9-2) have to have the role of an [Agent](#page-9-7) see [StateManagementStateNotification](#page-90-0).[stateMa-](#page-90-1)

The [Controller](#page-9-6) is the [StateMachine](#page-9-2), which is automatically started, when [State](#page-8-1) [Management](#page-8-1) starts. It is in the responsibility of [Controller](#page-9-6) to manage the life-cyle

[Machine State](#page-8-6) of type [Controller](#page-9-6) is responsible for starting [Machine State](#page-8-6) instances ([Agents](#page-9-7)). Therefore the [Machine State](#page-8-6) of type [Controller](#page-9-6) is the first

<span id="page-46-1"></span>**[SWS\_SM\_00648]**{DRAFT} **StateMachine of type Controller start** dWhen [Mod](#page-8-10)[elled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) starts it shall start

As [Controller](#page-9-6) is managing the life-cycle of the [Machine](#page-10-7) it has to reference [Ma-](#page-8-6)

<span id="page-46-2"></span>**[SWS\_SM\_CONSTR\_00017]**{DRAFT} **ActionListItem "Function Group State" in ActionLists of StateMachine in the Controller** dAll [ActionLists](#page-9-3), referencing states of the [Controller](#page-9-6) [StateMachine](#page-9-2) shall contain [ActionListItem](#page-9-4) "Function

To be able to control life-cycle of the [Machine](#page-10-7) in a consistent way no other [StateMa](#page-9-2)[chine](#page-9-2) than the [Controller](#page-9-6) is able to manage states of MachineFG. This is covered

Please note that the shutdown/ restart of the [Machine](#page-10-7) is achieved by MachineFG Shutdown, respectively Restart state. Therefore it is recommended to configure states for the [Controller](#page-9-6), where the referencing [ActionList](#page-9-3) references MachineFG Shut-

47 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[Machine State](#page-8-6) which has to be started [State Management](#page-8-1) Process.

[StateMachine](#page-9-2) of type [Controller](#page-9-6).c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

by [\[SWS\\_SM\\_CONSTR\\_00017\]](#page-46-2) and [\[SWS\\_SM\\_CONSTR\\_00013\]](#page-48-1).

**Figure 7.13: Example for Controller StateMachineStates with MachineFG**

To support update ability of [StateMachines](#page-9-2) it is needed, that the [Function](#page-8-5) [Groups](#page-8-5), which are provided in the update steps, do not interfere with [Function](#page-8-5) [Groups](#page-8-5), which are not affected by the update. As a [Software Cluster](#page-10-11) is the scope of an update, [Update and Configuration Management](#page-8-13) will provide the list of claimedFunctionGroups of the [Software Cluster](#page-10-11) to be updated. Therefore it is needed that [Agent](#page-9-7) do not manage [Function Groups](#page-8-5) which are claimed by

<span id="page-47-0"></span>**[SWS\_SM\_CONSTR\_00018]**{DRAFT} **Limitations of managed FunctionGroups** [d](#page-9-2) [StateMachines](#page-9-2) in the role [Agent](#page-9-7) shall only manage [Function Groups](#page-8-5) from the

**Figure 7.14: Agent - FunctionGroup relation**

48 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

different [Software Clusters](#page-10-11).

same set of claimedFunctionGroups.c*()*

Please note that a [Controller](#page-9-6) could manage [Function Groups](#page-8-5) which are claimed by different [Software Clusters](#page-10-11), but that feature is only recommended to be used

When a [StateMachine](#page-9-2) exits it shall leave the system in a consistent state. This means that no [Function Group](#page-8-5), which are under control of the [StateMachine](#page-9-2) should be in a state where no further influence on their state can be taken as error reaction. Therefore all controlled [Function Groups](#page-8-5) shall be in "Off" state thus they

<span id="page-48-2"></span>**[SWS\_SM\_CONSTR\_00011]**{DRAFT} **Function Group States referenced in the final state of a StateMachine** dThe [ActionList](#page-9-3) referenced by the [Final State](#page-9-9) of a [StateMachine](#page-9-2) shall only contain [ActionListItem](#page-9-4)s that reference the "Off" state

<span id="page-48-3"></span>**[SWS\_SM\_CONSTR\_00012]**{DRAFT} **Stop running StateMachines in the final state of a StateMachine** dWhen any [StateMachine](#page-9-2) was started by Start [StateMa](#page-9-2)[chine](#page-9-2) [ActionListItem](#page-9-4), and not stopped before, the [Final State](#page-9-9) shall contain

To keep a consistent [Function Group State](#page-8-7) it is needed, that no [Function](#page-8-5) [Group](#page-8-5) is controlled by different [StateMachines](#page-9-2), as it would not be clear which

**Figure 7.15: Function Group controlled by single StateMachine**

<span id="page-48-1"></span>**[SWS\_SM\_CONSTR\_00013]**{DRAFT} **Function Group shall only be controlled by single StateMachine** dA [Function Group](#page-8-5) shall only be referenced by [ActionLis-](#page-9-4)

49 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

when no [Agents](#page-9-7) are configured.

do not cause any error.

<span id="page-48-0"></span>**7.11.4 StateMachine general conditions**

of the controlled [Function Group](#page-8-5).c*()*

[StateMachine](#page-9-2) is finally responsible.

[tItems](#page-9-4) of exactly one [StateMachine](#page-9-2).c*()*

[ActionListItem](#page-9-4)s to stop all running [StateMachines](#page-9-2)c*()*

<span id="page-49-0"></span>**7.11.5 StateMachine state changes**

as the ExecutionErrorc*()*

[Execution Management](#page-8-4).

• set internal flag [ErrorRecoveryOngoing](#page-9-13)

[ErrorRecoveryTable](#page-9-12)

rent [StateMachine State](#page-9-1)

shall

[Error](#page-85-3)) to the required [StateMachine State](#page-9-1).

One of the important configuration abilities is to define which [StateMachine State](#page-9-1) shall be entered on which error. The reaction is the same, independent if the issue is reported by [Platform Health Management](#page-8-11) or [Execution Manage](#page-8-4)[ment](#page-8-4), as the issue causing [process](#page-8-9) is the same. To achieve this, a mapping table, the [ErrorRecoveryTable](#page-9-12) is introduced, which maps the Execution-Error::EventexecutionError (modelled as [ProcessExecutionError](#page-85-2).[execution-](#page-85-3)

**Figure 7.16: ErrorRecoveryTable**

<span id="page-49-2"></span>**[SWS\_SM\_CONSTR\_00014]**{DRAFT} **Handling of non-mapped ExecutionError** dEach [ErrorRecoveryTable](#page-9-12) shall have exactly one entry configured with value ANY

The ANY entry will be used to change to the configured [StateMachine State](#page-9-1) when a not configured ExecutionError is reported by [Platform Health Management](#page-8-11) or

<span id="page-49-1"></span>**[SWS\_SM\_00601]**{DRAFT} **StateMachine error notification reaction** dWhen ExecutionError::EventexecutionError is reported via ara::phm::RecoveryAction::RecoveryHandler (modelled as [StateManagemen-](#page-87-1)[PhmErrorInterface](#page-87-1) from [Platform Health Management](#page-8-11) or via undefined-StateCallback or SetState from ara::exec::StateClient (modelled as [StateMan](#page-88-2)[agementEmErrorInterface](#page-88-2)) from [Execution Management](#page-8-4), [StateMachine](#page-9-2)

• evaluate the next [StateMachine State](#page-9-1) configured for executionError from

• stop processing [ActionListItems](#page-9-4) from the [ActionList](#page-9-3) referencing the cur-

50 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

To ensure that all errors are covered the following constraint is needed:

• switch to the next [StateMachine State](#page-9-1) immediately and start processing [ActionListItems](#page-9-4) from the [ActionList](#page-9-3) referencing this [StateMachine](#page-9-1)

<span id="page-50-0"></span>**[SWS\_SM\_00602]**{DRAFT} **StateMachine ErrorRecoveryOngoing flag reset** dThe internal [ErrorRecoveryOngoing](#page-9-13) flag shall be reset, when all [ActionListItems](#page-9-4) of an [ActionList](#page-9-3) referencing a [StateMachine State](#page-9-1), which is requested due to

When an request to change a [StateMachine State](#page-9-1) is issued by a [SMControlAp-](#page-9-10)

<span id="page-50-1"></span>**[SWS\_SM\_00603]**{DRAFT} **StateMachine service interface RequestState - not allowed transition** dThe [RequestState](#page-76-4) method shall return [kTransitionNotAl](#page-79-4)[lowed](#page-79-4) if the current state of the [StateMachine](#page-9-2) is not configured for the [Transi](#page-76-5)[tionRequest](#page-76-5) value in [TransitionRequestTable](#page-9-11) and shall cease any further pro-

<span id="page-50-2"></span>**[SWS\_SM\_00604]**{DRAFT} **StateMachine service interface RequestState - invalid transition** dThe [RequestState](#page-76-4) method shall return [kInvalidValue](#page-79-5) if [Tran](#page-76-5)[sitionRequest](#page-76-5) value is not configured in [TransitionRequestTable](#page-9-11) and shall

<span id="page-50-3"></span>**[SWS\_SM\_00605]**{DRAFT} **StateMachine service interface RequestState - recovery ongoing** dThe [RequestState](#page-76-4) method shall return [kRecoveryTransitionOn](#page-79-6)[going](#page-79-6) if internal flag [ErrorRecoveryOngoing](#page-9-13) is set and shall cease any further

<span id="page-50-4"></span>**[SWS\_SM\_00606]**{DRAFT} **Canceling ongoing state transition of StateMachine** dIf transition request was accepted, [RequestState](#page-76-4) method shall return [kCanceled](#page-79-7) to previous [RequestState](#page-76-4) requests if any is still pending for the [StateMachine](#page-9-2).c

<span id="page-50-5"></span>**[SWS\_SM\_00607]**{DRAFT} **StateMachine transition execution** dWhen [StateMa-](#page-9-2)

• evaluate the next [StateMachine State](#page-9-1) configured for TransitionRequest value

• stop processing [ActionListItems](#page-9-4) from the [ActionList](#page-9-3) referencing the cur-

• switch to the next [StateMachine State](#page-9-1) immediately and start processing [ActionListItems](#page-9-4) from the [ActionList](#page-9-3) referencing this [StateMachine](#page-9-1)

51 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

cease any further processing of the request.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

error reaction, are successfully processed.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

[State](#page-9-1)

c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

rent [StateMachine State](#page-9-1)

c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

[State](#page-9-1).

[plication](#page-9-10) there are more steps to consider:

cessing of the request.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

processing of the request.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

and current state from [TransitionRequestTable](#page-9-11)

[chine](#page-9-2) receives a valid state change request it shall

There is another source for [StateMachine State](#page-9-1) change requests: [Network](#page-8-3) [Management](#page-8-3) NetworkHandle changes. As NetworkHandles are modelled as Port-Prototypes, they can be used as input towards [TransitionRequestTable](#page-9-11). This means that a change in a NetworkHandle from NoCom to FullCom (or vice versa) will trigger [StateMachine States](#page-9-1) when configured (and conditions are met). To make this work a mapping [NmInteractsWithSmMapping](#page-84-2) between [NmNetworkHandle](#page-85-1) and [StateManagementStateRequest](#page-90-2)(as "input" to the transition table) has to be

**Figure 7.17: Extended transition request table**

<span id="page-51-0"></span>**[SWS\_SM\_00620]**{DRAFT} **StateMachine transition - NetworkHandle goes to Full-Com** dWhen [StateMachine](#page-9-2) receives a change of a NetworkHandle to FullCom it

• evaluate the next [StateMachine State](#page-9-1) configured for TransitionRequest value

• stop processing [ActionListItems](#page-9-4) from the [ActionList](#page-9-3) referencing the cur-

• switch to the next [StateMachine State](#page-9-1) immediately and start processing [ActionListItems](#page-9-4) from the [ActionList](#page-9-3) referencing this [StateMachine](#page-9-1)

<span id="page-51-1"></span>**[SWS\_SM\_00621]**{DRAFT} **StateMachine transition - NetworkHandle goes to No-Com** dWhen [StateMachine](#page-9-2) receives a change of a NetworkHandle to NoCom it

• evaluate the next [StateMachine State](#page-9-1) configured for TransitionRequest value

• stop processing [ActionListItems](#page-9-4) from the [ActionList](#page-9-3) referencing the cur-

52 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

and current state from [TransitionRequestTable](#page-9-11)

and current state from [TransitionRequestTable](#page-9-11)

rent [StateMachine State](#page-9-1)

rent [StateMachine State](#page-9-1)

c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005,](#page-17-2) [RS\\_SM\\_00401\)](#page-18-1)*

configured.

shall

shall

[State](#page-9-1).

• switch to the next [StateMachine State](#page-9-1) immediately and start processing [ActionListItems](#page-9-4) from the [ActionList](#page-9-3) referencing this [StateMachine](#page-9-1)

[ActionLists](#page-9-3) are a collection of [ActionListItems](#page-9-4) and are referencing a [StateMachine State](#page-9-1). An [ActionList](#page-9-3), respectively its [ActionListItems](#page-9-4) are executed as soon as a [StateMachine State](#page-9-1) is entered. [ActionLists](#page-9-3) are repre-

• SetNetworkHandle switches the provided NetworkHandle to the configured

<span id="page-52-2"></span>**[SWS\_SM\_00608]**{DRAFT} **ActionListItem - Function Group State** dWhen a Function Group State [ActionListItem](#page-9-4) is found in the [ActionLists](#page-9-3), [StateMachine](#page-9-2) shall request the configured [Function Group State](#page-8-7) from [Execution Manage-](#page-8-4)

To enable [State Management](#page-8-1) to build a [Function Group](#page-8-5) dependency the [Ac-](#page-9-4)

<span id="page-52-3"></span>**[SWS\_SM\_00609]**{DRAFT} **ActionList processing order** dThe [ActionListItems](#page-9-4) in the [ActionLists](#page-9-3) shall be processed in the order they are configured.c*[\(RS\\_SM\\_-](#page-16-1)*

To fully support this kind of dependency a "SYNC" item is introduced, that waits till all

53 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[State](#page-9-1).

c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005,](#page-17-2) [RS\\_SM\\_00401\)](#page-18-1)*

sented by meta-class [StateManagementActionList](#page-88-0).

<span id="page-52-0"></span>**7.11.6 StateMachine ActionLists**

<span id="page-52-1"></span>**7.11.7 StateMachine ActionListItems**

• Stop a [StateMachine](#page-9-2)

state(NoCom or FullCom)

[ment](#page-8-4).c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

• the beginning of the [ActionList](#page-9-3)

*[00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

[ActionListItems](#page-9-4) since

• the last "SYNC" item

have been successfully executed.

There are multiple kinds of [ActionListItems](#page-9-4):

• Requesting a [Function Group State](#page-8-7)

• Start a [StateMachine](#page-9-2) with optional parameter state

• SYNC to sync between different [ActionListItems](#page-9-4)

• Sleep to delay processing the next [ActionListItems](#page-9-4)

[tionListItems](#page-9-4) shall be executed in the order they are configured.

<span id="page-53-0"></span>**[SWS\_SM\_00610]**{DRAFT} **processing SYNC ActionListItem** dWhen processing "SYNC" [ActionListItem](#page-9-4) on the list, [StateMachine](#page-9-2) shall wait until all previously processed [ActionListItems](#page-9-4) are finished before moving to the next item after

<span id="page-53-1"></span>**[SWS\_SM\_00611]**{DRAFT} **processing ActionListItem** d[ActionListItems](#page-9-4) shall be processed in parallel unless SYNC [ActionListItem](#page-9-4) is processed.c*[\(RS\\_SM\\_-](#page-16-1)*

**Figure 7.18: Parallel ActionListItem execution and SYNC**

Please note that parallel execution of the [ActionListItems](#page-9-4) is heavily dependent of

54 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

the implementation and the underlaying hardware and operating system

"SYNC".c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

*[00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

As - together with the "SYNC" [ActionListItem](#page-9-4) - [Function Group State](#page-8-7) dependencies can be realized, the referenced [Function Groups](#page-8-5) can be given in an

**Figure 7.19: Arbitrary order for ActionListItems**

To ensure that no [Function Group](#page-8-5) is missed in any state, as it might lead to inconsistencies in the expected functionality, it is needed within a single [StateMachine](#page-9-2), that each [ActionList](#page-9-3) contains the same [Function Groups](#page-8-5), even if their state does not

55 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

change from a [StateMachine State](#page-9-1) to another.

arbitrary order to fulfill the project-specific needs.

<span id="page-55-1"></span>**[SWS\_SM\_CONSTR\_00015]**{DRAFT} **Completeness of controlled Function Groups** dEach [ActionList](#page-9-3) referencing different [StateMachine States](#page-9-1) of the

**Figure 7.20: Completeness of controlled Function Groups**

The [ActionListItem](#page-9-4) approach offers the ability to start/stop [StateMachine](#page-9-2) in-

To reduce complexity in configuration there should be only one level of [StateMachine](#page-9-2) nesting. Therefore, only the [StateMachine](#page-9-2) with the role [Controller](#page-9-6) should be

56 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-55-0"></span>**7.11.8 Controlling multiple StateMachine Instances**

stances, as it might be needed in a project-specific environment.

used to Start/Stop other [StateMachine](#page-9-2) instances, called [Agents](#page-9-7).

same [StateMachine](#page-9-2) shall reference the same set of [Function Groups](#page-8-5).c*()*

<span id="page-56-4"></span>**[SWS\_SM\_CONSTR\_00019]**{DRAFT} **Usage of ActionListItem "StartStateMachine" and "StopStateMachine"** dOnly the [StateMachine](#page-9-2) with the role [Con](#page-9-6)[troller](#page-9-6) shall use the [ActionListItem](#page-9-4) "StartStateMachine" and "StopStateMa-

<span id="page-56-5"></span>**[SWS\_SM\_CONSTR\_00016]**{DRAFT} **Completeness of controlled StateMachines** dEach ActionList referencing a [StateMachine State](#page-9-1) of the same [StateMachine](#page-9-2)

<span id="page-56-0"></span>**[SWS\_SM\_00612]**{DRAFT} **ActionListItem "Start StateMachine" without parameter, StateMachine is not running** dWhen the [ActionListItem](#page-9-4) "Start StateMachine" is processed, the referenced [StateMachine](#page-9-2) shall be started. The [StateMachine](#page-9-2)

<span id="page-56-2"></span>**[SWS\_SM\_00622]**{DRAFT} **ActionListItem "Start StateMachine" with parameter, StateMachine is not running** dWhen the [ActionListItem](#page-9-4) "Start StateMachine" is processed, the referenced [StateMachine](#page-9-2) shall be started. The [StateMachine](#page-9-2) shall transition to the state, which is provided as parameter.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_-](#page-17-2)*

<span id="page-56-1"></span>**[SWS\_SM\_00613]**{DRAFT} **ActionListItem "Start StateMachine" - without parameter, StateMachine is already running** dWhen the [ActionListItem](#page-9-4) "Start StateMachine" is processed, and the referenced [StateMachine](#page-9-2) is already started, this pro-

<span id="page-56-3"></span>**[SWS\_SM\_00623]**{DRAFT} **ActionListItem "Start StateMachine" - with parameter, StateMachine is already running** dWhen the [ActionListItem](#page-9-4) "Start StateMachine" is processed, and the referenced [StateMachine](#page-9-2) is already started, the [StateMachine](#page-9-2) shall transition to the state, which is provided as parameter.c*[\(RS\\_-](#page-16-1)*

57 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

shall transition to the configured initial state.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

shall reference the same set of controlled [StateMachines](#page-9-2).c*()*

cessing shall be skipped.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

chine".c*()*

*[SM\\_00005\)](#page-17-2)*

*[SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

**Figure 7.21: StartStateMachine decision tree**

<span id="page-57-1"></span>**[SWS\_SM\_00614]**{DRAFT} **ActionListItem "Stop StateMachine" processing** dWhen the [ActionListItem](#page-9-4) "Stop StateMachine" is processed, the [StateMachine](#page-9-2)

<span id="page-57-2"></span>**[SWS\_SM\_00615]**{DRAFT} **ActionListItem "Stop StateMachine" processing - StateMachine is not running** dWhen the [ActionListItem](#page-9-4) "Stop StateMachine" is processed, and the [StateMachine](#page-9-2) with the provided ID is not running, this processing

To support timed actions of [StateMachine States](#page-9-1) e.g. to realize "afterrun use-

<span id="page-57-3"></span>**[SWS\_SM\_00624]**{DRAFT} **ActionListItem - Sleep** dWhen a Sleep [ActionLis](#page-9-4)[tItem](#page-9-4) is found in the [ActionLists](#page-9-3), [StateMachine](#page-9-2) shall delay processing next [ActionListItem](#page-9-4) on the [ActionLists](#page-9-3) for the configured time.c*[\(RS\\_SM\\_00001,](#page-16-1)*

Please note that Sleep [ActionListItem](#page-9-4) will not "block" processing incoming triggers meanwhile. This means that a call to [RequestState](#page-76-4), an error Notification ([\[SWS\\_SM\\_00601\]](#page-49-1)) or a change in a [NmNetworkHandle](#page-85-1) ([\[SWS\\_SM\\_00620\]](#page-51-0) / [\[SWS\\_SM\\_00621\]](#page-51-1)) for the sleeping the [StateMachine State](#page-9-1) might cause a

58 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

with the provided ID shall be stopped.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

shall be skipped.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

cases" the Sleep [ActionListItem](#page-9-4) was introduced.

[StateMachine State](#page-9-1) change (depending on configuration).

<span id="page-57-0"></span>**7.11.9 ActionListItem Sleep**

*[RS\\_SM\\_00005\)](#page-17-2)*

**Figure 7.22: Example for an ActionList using ActionListItem Sleep**

To support switching of NetworkHandles within [StateMachine States](#page-9-1) the Set-NetworkHandle [ActionListItem](#page-9-4) was introduced. To make this work a mapping [SmInteractsWithNmMapping](#page-86-1) between [NmNetworkHandle](#page-85-1) and [StateManage-](#page-88-1)

<span id="page-58-1"></span>**[SWS\_SM\_00625]**{DRAFT} **ActionListItem - SetNetworkHandle FullCom** dWhen a SetNetworkHandle [ActionListItem](#page-9-4) with parameter FullCom is found in the [ActionLists](#page-9-3), [StateMachine](#page-9-2) shall set the corresponding NetworkHandle to Full-

<span id="page-58-2"></span>**[SWS\_SM\_00626]**{DRAFT} **ActionListItem - SetNetworkHandle NoCom** dWhen a SetNetworkHandle [ActionListItem](#page-9-4) with parameter NoCom is found in the [Ac](#page-9-3)[tionLists](#page-9-3), [StateMachine](#page-9-2) shall set the corresponding NetworkHandle to NoCom.c

59 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-58-0"></span>**7.11.10 ActionListItem SetNetworkHandle**

[mentNmActionItem](#page-88-1) has to be configured.

Com.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005,](#page-17-2) [RS\\_SM\\_00401\)](#page-18-1)*

*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005,](#page-17-2) [RS\\_SM\\_00401\)](#page-18-1)*

**Figure 7.23: Afterrun example using the SetNetworkHandle in combination with Sleep**

As [State Management](#page-8-1)'s [StateMachine States](#page-9-1) reflect the current functionality of a [Machine](#page-10-7), which might be in the interest of several entities in the [Machine](#page-10-7) (e.g. Firewall, SystemHealthManagement, ...) it shall be possible to make the [StateMa](#page-9-1)[chine States](#page-9-1) available to them. Therefore, it shall be possible to configure a TriggerOut::Notifier service interface (modelled as meta-class [ServiceInterface](#page-86-0)) for a

60 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-59-0"></span>**7.11.11 StateMachine State notification**

[StateMachine](#page-9-2).

**Figure 7.24: Value of configured TriggerOut::Notifier field**

<span id="page-60-1"></span>**[SWS\_SM\_00616]**{DRAFT} **Notifier value during StateMachine State transition** dWhen a TriggerOut interface is configured for the [StateMachine](#page-9-2) and a [StateMa](#page-9-1)[chine State](#page-9-1) transition has been started, the value of the "Notifier" field shall be set

Please note that the value "inTransition" is set independently of the source ([Platform](#page-8-11) [Health Management](#page-8-11), [Execution Management](#page-8-4), [SMControlApplication](#page-9-10), ...) and is kept, even if another [StateMachine State](#page-9-1) transition, as reaction to an er-

<span id="page-60-2"></span>**[SWS\_SM\_00617]**{DRAFT} **Notifier value after StateMachine State transition** dWhen a TriggerOut interface is configured for the [StateMachine](#page-9-2)the value of the "Notifier" field shall be set to the current [StateMachine State](#page-9-1) as soon as all [Action-](#page-9-4)[ListItems](#page-9-4) (in the [ActionList](#page-9-3) referencing the current [StateMachine State](#page-9-1)) have been executed and all results have been collected.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_-](#page-17-2)*

<span id="page-60-0"></span>**7.11.12 StateMachine support for Update and Configuration Management**

To support [Update and Configuration Management](#page-8-13) [\[7\]](#page-11-8) during [Machine](#page-10-7) update, [State Management](#page-8-1) provides [UpdateRequest](#page-74-3) interface. In general, update

61 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

to "inTransition".c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

ror notification, is performed.

*[00005\)](#page-17-2)*

process can be roughly divided into five steps (when we look from [State Manage-](#page-8-1)

This section provides a closer look at how [Machine](#page-10-7) update is realized using

The [Update and Configuration Management](#page-8-13) expects that a single logical entity will be responsible for [StateMachine](#page-9-2) during update session. For this reason it is needed to restrict who can instantiate [UpdateRequest](#page-74-3) interface and how many

<span id="page-61-2"></span>**[SWS\_SM\_CONSTR\_00020]**{DRAFT} **Upper multiplicity of UpdateRequest interface** dIn the context of [Machine](#page-10-7) there shall be at most one instance of [Up](#page-74-3)[dateRequest](#page-74-3) interface at the time when the creation of the manifest is finished.c

<span id="page-61-0"></span>**[SWS\_SM\_00629]**{DRAFT} **Only Process controlling StateMachine of type Controller can provide UpdateRequest interface** dOnly [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) shall be able to instantiate [UpdateRequest](#page-74-3) in-

[Machine](#page-10-7) update starts with [Update and Configuration Management](#page-8-13) calling [RequestUpdateSession](#page-74-4) method. The [Modelled Process](#page-8-10) controlling [StateMa](#page-9-2)[chine](#page-9-2) of type [Controller](#page-9-6) cannot decide on its own if the update can be started. This decision is delegated to [SMControlApplication](#page-9-10), where project specific logic can asses if update process can be started. [SMControlApplication](#page-9-10) has to set [UpdateAllowed](#page-77-3) accordingly. Please note that it is expected the feasibility of an update campaign should be assessed at the vehicle level and [Update and Configu](#page-8-13)[ration Management](#page-8-13) is not expected to call [RequestUpdateSession](#page-74-4) without upfront synchronization. However, update campaign may involve multiple [Machines](#page-10-7) and therefore take some time. During this time local circumstances may change and for

When [SMControlApplication](#page-9-10) does not allow update, [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) should refuse update request from [Up-](#page-8-13)

<span id="page-61-1"></span>**[SWS\_SM\_00630]**{DRAFT} **Rejection of update session** dWhen [UpdateAllowed](#page-77-3) is set to [kUpdateNotAllowed](#page-70-2), [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) shall return [kRejected](#page-79-8) error from the [RequestUpdateSession](#page-74-4)

62 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

• Verification of the software after deployment on the [Machine](#page-10-7).

• Potential rollback of the software deployed to the [Machine](#page-10-7).

[ment](#page-8-1) point of view):

[StateMachines](#page-9-2).

• Starting update session.

• Finishing update session.

instances are permitted per [Machine](#page-10-7).

*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

terface.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

this reason call to [RequestUpdateSession](#page-74-4) is necessary.

[date and Configuration Management](#page-8-13).

method.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

• Preparing for update.

If [SMControlApplication](#page-9-10) allow update session to start, [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) should return a positive response back

<span id="page-62-0"></span>**[SWS\_SM\_00631]**{DRAFT} **Acceptance of update session** dWhen [UpdateAl](#page-77-3)[lowed](#page-77-3) is set to [kUpdateAllowed](#page-70-3), [Modelled Process](#page-8-10) controlling [StateMa](#page-9-2)[chine](#page-9-2) of type [Controller](#page-9-6) shall return success from the [RequestUpdateSession](#page-74-4)

Please note that it is deliberately left as an implementation detail when [Request-](#page-76-4)[State](#page-76-4) method should be blocked. [AUTOSAR Adaptive Platform](#page-10-1) will only specify the latest point in time when this should happen. Implementations may choose to keep [StateMachine](#page-9-2) of type [Controller](#page-9-6) more responsive, by accepting state change requests, in case there is a delay between calling [RequestUpdateSession](#page-74-4) and actual

Preparation for update marks the next step in the update process. Before [Update and](#page-8-13) [Configuration Management](#page-8-13) can perform any software changes, all [StateMa](#page-9-2)[chines](#page-9-2) affected by this update should be adequately prepared. For this reason every [StateMachine](#page-9-2) should have a dedicated state configured and in that state all necessary actions should be performed. For simplicity reasons, if there is no need to perform any special operations before update can be started, all [Function Groups](#page-8-5) managed

<span id="page-62-2"></span>**[SWS\_SM\_CONSTR\_00021]**{DRAFT} **Existence of StateMachine PrepareUpdate state** dEach configured [StateMachine](#page-9-2) shall have corresponding PrepareUpdate [StateMachine State](#page-9-1) configured, at the time when the creation of the manifest is

When [Update and Configuration Management](#page-8-13) invoke [PrepareUpdate](#page-75-0) method, actions that needs to be performed by [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) are relatively simple. As [Update and](#page-8-13) [Configuration Management](#page-8-13) needs exclusive access to the [Machine](#page-10-7) and [StateMachine](#page-9-2) of type [Controller](#page-9-6) can not only command [Function Groups](#page-8-5), but also others [StateMachines](#page-9-2), it should prevent any further changes to its own [StateMachine State](#page-9-1) to avoid a situation where, for example, a [Function Group](#page-8-5)

<span id="page-62-1"></span>**[SWS\_SM\_00632]**{DRAFT} **Block RequestState method after PrepareUpdate call** dAny call to [RequestState](#page-76-4) for [StateMachine](#page-9-2) of type [Controller](#page-9-6) shall return [kUpdateInProgress](#page-79-9) once [PrepareUpdate](#page-75-0) method has been invoked.c*[\(RS\\_SM\\_-](#page-16-1)*

Please note that once a call to [RequestState](#page-76-4) of [StateMachine](#page-9-2) of type [Con](#page-9-6)[troller](#page-9-6) has been answered with [kUpdateInProgress](#page-79-9), each consecutive call should be answered with [kUpdateInProgress](#page-79-9), until [Update and Configura-](#page-8-13)

After preventing changes to the internal state, [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) needs to identify which parts of the [Machine](#page-10-7)

63 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[tion Management](#page-8-13) calls [StopUpdateSession](#page-74-6) (see [\[SWS\\_SM\\_00647\]](#page-67-0)).

to [Update and Configuration Management](#page-8-13).

by [StateMachine](#page-9-2) can be transitioned to the Off state.

finished.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

is at the same time updated and activated.

*[00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

method.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

start of the update process.

are affected and should transition any affected [StateMachines](#page-9-2) to the PrepareUpdate state. Identification can be based on the list that [Update and Configuration](#page-8-13) [Management](#page-8-13) supplies as a parameter to the [PrepareUpdate](#page-75-0) method. Additionally any [StateMachine](#page-9-2) of type [Agent](#page-9-7), that is affected by the update session, shall be

<span id="page-63-0"></span>**[SWS\_SM\_00633]**{DRAFT} **Transition affected StateMachines to PrepareUpdate state** d[Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6), during a call to [PrepareUpdate](#page-75-0) method, shall transition every affected [StateMachine](#page-9-2) to

<span id="page-63-1"></span>**[SWS\_SM\_00634]**{DRAFT} **Shutdown of affected StateMachines during a call to PrepareUpdate method** d[Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6), during a call to [PrepareUpdate](#page-75-0) method, shall stop every affected

Please note that it is expected that [\[SWS\\_SM\\_00634\]](#page-63-1) is only executed after a success-

Stopping an [StateMachine](#page-9-2) effectively transition all [Function Groups](#page-8-5) managed by that [StateMachine](#page-9-2), to the Off state. For this reason a transition to the Off state in [\[SWS\\_SM\\_CONSTR\\_00021\]](#page-62-2) is not mandatory, but can be performed for clarity

If any of the steps required to prepare for update fails, [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) should return an error to [Update and Con](#page-8-13)[figuration Management](#page-8-13). For example, a transition of affected [StateMachine](#page-9-2) to the PrepareUpdate state could fail. Continuing in such a scenario can be potentially fatal, as not all operations configured for that state were executed. In such scenario

<span id="page-63-2"></span>**[SWS\_SM\_00635]**{DRAFT} **Failing to prepare for update** dIf [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) fails to prepare for the update process, it shall return [kFailed](#page-79-10) error from the [PrepareUpdate](#page-75-0) method.c*[\(RS\\_SM\\_-](#page-16-1)*

When [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) is finally ready for update it should return a positive response back to [Update and Config-](#page-8-13)

<span id="page-63-3"></span>**[SWS\_SM\_00636]**{DRAFT} **Successful preparation for update** dWhen [Modelled](#page-8-10) [Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) successfully prepares for update, it shall return success from the [PrepareUpdate](#page-75-0) method.c*[\(RS\\_SM\\_00001,](#page-16-1)*

After [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) successfully prepared for update, [Update and Configuration Management](#page-8-13) will perform any necessary changes. When deployment is finished it is needed to verify if software was successfully updated. Software verification happens during a call to [VerifyUp](#page-75-1)[date](#page-75-1) method. Here the steps that needs to be performed by [Modelled Process](#page-8-10)

64 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

stopped as a part of preparation process.

reasons.

*[00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

[uration Management](#page-8-13).

*[RS\\_SM\\_00005\)](#page-17-2)*

the PrepareUpdate state.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

[StateMachine](#page-9-2) of type [Agent](#page-9-7).c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

ful execution of [\[SWS\\_SM\\_00633\]](#page-63-0) for a particular [StateMachine](#page-9-2).

the [Machine](#page-10-7) itself is not considered to be prepared for update.

controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) are analogous to the steps for update preparation and thus will be discussed in less details. Each [StateMachine](#page-9-2) should have VerifyUpdate state configured and in this state all necessary steps need to verify that software was successfully updated, should be configured. It is recommended that Verify state, which is mandatory for every [Function Group](#page-8-5), is

<span id="page-64-2"></span>**[SWS\_SM\_CONSTR\_00022]**{DRAFT} **Existence of StateMachine VerifyUpdate state** dEach configured [StateMachine](#page-9-2) shall have corresponding VerifyUpdate [StateMachine State](#page-9-1) configured, at the time when the creation of the manifest is

Before starting verification, it is needed to block [RequestState](#page-76-4) method - when not already done. Not every update session will require a call to [PrepareUpdate](#page-75-0) method.

<span id="page-64-0"></span>**[SWS\_SM\_00637]**{DRAFT} **Block RequestState method after VerifyUpdate call** dAny call to [RequestState](#page-76-4) for [StateMachine](#page-9-2) of type [Controller](#page-9-6) shall return [kUpdateInProgress](#page-79-9) once [VerifyUpdate](#page-75-1) method has been invoked.c*[\(RS\\_SM\\_-](#page-16-1)*

As the next step, transition of all affected [StateMachines](#page-9-2) to the VerifyUpdate state is needed. When identifying which [StateMachines](#page-9-2) are affected, the list that [Update and Configuration Management](#page-8-13) supplies as a parameter to the [Veri-](#page-75-1)

<span id="page-64-1"></span>**[SWS\_SM\_00638]**{DRAFT} **Transition affected StateMachines to VerifyUpdate state** d[Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6), during a call to [VerifyUpdate](#page-75-1) method, shall transition every affected [StateMachine](#page-9-2) to

As all affected [StateMachines](#page-9-2) (except [Controller](#page-9-6)) are stopped, this implies that

**Figure 7.25: Example for StateMachineState VerifyUpdate for an Agent**

65 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

used.

finished.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

*[00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

[fyUpdate](#page-75-1) method can be used.

they need to be started first.

This is especially true when new functionality is installed.

the VerifyUpdate state.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

To enable a [StateMachine](#page-9-2) of type [Agent](#page-9-7) to fulfill all steps which are needed in the [StateMachine State](#page-9-1) VerifyUpdate, it is needed that the [StateMachine](#page-9-1)

<span id="page-65-4"></span>**[SWS\_SM\_00649]**{DRAFT} **Block RequestState method in VerifyUpdate state** dAny call to [RequestState](#page-76-4) for [StateMachine](#page-9-2) of type [Agent](#page-9-7) shall return [kUp](#page-79-9)[dateInProgress](#page-79-9) when current [StateMachine State](#page-9-1) is VerifyUpdate.c*[\(RS\\_-](#page-16-1)*

For the same reason it is needed that changes in NetworkHandles are not evaluated during [StateMachines](#page-9-2) of type [Agent](#page-9-7) are in [StateMachine State](#page-9-1) VerifyUp-

<span id="page-65-0"></span>**[SWS\_SM\_00627]**{DRAFT} **Evaluation of NetworkHandle changes during VerifyUpdate state** d[StateMachines](#page-9-2) of type [Agent](#page-9-7) shall keep their [StateMachine](#page-9-1) [State](#page-9-1), when current [StateMachine State](#page-9-1) is VerifyUpdate and changes in a

This is only needed for [StateMachine State](#page-9-1) VerifyUpdate and not for PrepareUpdate and PrepareRollback, as the corresponding [StateMachine](#page-9-2) will be

As [StateMachine State](#page-9-1) of [StateMachine](#page-9-2) of type [Controller](#page-9-6) should not change during an "active update session" it is additionally needed, that its [StateMa-](#page-9-1)

<span id="page-65-1"></span>**[SWS\_SM\_00628]**{DRAFT} **Evaluation of NetworkHandle changes for [StateMa](#page-9-2)[chine](#page-9-2) of type [Controller](#page-9-6)** d[StateMachine](#page-9-2) of type [Controller](#page-9-6) shall keep its [StateMachine State](#page-9-1), when the [RequestState](#page-76-4) for [StateMachine](#page-9-2) of type [Agent](#page-9-7) returns [kUpdateInProgress](#page-79-9) and changes in a [NmNetworkHandle](#page-85-1) are recognized.c

[Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) needs to check the result of all operations needed for verification. For example, if the VerifyUpdate state for [StateMachine](#page-9-2) of type [Agent](#page-9-7) requires a [Function Group](#page-8-5) state transition and that transition is unsuccessful, [StateMachine](#page-9-2) of type [Agent](#page-9-7) should pass this information to the[Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Con](#page-9-6)[troller](#page-9-6). As mentioned earlier this cooperation is not restricted to the VerifyUpdate. The result of verification should be ultimately passed back to [Update and](#page-8-13)

<span id="page-65-2"></span>**[SWS\_SM\_00639]**{DRAFT}**Unsuccessful verification of updated software** dIf [Mod](#page-8-10)[elled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) fails to verify updated software, it shall return [kFailed](#page-79-10) error from the [VerifyUpdate](#page-75-1) method.c*[\(RS\\_-](#page-16-1)*

<span id="page-65-3"></span>**[SWS\_SM\_00640]**{DRAFT} **Successful verification of updated software** dWhen [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) successfully verifies updated software, it shall return success from the [VerifyUpdate](#page-75-1) method.c

66 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[NmNetworkHandle](#page-85-1) are recognized.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

stopped after these [StateMachine States](#page-9-1) (see [\[SWS\\_SM\\_00634\]](#page-63-1))

[chine State](#page-9-1) does not change when a [NmNetworkHandle](#page-85-1) changes.

[State](#page-9-1) can't be influenced from the outside.

*[SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

[Configuration Management](#page-8-13).

*[SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

date

If verification of the updated software fails, [Update and Configuration Manage](#page-8-13)[ment](#page-8-13) will have to roll back changes. Preparation for rollback is very similar to the

<span id="page-66-6"></span>**[SWS\_SM\_CONSTR\_00023]**{DRAFT} **Existence of StateMachine PrepareRollback state** dEach configured [StateMachine](#page-9-2) shall have PrepareRollback [StateMa](#page-9-1)[chine State](#page-9-1) configured, at the time when the creation of the manifest is finished.c

<span id="page-66-0"></span>**[SWS\_SM\_00641]**{DRAFT}**Block RequestState method after PrepareRollback call** dAny call to [RequestState](#page-76-4) for [StateMachine](#page-9-2) of type [Controller](#page-9-6) shall return [kUpdateInProgress](#page-79-9) once [PrepareRollback](#page-75-2) method has been invoked.c*[\(RS\\_-](#page-16-1)*

<span id="page-66-1"></span>**[SWS\_SM\_00642]**{DRAFT} **Transition affected StateMachines to PrepareRollback state** d[Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6), during a call to [PrepareRollback](#page-75-2) method, shall transition every affected [StateMachine](#page-9-2)

<span id="page-66-2"></span>**[SWS\_SM\_00643]**{DRAFT} **Shutdown of affected StateMachines during a call to PrepareRollback method** d[Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6), during a call to [PrepareRollback](#page-75-2) method, shall stop every affected

Result of the preparation for rollback should be communicated back to [Update and](#page-8-13)

<span id="page-66-3"></span>**[SWS\_SM\_00644]**{DRAFT} **Failing to prepare for rollback** dIf [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) fails to prepare for the rollback process, it shall return [kFailed](#page-79-10) error from the [PrepareRollback](#page-75-2) method.c*[\(RS\\_SM\\_-](#page-16-1)*

<span id="page-66-4"></span>**[SWS\_SM\_00645]**{DRAFT} **Successful preparation for rollback** dWhen [Modelled](#page-8-10) [Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) successfully prepares for rollback, it shall return success from the [PrepareRollback](#page-75-2) method.c*[\(RS\\_SM\\_-](#page-16-1)*

Update session ends with a call to [StopUpdateSession](#page-74-6) method. At that point [Ma](#page-10-7)[chine](#page-10-7) is in an undefined state. To counter this situation [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6) should restore the [StateMachine State](#page-9-1) that was active for [StateMachine](#page-9-2) of type [Controller](#page-9-6) when update session was

<span id="page-66-5"></span>**[SWS\_SM\_00646]**{DRAFT} **Restoring the last known state after update session** [d](#page-8-10) [Modelled Process](#page-8-10) controlling [StateMachine](#page-9-2) of type [Controller](#page-9-6), upon receiving [StopUpdateSession](#page-74-6) call, shall transition [StateMachine](#page-9-2) of type [Controller](#page-9-6) to a [StateMachine State](#page-9-1) that was active when [RequestUpdateSession](#page-74-4) method

67 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

to the PrepareRollback state.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

[StateMachine](#page-9-2) of type Agent.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

preparation for update, but it uses a separate configuration.

*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

After this preparation for rollback can be started.

*[SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

[Configuration Management](#page-8-13).

*[00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

*[00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

was called.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

started.

After restoring a known (configured) state, requests to [RequestState](#page-76-4) method can be enabled again and finally the update session will end. Even a call to [RequestState](#page-76-4) for [StateMachine](#page-9-2) of type [Agent](#page-9-7) will shall not return [kUpdateInProgress](#page-79-9) (see [\[SWS\\_SM\\_00649\]](#page-65-4)) any longer, as the [StateMachine State](#page-9-1) of [StateMachine](#page-9-2) of

<span id="page-67-0"></span>**[SWS\_SM\_00647]**{DRAFT} **Enabling RequestState method after StopUpdateSession call** dOnce [StopUpdateSession](#page-74-6) method has been invoked any call to [Re](#page-76-4)[questState](#page-76-4) for [StateMachine](#page-9-2) of type [Controller](#page-9-6) shall not return [kUpdateIn-](#page-79-9)

When call to [StopUpdateSession](#page-74-6) method ends, the update session is considered to

68 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

type [Agent](#page-9-7) will not be in VerifyUpdate state due to [\[SWS\\_SM\\_00646\]](#page-66-5).

[Progress](#page-79-9) any longer.c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005\)](#page-17-2)*

be finished.

<span id="page-68-0"></span>**8 API specification**

in Chapter [9](#page-69-0) Service Interfaces.

[State Management](#page-8-1) does not provide any API. All functional interfaces will be found

69 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-69-0"></span>**9 Service Interfaces**

<span id="page-69-8"></span>*Name* FunctionGroupListType

*Description* A list of FunctionGroups.

<span id="page-69-7"></span>*Name* FunctionGroupNameType

*Kind* VECTOR <[FunctionGroupNameType](#page-69-7)>

c*[\(RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00122\)](#page-16-3)*

*Description* full qualified FunctionGroup shortName.

c*[\(RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00122\)](#page-16-3)*

<span id="page-69-3"></span>**9.1.2 Data types for StateMachine interaction**

c*[\(RS\\_SM\\_00004,](#page-17-1) [RS\\_SM\\_00001,](#page-16-1) [RS\\_AP\\_00150\)](#page-16-2)*

<span id="page-69-9"></span>*Name* TransitionRequestType

*Namespace* ara::sm *Kind* u\_int32 *Derived from* -

*Namespace* ara::sm

*Namespace* ara::m *Kind* STRING *Derived from* -

*Derived from* -

<span id="page-69-2"></span>**9.1.1 Data types for Update And Configuration Management interaction**

<span id="page-69-4"></span>**[SWS\_SM\_91018]**{DRAFT} **Definition of ImplementationDataType FunctionGroup**

<span id="page-69-5"></span>**[SWS\_SM\_91019]**{DRAFT} **Definition of ImplementationDataType FunctionGroup**

<span id="page-69-6"></span>**[SWS\_SM\_91023]**{DRAFT} **Definition of ImplementationDataType TransitionRe-**

70 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Description* a value which represents the requested state in the StateMachine.

<span id="page-69-1"></span>**9.1 Type definitions**

**ListType** d

**NameType** d

**questType** d

<span id="page-70-0"></span>**9.1.3 Data types for UpdateAllowed service interface**

<span id="page-70-4"></span>*Name* UpdateAllowedType

*Description* UpdateAllowedType

c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004\)](#page-17-1)*

<span id="page-70-3"></span><span id="page-70-2"></span>*Range / Symbol Limit Description* kUpdateAllowed kUpdateAllowed kUpdateNotAllowed kUpdateNotAllowed

*Namespace* ara::sm *Kind* u\_int8 *Derived from* -

**Type** d

<span id="page-70-1"></span>**[SWS\_SM\_91026]**{DRAFT} **Definition of ImplementationDataType UpdateAllowed**

71 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-71-0"></span>**9.2 Provided Service Interfaces**

<span id="page-71-3"></span>**[SWS\_SM\_91001]**{DRAFT} **Definition of Port TriggerIn\_{State} provided by func-**

*Description* To be used by Adaptive (Platform) Applications to tigger State Management to change its internal state.

*Kind* ProvidedPort *Interface* [TriggerIn](#page-71-5)

<span id="page-71-2"></span>**[SWS\_SM\_91007]**{DRAFT} **Definition of ServiceInterface TriggerIn** d

*Description* Value to be evaluated by State Management in a projectspecific way.

c*[\(RS\\_SM\\_00004,](#page-17-1) [RS\\_SM\\_00005,](#page-17-2) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00115\)](#page-16-4)*

72 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

c*[\(RS\\_SM\\_00004,](#page-17-1) [RS\\_SM\\_00005,](#page-17-2) [RS\\_AP\\_00150\)](#page-16-2)*

<span id="page-71-1"></span>**9.2.1 State Management TriggerIn**

Port

*Variation*

**tional cluster SM** d

Service Interface

*Namespace* ara::sm

<span id="page-71-4"></span>*Field* Trigger

*HasGetter* false *HasNotifier* false *HasSetter* true

*Name* TriggerIn\_{State}

<span id="page-71-5"></span>*Name* TriggerIn\_{StateGroup}

*Type* project\_specific

<span id="page-72-0"></span>**9.2.2 State Management TriggerOut**

internal state.

*Name* TriggerOut\_{StateGroup}

*Type* project\_specific

c*[\(RS\\_SM\\_00004,](#page-17-1) [RS\\_SM\\_00005,](#page-17-2) [RS\\_AP\\_00150\)](#page-16-2)*

<span id="page-72-4"></span><span id="page-72-3"></span>changes within State Management

<span id="page-72-2"></span>**[SWS\_SM\_91002]**{DRAFT}**Definition of Port TriggerOut\_{State} provided by func-**

*Description* To be used by Adaptive (Platform) Applications to be informed when State Management has changed its

*Description* To be set by State Management in a projectspecific way to inform Adaptive (Platform) Applications about

73 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Kind* ProvidedPort *Interface* [TriggerOut](#page-72-3)

<span id="page-72-1"></span>**[SWS\_SM\_91008]**{DRAFT} **Definition of ServiceInterface TriggerOut** d

c*[\(RS\\_SM\\_00004,](#page-17-1) [RS\\_SM\\_00005,](#page-17-2) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00115\)](#page-16-4)*

Port

*Variation*

Service Interface

*Namespace* ara::sm

*Field* Notifier

*HasGetter* true *HasNotifier* true *HasSetter* false

**tional cluster SM** d

*Name* TriggerOut\_{State}

<span id="page-73-0"></span>**9.2.3 State Management TriggerInOut**

**functional cluster SM** d

*Name* TriggerInOut\_{State}

*Name* TriggerInOut\_{StateGroup}

*Type* project\_specific

*Type* project\_specific

<span id="page-73-2"></span>**[SWS\_SM\_91003]**{DRAFT} **Definition of Port TriggerInOut\_{State} provided by**

*Description* To be used by Adaptive (Platform) Applications to tigger State Management to change its internal state

*Description* To be set by State Management in a projectspecific way to inform Adaptive (Platform) Applications about

74 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Kind* ProvidedPort *Interface* [TriggerInOut](#page-73-3)

<span id="page-73-1"></span>**[SWS\_SM\_91009]**{DRAFT} **Definition of ServiceInterface TriggerInOut** d

<span id="page-73-3"></span>and to get information when it is carried out.

*Description* Value to be evaluated by State Management in a projectspecific way.

c*[\(RS\\_SM\\_00004,](#page-17-1) [RS\\_SM\\_00005,](#page-17-2) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00115\)](#page-16-4)*

<span id="page-73-5"></span>changes within State Management

c*[\(RS\\_SM\\_00004,](#page-17-1) [RS\\_SM\\_00005,](#page-17-2) [RS\\_AP\\_00150\)](#page-16-2)*

Port

*Variation*

Service Interface

*Namespace* ara::sm

<span id="page-73-4"></span>*Field* Trigger

*HasGetter* false *HasNotifier* false *HasSetter* true

*Field* Notifier

*HasGetter* true *HasNotifier* true *HasSetter* false

The [UpdateRequest](#page-74-3) interface is intended to be used by [Update and Configura](#page-8-13)[tion Management](#page-8-13) to interact with [State Management](#page-8-1) to perform updates (includ-

<span id="page-74-2"></span>**[SWS\_SM\_91016]**{DRAFT} **Definition of Port UpdateRequest provided by func-**

*Description* To be used by Update And Configuration Management to request State Management to perform steps for

*Description* Requests a reset of the machine. Before the reset is performed all information within the machine shall

*Description* Has to be called by Update And Configuration Management once the update is finished to let State

*Description* Has to be called by Update And Configuration Management once it has to start interaction with State

75 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

when RequestUpdateSession was not called successfully before.

<span id="page-74-5"></span><span id="page-74-3"></span>be persisted. Request will be rejected when RequestUpdateSession was not called successfully before.

[kRejected](#page-79-8) Requested operation was rejected due to State Managements/machines internal

Management know that the update is done and the Machine is in a stable state. Request will be rejected

[kRejected](#page-79-8) Requested operation was rejected due to State Managements/machines internal

Management. State Management might decline this request when machine is not in a state to be

[kRejected](#page-79-8) Requested operation was rejected due to State Managements/machines internal

Request for new session was rejected as only single active (update) session is

*Kind* ProvidedPort *Interface* [UpdateRequest](#page-74-3)

<span id="page-74-1"></span>**[SWS\_SM\_91017] Definition of ServiceInterface UpdateRequest** d

<span id="page-74-6"></span>state.

<span id="page-74-4"></span>state.

state.

allowed.

ing installation and removal) of [Software Clusters](#page-10-11).

updating SoftwareClusters.

c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150\)](#page-16-2)*

<span id="page-74-0"></span>**9.2.4 UpdateRequest**

**tional cluster SM** d

*Name* UpdateRequest

*Name* UpdateRequest *Namespace* ara::sm

*Method* ResetMachine

*Method* StopUpdateSession

*Method* RequestUpdateSession

updated.

[kNotAllowed-](#page-79-3)[MultipleUp](#page-79-3)[dateSessions](#page-79-3)

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

Port

*Variation*

Service Interface

*Description* Has to be called by Update And Configuration Management after State Management allowed to update.

*Description* Has to be called by Update And Configuration Management after State Management allowed to update

*Description* The list of FunctionGroups within the SoftwareCluster to be verified.

*Description* Has to be called by Update And Configuration Management after State Management allowed to update.

c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00115,](#page-16-4) [RS\\_AP\\_00120,](#page-16-5)*

76 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-75-0"></span>State Management will decline this request when RequestUpdateSession was not called before

*Description* The list of FunctionGroups within the SoftwareCluster to be prepared to be updated.

[kRejected](#page-79-8) Requested operation was rejected due to State Managements/machines internal

and the update preparation has been done. State Management will decline this request when Prepare

[kRejected](#page-79-8) Requested operation was rejected due to State Managements/machines internal

*Description* The list of FunctionGroups within the SoftwareCluster to be prepared to roll back.

[kRejected](#page-79-8) Requested operation was rejected due to State Managements/machines internal

*Method* PrepareUpdate

*Method* VerifyUpdate

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

successfully.

*Variation*

functionGroupList

*Direction* IN

functionGroupList

*Direction* IN

functionGroupList

*Direction* IN

*[RS\\_AP\\_00142,](#page-16-6) [RS\\_AP\\_00119,](#page-16-7) [RS\\_AP\\_00121\)](#page-16-8)*

*Variation*

*Variation*

*Method* PrepareRollback

*FireAndForget* false

*Type* [FunctionGroupListType](#page-69-8)

<span id="page-75-1"></span>state.

Update was not called before successfully.

*Type* [FunctionGroupListType](#page-69-8)

<span id="page-75-2"></span>state.

[kFailed](#page-79-10) Requested operation failed.

*Type* [FunctionGroupListType](#page-69-8)

state.

[kFailed](#page-79-10) Requested operation failed.

[kFailed](#page-79-10) Requested operation failed.

The [StateMachineService](#page-76-1) interface is intended to be used by [SMControlAppli](#page-9-10)[cation](#page-9-10) to interact with [State Management](#page-8-1)'s [StateMachine](#page-9-2) to request [StateMa-](#page-9-1)

<span id="page-76-2"></span>**[SWS\_SM\_91021]**{DRAFT} **Definition of Port StateMachineService provided by**

<span id="page-76-3"></span>**[SWS\_SM\_91022]**{DRAFT} **Definition of ServiceInterface StateMachineService** d

*Description* Has to be called by a SMControlApplication to request a change in the referenced StateMachine.

*Description* Represents the requested state in the StateMachine.

The provided value is not mapped to any transition.

During transition to the requested state an error occurred.

[kCanceled](#page-79-7) The request was replaced by a newer one and therefore it was cancelled

77 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

Requested transition is not possible from current StateMachine state.

Request will not be carried out, because currently recovery is ongoing.

Requested operation is not allowed as update session is in progress.

*Type* [TransitionRequestType](#page-69-9)

*Kind* ProvidedPort *Interface* [StateMachineService](#page-76-1) *Description* To be used by SMControlApplications to request a change in the referenced StateMachine.

<span id="page-76-0"></span>**9.2.5 StateMachine service**

[chine State](#page-9-1) changes.

**functional cluster SM** d

*Name* StateMachineService

*Name* StateMachineService

<span id="page-76-5"></span><span id="page-76-4"></span><span id="page-76-1"></span>TransitionRequest

*Direction* IN

*Variation*

[kInvalid-](#page-79-5)[Value](#page-79-5)

[kTransition-](#page-79-4)[NotAllowed](#page-79-4)

[kTransition-](#page-79-11)[Failed](#page-79-11)

[kUpdateIn-](#page-79-9)[Progress](#page-79-9)

c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004\)](#page-17-1)*

[kRecovery-](#page-79-6)[Transi](#page-79-6)[tionOngoing](#page-79-6)

c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150\)](#page-16-2)*

Port

*Variation*

Service Interface

*Namespace* ara::sm

*FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Method* RequestState

<span id="page-77-0"></span>**9.2.6 StateMachine UpdateAllowed service**

will be used to grant update session or not.

**functional cluster SM** d

*Name* UpdateAllowedService

<span id="page-77-4"></span>*Name* UpdateAllowedService

*Type* [UpdateAllowedType](#page-70-4)

c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004\)](#page-17-1)*

Port

*Variation*

d

Service Interface

*Namespace* ara::sm

*HasGetter* true *HasNotifier* true *HasSetter* true

<span id="page-77-3"></span>*Field* UpdateAllowed

The [UpdateAllowedService](#page-77-4) interface is intended to be used by [SMControlAp](#page-9-10)[plication](#page-9-10) to interact with [State Management](#page-8-1)'s [Controller](#page-9-6). Content of the field

<span id="page-77-1"></span>**[SWS\_SM\_91024]**{DRAFT} **Definition of Port UpdateAllowedService provided by**

<span id="page-77-2"></span>**[SWS\_SM\_91025]**{DRAFT} **Definition of ServiceInterface UpdateAllowedService**

78 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Kind* ProvidedPort *Interface* [UpdateAllowedService](#page-77-4)

*Description* To be used by SMControlApplications to allow or deny update session.

*Description* to be set by SMControllApplication to signal if update is allowed or not

c*[\(RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150\)](#page-16-2)*

<span id="page-78-0"></span>**9.3 Required Service Interfaces**

<span id="page-78-2"></span>**9.3.1.1 NetworkManagement NetworkState**

<span id="page-78-3"></span>**[SWS\_SM\_91004]**{DRAFT} **Definition of Port NetworkState\_{NetworkHandle} re-**

79 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Description* Provides information about network status per NetworkHandle. Intended to be only used by State

*Kind* RequiredPort *Interface* NetworkState

*Variation* **FOR** NetworkHandle **:** MODEL**.**filterType**(**"NetworkHandle"**);**

c*[\(RS\\_SM\\_00004,](#page-17-1) [RS\\_SM\\_00400,](#page-18-0) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00115\)](#page-16-4)*

<span id="page-78-1"></span>**9.3.1 Network Management**

**quired by functional cluster SM** d

*Name* NetworkState\_{NetworkHandle}

Management!

Port

<span id="page-79-0"></span>**9.4 Application Errors**

d

*[RS\\_AP\\_00149\)](#page-16-10)*

This chapter lists all errors of [State Management](#page-8-1)

*Name Code Description*

kFailed 6 Requested operation failed.

<span id="page-79-2"></span>**[SWS\_SM\_91010] Definition of Application Error Domain of functional cluster SM**

kCanceled 14 The request was replaced by a newer one and therefore it was cancelled

kRecoveryTransitionOngoing 12 Request will not be carried out, because currently recovery is ongoing. kRejected 5 Requested operation was rejected due to State Managements/

kTransitionFailed 13 During transition to the requested state an error occurred. kTransitionNotAllowed 11 Requested transition is not possible from current StateMachine state. kUpdateInProgress 15 Requested operation is not allowed as update session is in progress.

c*[\(RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00125,](#page-16-9) [RS\\_AP\\_00142,](#page-16-6) [RS\\_AP\\_00119,](#page-16-7)*

80 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-79-10"></span><span id="page-79-7"></span><span id="page-79-6"></span><span id="page-79-5"></span><span id="page-79-3"></span>(update) session is allowed.

<span id="page-79-11"></span><span id="page-79-9"></span><span id="page-79-8"></span><span id="page-79-4"></span>machines internal state.

kInvalidValue 10 The provided value is not mapped to any transition. kNotAllowedMultipleUpdateSessions 9 Request for new session was rejected as only single active

<span id="page-79-1"></span>**9.4.1 StateManagement Error Domain**

<span id="page-80-0"></span>**A Interfunctional Cluster Interfaces**

No IFC-Interfaces are provided by [State Management](#page-8-1).

81 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-81-0"></span>**B Not applicable requirements**

*00139)*

<span id="page-81-1"></span>**[SWS\_SM\_NA]**{DRAFT} **Not applicable requirements** dThese requirements are not applicable as they are not within the scope of this release.c*(RS\_AP\_00132, RS\_- AP\_00134, RS\_AP\_00133, RS\_AP\_00153, RS\_AP\_00144, RS\_AP\_00152, RS\_- AP\_00145, RS\_AP\_00146, RS\_AP\_00147, RS\_AP\_00127, RS\_AP\_00143, RS\_- AP\_00129, RS\_AP\_00135, RS\_AP\_00136, RS\_AP\_00137, RS\_AP\_00140, RS\_- AP\_00148, RS\_AP\_00155, RS\_AP\_00128, RS\_AP\_00114, RS\_AP\_00151, RS\_- AP\_00154, RS\_AP\_00116, RS\_AP\_00124, RS\_AP\_00141, RS\_AP\_00138, RS\_AP\_-*

82 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-82-0"></span>**C Mentioned Manifest Elements**

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Class Identifiable* (abstract)

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

5

83 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-82-1"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternalBehavior, ApApplicationEndpoint, ApplicationEndpoint, ApplicationError, AppliedStandard, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariable Instance, *BuildActionEntity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContent Conditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagement Mapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, Crypto Certificate, CryptoKeySlot, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DdsDomainRange, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DiagnosticSovd MethodPrimitive, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIp RoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtection Props, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeature MapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForgetMethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722Tp AcfBus*, *IEEE1722TpAcfBusPart*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignal Triggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, Mac MulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, Method Mapping, [ModeDeclaration,](#page-84-1) ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessTo MachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, Sec OcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *Secure CommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *[StateManagementActionItem](#page-87-0)*, [State](#page-88-0) [ManagementActionList,](#page-88-0) [StateManagementStateNotification,](#page-90-0) *[StateManagementStateRequest](#page-90-2)*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *Time BaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsCryptoCipher SuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, Ucm Step, VariableAccess, VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-83-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table C.1: Identifiable**

84 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

0..1 aggr This represents a general but brief (one paragraph)

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

generating the source code representation of this Mode

*Class* **ModeDeclaration**

<span id="page-84-1"></span>*Referrable*

*Class* **ModeDeclarationGroupPrototype**

[Machine](#page-90-1)

*Class* **NmInteractsWithSmMapping**

atp.Status=draft

**Tags:**

*Aggregated by* ARPackage.element

stateRequest [StateManagementState](#page-90-2) [Request](#page-90-2)

nmNetwork Handle

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by AtpClassifier*.atpFeature, ModeDeclarationGroup.modeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

provided or required in the given context.

atp.recommendedPackage=FCInteractions

*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-82-1)*, *MultilanguageReferrable*,

<span id="page-84-0"></span>**Table C.2: ModeDeclaration**

Declaration.

ModeGroup, FirewallStateSwitchInterface.firewallStateMachine, FunctionGroupSet.functionGroup, Mode SwitchInterface.modeGroup, Process.processStateMachine, [StateManagementStateNotification](#page-90-0)[.state](#page-90-1)

Group) supported by a component

that wants to interact with state management.

request that is involved in the interaction with the network

<span id="page-84-2"></span>**Stereotypes:** isOfType

value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

*Note* The ModeDeclarationGroupPrototype specifies a set of Modes (ModeDeclarationGroup) which is

*Aggregated by AtpClassifier*.atpFeature, BswModuleDescription.providedModeGroup, BswModuleDescription.required

type ModeDeclarationGroup 0..1 tref The "collection of ModeDeclarations" ( = ModeDeclaration

**Table C.3: ModeDeclarationGroupPrototype**

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

**Table C.4: NmInteractsWithSmMapping**

85 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeployment*

[NmNetworkHandle](#page-85-1) 0..1 ref This reference identifies the network management handle

management.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

0..1 ref This reference identifies the state management state

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This mapping represents an interaction from network management to state management.

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *Referrable*

*Class* **NmNetworkHandle**

*Base ARObject*, *Referrable*

vlan EthernetCommunication Connector

*Enumeration* **NmStateRequestEnum**

*Literal Description*

management.

**Tags:**

**Tags:**

*Class* **ProcessExecutionError**

*Aggregated by* ARPackage.element

semantics.

atp.Status=draft

atp.Status=draft

**Tags:** atp.Status=draft *Aggregated by* [StateManagementNmActionItem.](#page-88-1)[nmStateRequest](#page-88-3)

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=0

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Attribute Type Mult. Kind Note*

<span id="page-85-1"></span>Implementation

*Aggregated by* NmInstantiation.networkHandle

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

partialNetwork PncMappingIdent \* ref Reference to a Partial Network that is included in the Nm

<span id="page-85-0"></span>**Table C.5: NmNetworkHandle**

<span id="page-85-2"></span>**Table C.6: NmStateRequestEnum**

*Note* This meta-class has the ability to describe the value of a execution error along with a documentation of its

<span id="page-85-3"></span>executionError PositiveInteger 0..1 attr This attribute defines the numeric value which Execution

**Table C.7: ProcessExecutionError**

86 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This enumeration defines the description of states that can be requested from the network

fullCom This literal represents that case that full communication should be possible.

noCom This literal represents that case that no communication should be possible.

**Tags:** atp.recommendedPackage=ProcessExecutionErrors

NetworkHandle.

Handle.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=partialNetwork

\* ref Reference to a VLAN that is included in the NmNetwork

Management and Platform Health Management reports to State Management if the Process terminates unexpectedly or violates its supervision. It shall give further error information for error recovery.

*Note* Group of partialNetworks and/or VLANs that can be controlled collectively.

*Class* **ServiceInterface**

*Aggregated by* ARPackage.element

*Class* **SmInteractsWithNmMapping**

atp.Status=draft

atp.recommendedPackage=FCInteractions

**Tags:**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=ServiceInterfaces

<span id="page-86-0"></span>methods, events and fields.

*Attribute Type Mult. Kind Note*

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

field Field \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

<span id="page-86-1"></span>**Table C.8: ServiceInterface**

5

87 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This mapping represents an interaction from state management to network management.

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

**Tags:**

Label

**Tags:**

Label

**Tags:**

**Tags:**

Point.shortLabel

xml.sequenceOffset=60

Point.shortLabel

xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=20

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

xml.sequenceOffset=30

xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=method.shortName, method.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=event.shortName, event.variationPoint.short

atp.Splitkey=field.shortName, field.variationPoint.short

4

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

**Table C.9: SmInteractsWithNmMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::StateManagement *Note* This meta-class indicates that the PortPrototype that references this class is used for accepting a error

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-87-0"></span>**Table C.10: StateManagemenPhmErrorInterface**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This meta-class represents an action item that is executed in response to a state change.

*Subclasses* [StateManagementNmActionItem,](#page-88-1) [StateManagementSetFunctionGroupStateActionItem,](#page-89-0) [State](#page-89-2)

**Table C.11: StateManagementActionItem**

88 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[ManagementSleepActionItem,](#page-89-2) [StateManagementStateMachineActionItem,](#page-89-1) [StateManagementSync](#page-91-0)

*[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*, *State ManagementErrorInterface*, *StateManagementPortInterface*, *StateManagementRequestInterface*

submissions from the platform health management.

atp.recommendedPackage=StateManagementPortInterfaces

*[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeployment*

management.

management.

[NmNetworkHandle](#page-85-1) 0..1 ref This reference identifies the network management handle

**Tags:** atp.Status=draft

<span id="page-87-1"></span>**Tags:** atp.Status=draft

0..1 ref This reference identifies the action item with which the

state management wants to interact with network

that is affected by the interaction with the state

*Class* **SmInteractsWithNmMapping**

*Aggregated by* ARPackage.element

actionItem [StateManagementNm](#page-88-1) [ActionItem](#page-88-1)

nmNetwork Handle

*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Class* **StateManagemenPhmErrorInterface**

atp.Status=draft

*Attribute Type Mult. Kind Note* – – – – –

*Class StateManagementActionItem* (abstract)

**Tags:** atp.Status=draft

[ActionItem](#page-91-0) *Aggregated by* [StateManagementActionList.](#page-88-0)[actionItem](#page-88-4)

*Base ARObject*, *[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**

*Aggregated by* ARPackage.element

<span id="page-88-0"></span>\* aggr This represents the collection of action items in the context of the action item list. **Tags:** atp.Status=draft

> referencing action list applies. **Tags:** atp.Status=draft

**InstanceRef implemented by:** ModeDeclarationInState

<span id="page-88-2"></span>ManagementStateNotificationInstanceRef

*Class* **StateManagementActionList**

machine.

actionItem (ordered)

<span id="page-88-3"></span>nmState Request **Tags:** atp.Status=draft

<span id="page-88-4"></span>[StateManagement](#page-87-0) [ActionItem](#page-87-0)

*Class* **StateManagementEmErrorInterface**

atp.Status=draft

*Class* **StateManagementNmActionItem**

**Tags:** atp.Status=draft

*Aggregated by* [StateManagementActionList.](#page-88-0)[actionItem](#page-88-4)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**

*Aggregated by* ARPackage.element

*Base ARObject*, *[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *Referrable Aggregated by* StateManagementModuleInstantiation.actionItemList *Attribute Type Mult. Kind Note*

submissions from the execution management.

atp.recommendedPackage=StateManagementPortInterfaces

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This meta-class represents the ability to define an action list that is associated with a state of a state

affectedState [ModeDeclaration](#page-84-1) 0..1 iref This reference identifies the state for which the

**Table C.12: StateManagementActionList**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::StateManagement *Note* This meta-class indicates that the PortPrototype that references this class is used for accepting a error

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-88-1"></span>**Table C.13: StateManagementEmErrorInterface**

*Note* This meta-class represents a state management action item to interact with the network management.

**Table C.14: StateManagementNmActionItem**

89 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[NmStateRequestEnum](#page-85-0) 0..1 attr This attribute defines the target network management

**Tags:** atp.Status=draft

state that is requested by state management.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement

*Base ARObject*, *[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *Referrable*, *[StateManagementActionItem](#page-87-0)*

*[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*, *State ManagementErrorInterface*, *StateManagementPortInterface*, *StateManagementRequestInterface*

<span id="page-89-0"></span>function group state switch shall be communicated.

**InstanceRef implemented by:** PPortPrototypeIn

become active after the action step terminates.

**InstanceRef implemented by:** FunctionGroupStateIn

execution of the StateManagementActionItemList is

initial state of the context ModeDeclarationGroup Prototype and the corresponding reference Mode DeclarationGroup.initialMode shall be ignored.

ManagementStateNotificationInstanceRef

**InstanceRef implemented by:** ModeDeclarationInState

**Tags:** atp.Status=draft

ExecutableInstanceRef

**Tags:** atp.Status=draft

<span id="page-89-1"></span>supposed to go to sleep. **Tags:** atp.Status=draft

[ModeDeclaration](#page-84-1) 0..1 iref The referenced ModeDeclaration shall be considered the

**Tags:** atp.Status=draft

<span id="page-89-2"></span>FunctionGroupSetInstanceRef

[ModeDeclaration](#page-84-1) 0..1 iref This reference identifies the funtion group step that shall

*Class* **StateManagementSetFunctionGroupStateActionItem**

group.

setFunction GroupState

overrideInitial State

**Tags:** atp.Status=draft

*Aggregated by* [StateManagementActionList.](#page-88-0)[actionItem](#page-88-4)

*Class* **StateManagementSleepActionItem**

**Tags:** atp.Status=draft

*Aggregated by* [StateManagementActionList.](#page-88-0)[actionItem](#page-88-4)

*Attribute Type Mult. Kind Note*

*Class* **StateManagementStateMachineActionItem**

**Tags:** atp.Status=draft

*Aggregated by* [StateManagementActionList.](#page-88-0)[actionItem](#page-88-4)

*Attribute Type Mult. Kind Note*

up in the context of network management.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement

*Base ARObject*, *[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *Referrable*, *[StateManagementActionItem](#page-87-0)*

*Note* This meta-class represents a state management action item to set a specific state in a specific function

portPrototype PPortPrototype 0..1 iref This reference identifies the PortPrototype over which the

**Table C.15: StateManagementSetFunctionGroupStateActionItem**

*Note* This action item can be used to universally implement afterrun. One specific use case for afterrun comes

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement

*Base ARObject*, *[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *Referrable*, *[StateManagementActionItem](#page-87-0)*

sleepTime TimeValue 0..1 attr This attribute represents the amount of time that the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This meta-class represents a state management action item to start or stop a state machine.

*Base ARObject*, *[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *Referrable*, *[StateManagementActionItem](#page-87-0)*

**Table C.16: StateManagementSleepActionItem**

5

90 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

0..1 ref This reference identifies the state machine that shall be

0..1 ref This reference identifies the state machine that shall be

the notification is to be conveyed.

<span id="page-90-2"></span>0..1 aggr This aggregation represents the existence of an actual

**InstanceRef implemented by:** PPortPrototypeIn

software that is issuing the request for state change.

**InstanceRef implemented by:** RPortPrototypeIn

**Tags:** atp.Status=draft

ExecutableInstanceRef

state machine. **Tags:** atp.Status=draft

RPortPrototype 0..1 iref This represents the RPortPrototype in the application

**Table C.19: StateManagementStateRequest**

91 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**Tags:** atp.Status=draft

ExecutableInstanceRef

**Tags:** atp.Status=draft

<span id="page-90-0"></span>**Tags:** atp.Status=draft

started when the enclosing action list item is executed.

stopped when the enclosing action list item is executed.

4

**Table C.17: StateManagementStateMachineActionItem**

*Note* This meta-class represents the ability to formalize state notifications on the AUTOSAR adaptive platform.

notificationPort PPortPrototype 0..1 iref This instanceRef identifies the PPortPrototype over which

**Table C.18: StateManagementStateNotification**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This abstract class serves as the base class for state requests on the AUTOSAR adaptive platform.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement

*Base ARObject*, *AtpClassifier*, *[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *Referrable*

*Class* **StateManagementStateMachineActionItem**

[ModeDeclarationGroup](#page-84-0)

[ModeDeclarationGroup](#page-84-0)

*Class* **StateManagementStateNotification**

<span id="page-90-1"></span>stateMachine [ModeDeclarationGroup](#page-84-0) [Prototype](#page-84-0)

stateRequest Port

**Tags:** atp.Status=draft

*Class StateManagementStateRequest* (abstract)

**Tags:** atp.Status=draft

*Aggregated by* StateManagementModuleInstantiation.request *Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *Referrable Subclasses* StateManagementRequestError, StateManagementRequestTrigger

*Aggregated by* StateManagementModuleInstantiation.notification *Attribute Type Mult. Kind Note*

[Prototype](#page-84-0)

[Prototype](#page-84-0)

startState Machine

stopState Machine

*Class* **StateManagementSyncActionItem**

<span id="page-91-0"></span>**Tags:** atp.Status=draft

*Aggregated by* [StateManagementActionList.](#page-88-0)[actionItem](#page-88-4)

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This meta-class represents a state management action item to synchronize state machines.

*Base ARObject*, *[Identifiable](#page-82-1)*, *MultilanguageReferrable*, *Referrable*, *[StateManagementActionItem](#page-87-0)*

**Table C.20: StateManagementSyncActionItem**

92 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-92-0"></span>**D History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R23-11**

[\[SWS\\_SM\\_00620\]](#page-51-0) StateMachine transition - NetworkHandle goes to FullCom [\[SWS\\_SM\\_00621\]](#page-51-1) StateMachine transition - NetworkHandle goes to NoCom

[\[SWS\\_SM\\_00627\]](#page-65-0) Evaluation of NetworkHandle changes during VerifyUpdate state

[\[SWS\\_SM\\_00634\]](#page-63-1) Shutdown of affected StateMachines during a call to PrepareUpdate method

5

93 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-92-2"></span>**D.1.1 Added Specification Items in R23-11**

[\[SWS\\_SM\\_00618\]](#page-45-1) StateMachine service interface - Offer [\[SWS\\_SM\\_00619\]](#page-45-2) StateMachine service interface - StopOffer

running

[\[SWS\\_SM\\_00624\]](#page-57-3) ActionListItem - Sleep

already running

[Controller](#page-9-6)

[\[SWS\\_SM\\_00630\]](#page-61-1) Rejection of update session [\[SWS\\_SM\\_00631\]](#page-62-0) Acceptance of update session

[\[SWS\\_SM\\_00635\]](#page-63-2) Failing to prepare for update

[\[SWS\\_SM\\_00636\]](#page-63-3) Successful preparation for update

UpdateRequest interface

[\[SWS\\_SM\\_00632\]](#page-62-1) Block RequestState method after PrepareUpdate call [\[SWS\\_SM\\_00633\]](#page-63-0) Transition affected StateMachines to PrepareUpdate state

[\[SWS\\_SM\\_00637\]](#page-64-0) Block RequestState method after VerifyUpdate call [\[SWS\\_SM\\_00638\]](#page-64-1) Transition affected StateMachines to VerifyUpdate state

[\[SWS\\_SM\\_00641\]](#page-66-0) Block RequestState method after PrepareRollback call

[\[SWS\\_SM\\_00639\]](#page-65-2) Unsuccessful verification of updated software [\[SWS\\_SM\\_00640\]](#page-65-3) Successful verification of updated software

[\[SWS\\_SM\\_00625\]](#page-58-1) ActionListItem - SetNetworkHandle FullCom [\[SWS\\_SM\\_00626\]](#page-58-2) ActionListItem - SetNetworkHandle NoCom

**Number Heading**

[\[SWS\\_SM\\_00622\]](#page-56-2)

[\[SWS\\_SM\\_00623\]](#page-56-3)

[\[SWS\\_SM\\_00628\]](#page-65-1)

[\[SWS\\_SM\\_00629\]](#page-61-0)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-92-1"></span>**D.1 Constraint and Specification Item History of this document**

ActionListItem "Start StateMachine" with parameter, StateMachine is not

ActionListItem "Start StateMachine" - with parameter, StateMachine is

Evaluation of NetworkHandle changes for [StateMachine](#page-9-2) of type

Only Process controlling StateMachine of type Controller can provide

4

Shutdown of affected StateMachines during a call to PrepareRollback

ActionListItem "Start StateMachine" without parameter, StateMachine is not

ActionListItem "Start StateMachine" - without parameter, StateMachine is

[\[SWS\\_SM\\_00642\]](#page-66-1) Transition affected StateMachines to PrepareRollback state

[\[SWS\\_SM\\_00647\]](#page-67-0) Enabling RequestState method after StopUpdateSession call

[\[SWS\\_SM\\_91024\]](#page-77-1) Definition of Port UpdateAllowedService provided by functional cluster SM

**Table D.1: Added Specification Items in R23-11**

[\[SWS\\_SM\\_00646\]](#page-66-5) Restoring the last known state after update session

[\[SWS\\_SM\\_00649\]](#page-65-4) Block RequestState method in VerifyUpdate state

[\[SWS\\_SM\\_91025\]](#page-77-2) Definition of ServiceInterface UpdateAllowedService

[\[SWS\\_SM\\_91026\]](#page-70-1) Definition of ImplementationDataType UpdateAllowedType

**Number Heading**

method [\[SWS\\_SM\\_00644\]](#page-66-3) Failing to prepare for rollback

[\[SWS\\_SM\\_00645\]](#page-66-4) Successful preparation for rollback

[\[SWS\\_SM\\_00648\]](#page-46-1) StateMachine of type Controller start

<span id="page-93-0"></span>**D.1.2 Changed Specification Items in R23-11**

**Number Heading**

[\[SWS\\_SM\\_00612\]](#page-56-0)

[\[SWS\\_SM\\_00613\]](#page-56-1)

[\[SWS\\_SM\\_00202\]](#page-35-0) Reset Execution [\[SWS\\_SM\\_00203\]](#page-34-4) Start update session [\[SWS\\_SM\\_00205\]](#page-36-0) Stop update session [\[SWS\\_SM\\_00206\]](#page-36-1) prepare update [\[SWS\\_SM\\_00207\]](#page-36-2) prepare verify [\[SWS\\_SM\\_00208\]](#page-36-3) prepare rollback

[\[SWS\\_SM\\_00400\]](#page-39-0) Execution Management

[\[SWS\\_SM\\_00401\]](#page-39-1) Execution Management Results [\[SWS\\_SM\\_00600\]](#page-45-0) StateMachine service interface

running

already running

[\[SWS\\_SM\\_91017\]](#page-74-1) Definition of ServiceInterface UpdateRequest

[\[SWS\\_SM\\_91022\]](#page-76-3) Definition of ServiceInterface StateMachineService

[\[SWS\\_SM\\_91010\]](#page-79-2) Definition of Application Error Domain of functional cluster SM

**Table D.2: Changed Specification Items in R23-11**

94 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[\[SWS\\_SM\\_00643\]](#page-66-2)

<span id="page-94-0"></span>**D.1.3 Deleted Specification Items in R23-11**

**Table D.3: Deleted Specification Items in R23-11**

ActionListItem "Function Group State" in ActionLists of StateMachine in the

Usage of ActionListItem "StartStateMachine" and "StopStateMachine"

**Number Heading**

<span id="page-94-1"></span>**D.1.4 Added Constraints in R23-11**

Controller

<span id="page-94-2"></span>**D.1.5 Changed Constraints in R23-11**

Limitations of managed FunctionGroups

Upper multiplicity of UpdateRequest interface

Existence of StateMachine PrepareUpdate state

Existence of StateMachine VerifyUpdate state

Existence of StateMachine PrepareRollback state

**Table D.4: Added Constraints in R23-11**

95 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**Number Heading**

[\[SWS\\_SM\\_-](#page-46-2) [CONSTR\\_-](#page-46-2) [00017\]](#page-46-2)

[\[SWS\\_SM\\_-](#page-47-0) [CONSTR\\_-](#page-47-0) [00018\]](#page-47-0)

[\[SWS\\_SM\\_-](#page-56-4) [CONSTR\\_-](#page-56-4) [00019\]](#page-56-4)

[\[SWS\\_SM\\_-](#page-61-2) [CONSTR\\_-](#page-61-2) [00020\]](#page-61-2)

[\[SWS\\_SM\\_-](#page-62-2) [CONSTR\\_-](#page-62-2) [00021\]](#page-62-2)

[\[SWS\\_SM\\_-](#page-64-2) [CONSTR\\_-](#page-64-2) [00022\]](#page-64-2)

[\[SWS\\_SM\\_-](#page-66-6) [CONSTR\\_-](#page-66-6) [00023\]](#page-66-6)

none

[SWS\_SM\_91011] [SWS\_SM\_91012] [SWS\_SM\_91013] [SWS\_SM\_91014] [SWS\_SM\_91015] [SWS\_SM\_91020]

<span id="page-95-0"></span>**D.1.6 Deleted Constraints in R23-11**

<span id="page-95-2"></span>**D.2.1 Added Specification Items in R22-11**

[\[SWS\\_SM\\_00600\]](#page-45-0) StateMachine service interface

[\[SWS\\_SM\\_00607\]](#page-50-5) StateMachine transition execution [\[SWS\\_SM\\_00608\]](#page-52-2) ActionListItem - Function Group State

running

running

[\[SWS\\_SM\\_00609\]](#page-52-3) ActionList processing order [\[SWS\\_SM\\_00610\]](#page-53-0) processing SYNC ActionListItem

[\[SWS\\_SM\\_00611\]](#page-53-1) processing ActionListItem

[\[SWS\\_SM\\_00613\]](#page-56-1)

[\[SWS\\_SM\\_00615\]](#page-57-2)

[\[SWS\\_SM\\_91021\]](#page-76-2) [\[SWS\\_SM\\_91022\]](#page-76-3) [\[SWS\\_SM\\_91023\]](#page-69-6)

[\[SWS\\_SM\\_00601\]](#page-49-1) StateMachine error notification reaction

[\[SWS\\_SM\\_00602\]](#page-50-0) StateMachine ErrorRecoveryOngoing flag reset

[\[SWS\\_SM\\_00606\]](#page-50-4) Canceling ongoing state transition of StateMachine

[\[SWS\\_SM\\_00612\]](#page-56-0) ActionListItem "Start StateMachine" processing

[\[SWS\\_SM\\_00614\]](#page-57-1) ActionListItem "Stop StateMachine" processing

[\[SWS\\_SM\\_00616\]](#page-60-1) Notifier value during StateMachine State transition [\[SWS\\_SM\\_00617\]](#page-60-2) Notifier value after StateMachine State transition

**Number Heading**

<span id="page-95-1"></span>**D.2 Constraint and Specification Item History of this document**

[\[SWS\\_SM\\_00603\]](#page-50-1) StateMachine service interface RequestState - not allowed transition [\[SWS\\_SM\\_00604\]](#page-50-2) StateMachine service interface RequestState - invalid transition [\[SWS\\_SM\\_00605\]](#page-50-3) StateMachine service interface RequestState - recovery ongoing

ActionListItem "Start StateMachine" processing - StateMachine is already

ActionListItem "Stop StateMachine" processing - StateMachine is not

**Table D.5: Added Specification Items in R22-11**

96 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**according to AUTOSAR Release R22-11**

none

<span id="page-96-0"></span>**D.2.2 Changed Specification Items in R22-11**

**Table D.6: Changed Specification Items in R22-11**

**Table D.7: Deleted Specification Items in R22-11**

97 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[\[SWS\\_SM\\_00400\]](#page-39-0) Execution Management

<span id="page-96-1"></span>**D.2.3 Deleted Specification Items in R22-11**

[SWS\_SM\_00103] Diagnostic Reset Last Cause

[SWS\_SM\_00104] Diagnostic Reset Last Cause Retrieval [SWS\_SM\_00105] Diagnostic Reset Last Cause Reset

**Number Heading**

**Number Heading**

[\[SWS\\_SM\\_91001\]](#page-71-3) [\[SWS\\_SM\\_91002\]](#page-72-2) [\[SWS\\_SM\\_91003\]](#page-73-2) [\[SWS\\_SM\\_91004\]](#page-78-3) [\[SWS\\_SM\\_91007\]](#page-71-2) [\[SWS\\_SM\\_91008\]](#page-72-1) [\[SWS\\_SM\\_91009\]](#page-73-1) [\[SWS\\_SM\\_91010\]](#page-79-2) [SWS\_SM\_91011] [SWS\_SM\_91012] [SWS\_SM\_91013] [SWS\_SM\_91014] [SWS\_SM\_91015] [\[SWS\\_SM\\_91016\]](#page-74-2) [\[SWS\\_SM\\_91017\]](#page-74-1) [\[SWS\\_SM\\_91018\]](#page-69-4) [\[SWS\\_SM\\_91019\]](#page-69-5) [SWS\_SM\_91020]

Function Group States referenced in the final state of a

<span id="page-97-0"></span>**D.2.4 Added Constraints in R22-11**

**Number Heading**

<span id="page-97-1"></span>**D.2.5 Changed Constraints in R22-11**

<span id="page-97-2"></span>**D.2.6 Deleted Constraints in R22-11**

[\[SWS\\_SM\\_CONSTR\\_00011\]](#page-48-2)

none

none

[\[SWS\\_SM\\_CONSTR\\_00010\]](#page-45-3) ActionItems in initial StateMachine State

[\[SWS\\_SM\\_CONSTR\\_00014\]](#page-49-2) Handling of non-mapped ExecutionError [\[SWS\\_SM\\_CONSTR\\_00015\]](#page-55-1) Completeness of controlled Function Groups [\[SWS\\_SM\\_CONSTR\\_00016\]](#page-56-5) Completeness of controlled StateMachines

**according to AUTOSAR Release R21-11**

<span id="page-97-4"></span>**D.3.1 Added Specification Items "in R21-11"**

[\[SWS\\_SM\\_00001\]](#page-25-2) Available Function Group (states) [\[SWS\\_SM\\_00005\]](#page-26-1) Function Group Calibration Support [\[SWS\\_SM\\_00006\]](#page-26-2) Function Group Calibration Support

[\[SWS\\_SM\\_00020\]](#page-28-0) InternalState Propagation [\[SWS\\_SM\\_00021\]](#page-28-1) InternalState Influence [\[SWS\\_SM\\_00101\]](#page-34-1) Diagnostic Reset

[SWS\_SM\_00103] Diagnostic Reset Last Cause

[SWS\_SM\_00104] Diagnostic Reset Last Cause Retrieval [SWS\_SM\_00105] Diagnostic Reset Last Cause Reset

**Number Heading**

StateMachine

[\[SWS\\_SM\\_CONSTR\\_00012\]](#page-48-3) Stop running StateMachines in the final state of a StateMachine [\[SWS\\_SM\\_CONSTR\\_00013\]](#page-48-1) Function Group shall only be controlled by single StateMachine

**Table D.8: Added Constraints in R22-11**

<span id="page-97-3"></span>**D.3 Constraint and Specification Item History of this document**

5

98 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

4

**Number Heading**

[\[SWS\\_SM\\_00202\]](#page-35-0) Reset Execution [\[SWS\\_SM\\_00203\]](#page-34-4) Start update session [\[SWS\\_SM\\_00204\]](#page-35-1) Persist session status [\[SWS\\_SM\\_00205\]](#page-36-0) Stop update session [\[SWS\\_SM\\_00206\]](#page-36-1) prepare update [\[SWS\\_SM\\_00207\]](#page-36-2) prepare verify [\[SWS\\_SM\\_00208\]](#page-36-3) prepare rollback

[\[SWS\\_SM\\_00304\]](#page-38-4) Network Afterrun

[\[SWS\\_SM\\_91001\]](#page-71-3) [\[SWS\\_SM\\_91002\]](#page-72-2) [\[SWS\\_SM\\_91003\]](#page-73-2) [\[SWS\\_SM\\_91004\]](#page-78-3) [\[SWS\\_SM\\_91007\]](#page-71-2) [\[SWS\\_SM\\_91008\]](#page-72-1) [\[SWS\\_SM\\_91009\]](#page-73-1) [\[SWS\\_SM\\_91010\]](#page-79-2) [SWS\_SM\_91011] [SWS\_SM\_91012] [SWS\_SM\_91013] [SWS\_SM\_91014] [SWS\_SM\_91015] [\[SWS\\_SM\\_91016\]](#page-74-2) [\[SWS\\_SM\\_91017\]](#page-74-1) [\[SWS\\_SM\\_91018\]](#page-69-4) [\[SWS\\_SM\\_91019\]](#page-69-5) [SWS\_SM\_91020]

[\[SWS\\_SM\\_00400\]](#page-39-0) Execution Management

[\[SWS\\_SM\\_00401\]](#page-39-1) Execution Management Results

[\[SWS\\_SM\\_00106\]](#page-34-2) Enabling of rapid shutdown [\[SWS\\_SM\\_00107\]](#page-34-3) Disabling of rapid shutdown

[\[SWS\\_SM\\_00209\]](#page-35-2) Preventing multiple update sessions

[\[SWS\\_SM\\_00302\]](#page-38-5) NetworkHandle to FunctionGroupState [\[SWS\\_SM\\_00303\]](#page-38-3) FunctionGroupState to NetworkHandle

[\[SWS\\_SM\\_00500\]](#page-40-1) Virtualized/hierarchical State Management

[\[SWS\\_SM\\_00501\]](#page-40-2) Virtualized/hierarchical State Management internal State

5

99 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[\[SWS\\_SM\\_00300\]](#page-38-1) NetworkHandle Configuration [\[SWS\\_SM\\_00301\]](#page-38-2) NetworkHandle Registration

4

**Table D.9: Added Specification Items "in R21-11"**

100 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

Existence of State Management

**Number Heading**

[\[SWS\\_SM\\_NA\]](#page-81-1) Not applicable requirements

<span id="page-99-0"></span>**D.3.2 Changed Specification Items "in R21-11"**

<span id="page-99-1"></span>**D.3.3 Deleted Specification Items "in R21-11"**

<span id="page-99-2"></span>**D.3.4 Added Constraints "in R21-11"**

<span id="page-99-3"></span>**D.3.5 Changed Constraints "in R21-11"**

<span id="page-99-4"></span>**D.3.6 Deleted Constraints "in R21-11"**

[\[SWS\\_SM\\_-](#page-41-7) [CONSTR\\_00001\]](#page-41-7)

none

none

none

none

none

<span id="page-100-0"></span>**D.4 Constraint and Specification Item History of this document**

**according to AUTOSAR Release R20-11**

[SWS\_SM\_00100] Prevent Shutdown due to Diagnostic Session

[SWS\_SM\_00200] Prevent Shutdown during to Update Session

[SWS\_SM\_00104] Diagnostic Reset Last Cause Retrieval [SWS\_SM\_00105] Diagnostic Reset Last Cause Reset

[SWS\_SM\_00201] Supervision of Shutdown Prevention

<span id="page-100-1"></span>**D.4.1 Added Specification Items in R20-11**

[\[SWS\\_SM\\_00020\]](#page-28-0) InternalState Propagation [\[SWS\\_SM\\_00021\]](#page-28-1) InternalState Influence

[SWS\_SM\_00103] Diagnostic Reset Last Cause

[\[SWS\\_SM\\_00300\]](#page-38-1) NetworkHandle Configuration [\[SWS\\_SM\\_00301\]](#page-38-2) NetworkHandle Registration

[\[SWS\\_SM\\_00302\]](#page-38-5) NetworkHandle to FunctionGroupState [\[SWS\\_SM\\_00303\]](#page-38-3) FunctionGroupState to NetworkHandle

[\[SWS\\_SM\\_00101\]](#page-34-1) Diagnostic Reset

[\[SWS\\_SM\\_00202\]](#page-35-0) Reset Execution [\[SWS\\_SM\\_00203\]](#page-34-4) Start update session [\[SWS\\_SM\\_00204\]](#page-35-1) Persist session status [\[SWS\\_SM\\_00205\]](#page-36-0) Stop update session [\[SWS\\_SM\\_00206\]](#page-36-1) prepare update [\[SWS\\_SM\\_00207\]](#page-36-2) prepare verify [\[SWS\\_SM\\_00208\]](#page-36-3) prepare rollback

[\[SWS\\_SM\\_00304\]](#page-38-4) Network Afterrun

[\[SWS\\_SM\\_91001\]](#page-71-3) [\[SWS\\_SM\\_91002\]](#page-72-2) [\[SWS\\_SM\\_91003\]](#page-73-2) [\[SWS\\_SM\\_91004\]](#page-78-3)

[\[SWS\\_SM\\_00400\]](#page-39-0) Execution Management

[\[SWS\\_SM\\_00401\]](#page-39-1) Execution Management Results

[SWS\_SM\_00402] Function Group State Change Results [\[SWS\\_SM\\_00500\]](#page-40-1) Virtualized/hierarchical State Management

[\[SWS\\_SM\\_00501\]](#page-40-2) Virtualized/hierarchical State Management internal State

5

101 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[\[SWS\\_SM\\_00001\]](#page-25-2) Available Function Group (states) [\[SWS\\_SM\\_00005\]](#page-26-1) Function Group Calibration Support [\[SWS\\_SM\\_00006\]](#page-26-2) Function Group Calibration Support

**Number Heading**

4

**Table D.10: Added Specification Items in R20-11**

102 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**Number Heading**

<span id="page-101-0"></span>**D.4.2 Changed Specification Items in R20-11**

<span id="page-101-1"></span>**D.4.3 Deleted Specification Items in R20-11**

<span id="page-101-2"></span>**D.4.4 Added Constraints in R20-11**

<span id="page-101-3"></span>**D.4.5 Changed Constraints in R20-11**

<span id="page-101-4"></span>**D.4.6 Deleted Constraints in R20-11**

[\[SWS\\_SM\\_91007\]](#page-71-2) [\[SWS\\_SM\\_91008\]](#page-72-1) [\[SWS\\_SM\\_91009\]](#page-73-1) [\[SWS\\_SM\\_91010\]](#page-79-2) [SWS\_SM\_91011] [SWS\_SM\_91012] [SWS\_SM\_91013] [SWS\_SM\_91014] [SWS\_SM\_91015] [\[SWS\\_SM\\_91016\]](#page-74-2) [\[SWS\\_SM\\_91017\]](#page-74-1) [\[SWS\\_SM\\_91018\]](#page-69-4) [\[SWS\\_SM\\_91019\]](#page-69-5) [SWS\_SM\_91020]

none

none

none

none

none

<span id="page-102-0"></span>**D.5 Constraint and Specification Item History of this document**

**Table D.11: Changed Specification Items in 19-11**

103 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**according to AUTOSAR Release R19-11**

<span id="page-102-1"></span>**D.5.1 Added Specification Items in 19-11**

<span id="page-102-2"></span>**D.5.2 Changed Specification Items in 19-11**

<span id="page-102-3"></span>**D.5.3 Deleted Specification Items in 19-11**

<span id="page-102-4"></span>**D.5.4 Added Constraints in 19-11**

<span id="page-102-5"></span>**D.5.5 Changed Constraints in 19-11**

<span id="page-102-6"></span>**D.5.6 Deleted Constraints in 19-11**

[\[SWS\\_SM\\_00500\]](#page-40-1) Virtualized/hierarchical State Management

[\[SWS\\_SM\\_00501\]](#page-40-2) Virtualized/hierarchical State Management internal State

**Number Heading**

none

none

none

none

none

<span id="page-103-0"></span>**D.6 Constraint and Specification Item History of this document**

**Table D.12: Added Specification Items in 19-03**

**according to AUTOSAR Release R19-03**

<span id="page-103-1"></span>**D.6.1 Added Specification Items in 19-03**

[\[SWS\\_SM\\_00020\]](#page-28-0) InternalState Propagation [\[SWS\\_SM\\_00021\]](#page-28-1) InternalState Influence

<span id="page-103-2"></span>**D.6.2 Changed Specification Items in 19-03**

[SWS\_SM\_00003] Function Group State Retrieval

[\[SWS\\_SM\\_00006\]](#page-26-2) Function Group Calibration Support

[SWS\_SM\_00201] Supervision of Shutdown Prevention [\[SWS\\_SM\\_00302\]](#page-38-5) NetworkHandle to FunctionGroupState

[SWS\_SM\_00402] Function Group State Change Results [\[SWS\\_SM\\_00500\]](#page-40-1) Virtualized/hierarchical State Management

[\[SWS\\_SM\\_00401\]](#page-39-1) Execution Management Results

<span id="page-103-3"></span>**D.6.3 Deleted Specification Items in 19-03**

[SWS\_SM\_00011] Component (states) Handling [SWS\_SM\_00012] Component (states) Registration [SWS\_SM\_00013] Component (states) Configuration [SWS\_SM\_00014] Component (states) Enforcement

[SWS\_SM\_00010] Component (states)

**Number Heading**

[SWS\_SM\_00002] Function Group State Change Request

[SWS\_SM\_00004] Function Group State Change Request Result

[SWS\_SM\_00200] Prevent Shutdown during to Update Session

[\[SWS\\_SM\\_00501\]](#page-40-2) Virtualized/hierarchical State Management internal State

**Table D.13: Changed Specification Items in 19-03**

5

104 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**Number Heading**

**Number Heading**

[\[SWS\\_SM\\_00202\]](#page-35-0) Reset Execution

4

**Table D.14: Deleted Specification Items in 19-03**

105 of 105 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**Number Heading**

<span id="page-104-0"></span>**D.6.4 Added Constraints in 19-03**

<span id="page-104-1"></span>**D.6.5 Changed Constraints in 19-03**

<span id="page-104-2"></span>**D.6.6 Deleted Constraints in 19-03**

none

none

none

[SWS\_SM\_00015] Component (states) Transitions [SWS\_SM\_00102] Component States for Reset