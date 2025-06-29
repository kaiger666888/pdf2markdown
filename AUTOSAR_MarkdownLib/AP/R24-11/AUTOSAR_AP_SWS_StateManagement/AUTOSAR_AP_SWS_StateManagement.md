• Remove support for DiagnosticReset

requirements for customer-specific StateManagement implementation

• Adopt document to new SWS template

Management support to StateMachine

• Add Network Management support to

• Add Controller/Agent StateMachine

• Add UpdateAllowed service interface

• Extend StartStartMachine feature of

• Replace Network Management service

• Remove obsolete mentionings of

CommunicationGroups

• Remove non-implementable

• Add Update and Configuration

StateMachine approach

StateMachine approach

Interface by C++ API

approach

approach

5

1 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-0-0"></span>**Document Title** Specification of State

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 908

Management

**Document Change History**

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

• Removed items regarding

Diagnostic Management

• Interface towards Update And

• Interface towards Diagnostic Management updated

Communication Groups

Management updated

Communication Groups

interface removed

5

2 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

• Harmonized error codes for UpdateRequest interface

• Fixed wrong description in UpdateRequest interface

Management

Management

session

chapter 9

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

• Interface with ExecutionManagement

• RequestState and ReleaseRequest kept

• Changed Document Status from Final to

• RequestState and ReleaseRequest are

• State Managements internal states can now be influenced by "Trigger" and are

distributed by "Notifier" fields

changed to StateClient

• Removed components

now deprecated

• Initial release

deprecated

published

4

3 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other Functional Clusters](#page-13-0) 14

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-19-0) 20

[7.1 State Management Responsibilities](#page-19-1) . . . . . . . . . . . . . . . . . . . . 20 [7.1.1 Machine State](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.2 Function Group State](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.3 State Management Architecture](#page-23-0) . . . . . . . . . . . . . . . . 24 [7.2 Interaction with Platform Health Management](#page-24-0) . . . . . . . . . . . . . . 25 [7.3 Interaction with Update and Configuration Management](#page-25-0) . . . . . . . . 26 [7.4 Interaction with Network Management](#page-29-0) . . . . . . . . . . . . . . . . . . 30 [7.5 Interaction with Execution Management](#page-30-0) . . . . . . . . . . . . . . . . . 31 [7.6 StateManagement StateMachine](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [7.6.1 StateMachine introduction](#page-32-1) . . . . . . . . . . . . . . . . . . . 33 [7.6.2 Controlling application for StateMachine States](#page-33-0) . . . . . . . . 34 [7.6.3 StateMachine design considerations](#page-36-0) . . . . . . . . . . . . . . 37 [7.6.4 StateMachine general conditions](#page-39-0) . . . . . . . . . . . . . . . . 40 [7.6.5 StateMachine state changes](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [7.6.6 StateMachine ActionLists](#page-45-0) . . . . . . . . . . . . . . . . . . . . 46 [7.6.7 StateMachine ActionListItems](#page-45-1) . . . . . . . . . . . . . . . . . 46 [7.6.8 Controlling multiple StateMachine Instances](#page-49-0) . . . . . . . . . 50 [7.6.9 ActionListItem Sleep](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [7.6.10 ActionListItem SetNetworkHandle](#page-54-0) . . . . . . . . . . . . . . . 55 [7.6.11 StateMachine State notification](#page-56-0) . . . . . . . . . . . . . . . . . 57

[7.6.12 StateMachine support for Update and Configuration Man-](#page-58-0)

[7.7 Functional cluster life-cycle](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.7.1 Startup](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.7.2 Shutdown](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.7.3 Restart](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.7.4 Daemon crash](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 79

5 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[agement](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Further applicable specification](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Known limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 Provided Interfaces](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Required Interfaces](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[7.8 Reporting](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.8.1 Security Events](#page-78-3) . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.8.2 Log Messages](#page-78-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.8.3 Violation Messages](#page-78-5) . . . . . . . . . . . . . . . . . . . . . . . 79 [7.8.4 Production Errors](#page-78-6) . . . . . . . . . . . . . . . . . . . . . . . . 79

[8 API specification](#page-79-0) 80

[9 Service Interfaces](#page-80-0) 81

[10 Configuration](#page-95-0) 96

[A Mentioned Manifest Elements](#page-96-0) 97

[B Demands and constraints on Base Software \(normative\)](#page-107-0) 108

[C Platform Extension Interfaces \(normative\)](#page-108-0) 109

[D Not implemented requirements](#page-109-0) 110

[E History of Constraints and Specification Items](#page-110-0) 111

[lease R23-11 and R24-11](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . . 111 [E.1.1 Added Specification Items in R24-11](#page-110-2) . . . . . . . . . . . . . . 111 [E.1.2 Changed Specification Items in R24-11](#page-111-0) . . . . . . . . . . . . 112 [E.1.3 Deleted Specification Items in R24-11](#page-113-0) . . . . . . . . . . . . . 114 [E.1.4 Added Constraints in R24-11](#page-114-0) . . . . . . . . . . . . . . . . . . 115 [E.1.5 Changed Constraints in R24-11](#page-115-0) . . . . . . . . . . . . . . . . 116 [E.1.6 Deleted Constraints in R24-11](#page-116-0) . . . . . . . . . . . . . . . . . 117

[lease R22-11 and R23-11](#page-116-1) . . . . . . . . . . . . . . . . . . . . . . . . . 117 [E.2.1 Added Specification Items in R23-11](#page-116-2) . . . . . . . . . . . . . . 117

[E.1 Constraint and Specification Item Changes between AUTOSAR Re-](#page-110-1)

[E.2 Constraint and Specification Item Changes between AUTOSAR Re-](#page-116-1)

6 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[10.1 Default Values](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.2 Semantic Constraints](#page-95-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96

[9.1 Implementation Data Types](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . 81 [9.1.1 Data types for Update And Configuration Management inter-](#page-80-2)

[9.1.2 Data types for StateMachine interaction](#page-81-0) . . . . . . . . . . . . 82 [9.1.3 Data types for StateMachine notification](#page-81-1) . . . . . . . . . . . . 82 [9.1.4 Data types for UpdateAllowed service interface](#page-82-0) . . . . . . . . 83 [9.1.5 Data types for ResetMachineNotifier](#page-82-1) . . . . . . . . . . . . . . 83 [9.2 Provided Service Interfaces](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . 84 [9.2.1 UpdateRequest](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . 84 [9.2.2 StateMachine service](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . 89 [9.2.3 StateMachine UpdateAllowed service](#page-91-0) . . . . . . . . . . . . . 92 [9.3 Required Service Interfaces](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . 94 [9.4 Application Errors](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [9.4.1 StateManagement Error Domain](#page-94-1) . . . . . . . . . . . . . . . . 95

[action](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81

[E.2.2 Changed Specification Items in R23-11](#page-117-0) . . . . . . . . . . . . 118 [E.2.3 Deleted Specification Items in R23-11](#page-118-0) . . . . . . . . . . . . . 119 [E.2.4 Added Constraints in R23-11](#page-118-1) . . . . . . . . . . . . . . . . . . 119 [E.2.5 Changed Constraints in R23-11](#page-119-0) . . . . . . . . . . . . . . . . 120 [E.2.6 Deleted Constraints in R23-11](#page-119-1) . . . . . . . . . . . . . . . . . 120

[lease R21-11 and R22-11](#page-119-2) . . . . . . . . . . . . . . . . . . . . . . . . . 120 [E.3.1 Added Specification Items in R22-11](#page-119-3) . . . . . . . . . . . . . . 120 [E.3.2 Changed Specification Items in R22-11](#page-120-0) . . . . . . . . . . . . 121 [E.3.3 Deleted Specification Items in R22-11](#page-121-0) . . . . . . . . . . . . . 122 [E.3.4 Added Constraints in R22-11](#page-121-1) . . . . . . . . . . . . . . . . . . 122 [E.3.5 Changed Constraints in R22-11](#page-121-2) . . . . . . . . . . . . . . . . 122 [E.3.6 Deleted Constraints in R22-11](#page-121-3) . . . . . . . . . . . . . . . . . 122

[lease R20-11 and R21-11](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . 123 [E.4.1 Added Specification Items "in R21-11"](#page-122-1) . . . . . . . . . . . . . 123 [E.4.2 Changed Specification Items "in R21-11"](#page-123-0) . . . . . . . . . . . 124 [E.4.3 Deleted Specification Items "in R21-11"](#page-123-1) . . . . . . . . . . . . 124 [E.4.4 Added Constraints "in R21-11"](#page-123-2) . . . . . . . . . . . . . . . . . 124 [E.4.5 Changed Constraints "in R21-11"](#page-123-3) . . . . . . . . . . . . . . . 124 [E.4.6 Deleted Constraints "in R21-11"](#page-124-0) . . . . . . . . . . . . . . . . 125

[lease R19-11 and R20-11](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . 125 [E.5.1 Added Specification Items in R20-11](#page-124-2) . . . . . . . . . . . . . . 125 [E.5.2 Changed Specification Items in R20-11](#page-125-0) . . . . . . . . . . . . 126 [E.5.3 Deleted Specification Items in R20-11](#page-125-1) . . . . . . . . . . . . . 126 [E.5.4 Added Constraints in R20-11](#page-125-2) . . . . . . . . . . . . . . . . . . 126 [E.5.5 Changed Constraints in R20-11](#page-125-3) . . . . . . . . . . . . . . . . 126 [E.5.6 Deleted Constraints in R20-11](#page-126-0) . . . . . . . . . . . . . . . . . 127

[lease R19-03 and R19-11](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . . 127 [E.6.1 Added Specification Items in 19-11](#page-126-2) . . . . . . . . . . . . . . 127 [E.6.2 Changed Specification Items in 19-11](#page-126-3) . . . . . . . . . . . . . 127 [E.6.3 Deleted Specification Items in 19-11](#page-126-4) . . . . . . . . . . . . . . 127 [E.6.4 Added Constraints in 19-11](#page-126-5) . . . . . . . . . . . . . . . . . . . 127 [E.6.5 Changed Constraints in 19-11](#page-126-6) . . . . . . . . . . . . . . . . . 127 [E.6.6 Deleted Constraints in 19-11](#page-126-7) . . . . . . . . . . . . . . . . . . 127

[03](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [E.7.1 Added Specification Items in 19-03](#page-127-1) . . . . . . . . . . . . . . 128 [E.7.2 Changed Specification Items in 19-03](#page-127-2) . . . . . . . . . . . . . 128 [E.7.3 Deleted Specification Items in 19-03](#page-127-3) . . . . . . . . . . . . . . 128 [E.7.4 Added Constraints in 19-03](#page-128-0) . . . . . . . . . . . . . . . . . . . 129 [E.7.5 Changed Constraints in 19-03](#page-128-1) . . . . . . . . . . . . . . . . . 129 [E.7.6 Deleted Constraints in 19-03](#page-128-2) . . . . . . . . . . . . . . . . . . 129

[E.3 Constraint and Specification Item Changes between AUTOSAR Re-](#page-119-2)

[E.4 Constraint and Specification Item Changes between AUTOSAR Re-](#page-122-0)

[E.5 Constraint and Specification Item Changes between AUTOSAR Re-](#page-124-1)

[E.6 Constraint and Specification Item Changes between AUTOSAR Re-](#page-126-1)

[E.7 Constraint and Specification Item Changes in AUTOSAR Release R19-](#page-127-0)

7 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-7-0"></span>**1 Introduction and functional overview**

cluster within the [Adaptive Platform Services](#page-9-1).

[Platform](#page-9-2) Application or [Adaptive Application](#page-9-3).

[AUTOSAR Adaptive Platform](#page-9-2).

This document is the software specification of the [State Management](#page-9-0) functional

[State Management](#page-9-0) is responsible for determination the state of any of its internal statemachines, based on information received from other [AUTOSAR Adaptive](#page-9-2)

Interaction with other applications includes requesting [Function Group State](#page-9-4) transitions (as well as those for recovery actions), influencing the state from [Net](#page-8-1)[workHandles](#page-8-1), and supporting coordinated update sessions by transitioning [Func](#page-9-5)[tion Groups](#page-9-5) to different states according to the current update session phase. These interactions are facilitated through ara::com service interfaces and C++ APIs. [State Management](#page-9-0) remains highly OEM and project-specific. Depending on the chosen implementation, chapter [7](#page-19-0) provides two approaches for working with [State](#page-9-0) [Management](#page-9-0). One approach focuses on the interface level only, allowing OEM flexibility in implementing internal logic and handling configurations. The other approach provides a standardized method for managing configurations and defining how these configurations interact with internal logic, following a [StateMachine](#page-8-2)-based approach.

Section [7](#page-19-0) describes how [State Management](#page-9-0) concepts are realized within the

8 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Terms: Description:**

The glossary below includes acronyms and abbreviations relevant to the [State Man-](#page-9-0)

<span id="page-8-1"></span>Network Handle Network Handles are provided by [Network Management](#page-9-6). A

<span id="page-8-2"></span>StateMachine Collection of modelled [StateMachine States](#page-8-3), each asso-

<span id="page-8-3"></span>[chine](#page-8-2) has to be configured. StateMachine State A modelled state of a [StateMachine](#page-8-2) which can be entered

<span id="page-8-9"></span>Initial State A [StateMachine State](#page-8-3) that is configured as [ModeDecla-](#page-98-2)

<span id="page-8-4"></span>ActionList Collection of modelled [ActionListItems](#page-8-7) defining actions to be

<span id="page-8-7"></span>ActionListItem Defines a specific action to be performed, e.g. [Function](#page-9-4)

<span id="page-8-5"></span>TransitionRequestTable A modelled set of rules which defines valid [StateMachine](#page-8-3)

<span id="page-8-6"></span>ErrorRecoveryTable A modelled set of rules which defines [StateMachine State](#page-8-3)

<span id="page-8-8"></span>SMControlApplication Project-specific [Adaptive Application](#page-9-3)(s) which evaluates

9 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[agementTriggerCompareRule](#page-106-0). StateMachine error notification Notification towards a [StateMachine](#page-8-2) triggered by [Platform](#page-9-7)

a parameter.

handle represents a set of (partial) networks.

represented by meta-class [ModeDeclaration](#page-98-1).

meta-class [StateManagementActionItem](#page-102-1).

[StateManagementErrorCompareRule](#page-103-0).

ciated with an [ActionList](#page-8-4), where [TransitionRequest-](#page-8-5)[Table](#page-8-5) and [ErrorRecoveryTable](#page-8-6) are defining possible [StateMachine State](#page-8-3) transitions. A [StateMachine](#page-8-2) can be used to control a set of software in a configurable way[.](#page-8-2) [StateMachine](#page-8-2) is represented by meta-class [ModeDeclara](#page-98-0)[tionGroupPrototype](#page-98-0). The [StateManagementStateNo](#page-105-0)[tification](#page-105-0).[stateMachine](#page-105-1).[category](#page-97-0) for each [StateMa-](#page-8-2)

based on [StateMachine](#page-8-2) inputs. Each [StateMachine State](#page-8-3) has an associated [ActionList](#page-8-4). [StateMachine State](#page-8-3) is

[rationGroup](#page-98-2).InitialMode. This state is used for the very first [StateMachine State](#page-8-3) transition when [StateMachine](#page-8-2) is started (e.g. [ActionListItem](#page-8-7) [\[SWS\\_SM\\_00612\]](#page-50-0) is processed) and no specific [StateMachine State](#page-8-3) is provided as

performed on entering a [StateMachine State](#page-8-3). [ActionList](#page-8-4) is represented by meta-class [StateManagementActionList](#page-102-0).

[Group State](#page-9-4) transition, [StateMachine State](#page-8-3) transition or a [NetworkHandle](#page-8-1) switch. [ActionListItem](#page-8-7) is represented by

[State](#page-8-3) transitions for a [StateMachine](#page-8-2). [TransitionRe](#page-8-5)[questTable](#page-8-5) is represented by a set of meta-class [StateMan-](#page-106-0)

[Health Management](#page-9-7) or [Execution Management](#page-9-8) to inform [StateMachine](#page-8-2) about a problem in a [Function Group](#page-9-5). Notifi-

transitions for a [StateMachine](#page-8-2), based on received error events. [ErrorRecoveryTable](#page-8-6) is represented by a set of meta-class

information from the system to request [StateMachine State](#page-8-3) changes from a [StateMachine](#page-8-2) via [StateMachineService](#page-88-1) interface. The [SMControlApplication](#page-8-8), which is communicating with the [Controller](#page-9-9) has to provide information if update is

cation will lead to a change in [StateMachine State](#page-8-3).

possible or not (This is done via [UpdateAllowed](#page-91-1) field).

[agement](#page-9-0) module that are not included in the AUTOSAR glossary[\[1\]](#page-10-2).

[tification](#page-105-0).[stateMachine](#page-105-1).[category](#page-97-0) set to **STATE\_MANAGEMENT\_CONTROLLER**. Exactly one instance has to be configured. [Controller](#page-9-9) can make use of [ActionListItems](#page-8-7) for starting and stopping [StateMachines](#page-8-2) of type [Agent](#page-9-10) and provides a configurable way to define lifecycle

[tification](#page-105-0).[stateMachine](#page-105-1).[category](#page-97-0) set to **STATE\_MANAGEMENT\_AGENT**. An arbitrary number of instances can be configured. An [Agent](#page-9-10) (in contrast to the [Controller](#page-9-9)) cannot use [ActionListItems](#page-8-7) for starting and

states of the [Machine](#page-9-11) (e.g. startup and shutdown).

<span id="page-9-9"></span>Controller A [StateMachine](#page-8-2) with [StateManagementStateNo-](#page-105-0)

<span id="page-9-10"></span>Agent A [StateMachine](#page-8-2) with [StateManagementStateNo-](#page-105-0)

stopping other [StateMachines](#page-8-2).

**Table 2.1: Technical Terms**

The following technical terms used in this document are defined in the corresponding

Communication Management see [\[2\]](#page-10-3) Specification of Communication Management

<span id="page-9-17"></span><span id="page-9-13"></span><span id="page-9-7"></span>Platform Health Management see [\[6\]](#page-10-7) Specification of Platform Health Management

ment see [\[9\]](#page-10-10) Requirements on Identity and Access Management

agement see [\[10\]](#page-10-11) Specification of Update and Configuration Management

**Table 2.2: Reference to Technical Terms**

<span id="page-9-11"></span>10 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-9-6"></span>Network Management see [\[7\]](#page-10-8) Specification of Network Management

<span id="page-9-12"></span>Diagnostic Management see [\[8\]](#page-10-9) Specification of Diagnostics

<span id="page-9-20"></span><span id="page-9-19"></span><span id="page-9-18"></span><span id="page-9-3"></span><span id="page-9-2"></span><span id="page-9-1"></span>Adaptive Application see [\[1\]](#page-10-2) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[1\]](#page-10-2) AUTOSAR Glossary Adaptive Platform Foundation see [\[1\]](#page-10-2) AUTOSAR Glossary Adaptive Platform Services see [\[1\]](#page-10-2) AUTOSAR Glossary Process see [\[1\]](#page-10-2) AUTOSAR Glossary Manifest see [\[1\]](#page-10-2) AUTOSAR Glossary Executable see [\[1\]](#page-10-2) AUTOSAR Glossary Functional Cluster see [\[1\]](#page-10-2) AUTOSAR Glossary Software Cluster see [\[1\]](#page-10-2) AUTOSAR Glossary Diagnostic Address see [\[1\]](#page-10-2) AUTOSAR Glossary Machine see [\[1\]](#page-10-2) AUTOSAR Glossary Service see [\[1\]](#page-10-2) AUTOSAR Glossary Service Interface see [\[1\]](#page-10-2) AUTOSAR Glossary Service Discovery see [\[1\]](#page-10-2) AUTOSAR Glossary

<span id="page-9-16"></span><span id="page-9-8"></span><span id="page-9-5"></span><span id="page-9-4"></span><span id="page-9-0"></span>State Management see [\[3\]](#page-10-4) Requirements of State Management Execution Management see [\[4\]](#page-10-5) Requirements on Execution Management Modelled Process see [\[4\]](#page-10-5) Requirements on Execution Management Function Group see [\[4\]](#page-10-5) Requirements on Execution Management Function Group State see [\[4\]](#page-10-5) Requirements on Execution Management Machine State see [\[4\]](#page-10-5) Requirements on Execution Management Execution Manifest see [\[5\]](#page-10-6) Methodology for Adaptive Platform Machine Manifest see [\[5\]](#page-10-6) Methodology for Adaptive Platform

document mentioned in the table below.

<span id="page-9-15"></span>Identity and Access Manage-

<span id="page-9-14"></span>Update and Configuration Man-

**Term Description**

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-4"></span>[3] Requirements of State Management

<span id="page-10-6"></span>[5] Methodology for Adaptive Platform AUTOSAR\_AP\_TR\_Methodology

<span id="page-10-8"></span>[7] Specification of Network Management

AUTOSAR\_AP\_SWS\_Diagnostics

<span id="page-10-12"></span>[11] Specification of Adaptive Platform Core

AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_AP\_SWS\_Core

<span id="page-10-14"></span>[13] Specification of Manifest

<span id="page-10-9"></span>[8] Specification of Diagnostics

<span id="page-10-3"></span>[2] Specification of Communication Management

AUTOSAR\_AP\_RS\_StateManagement

<span id="page-10-5"></span>[4] Requirements on Execution Management

AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-10-7"></span>[6] Specification of Platform Health Management

AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-10-10"></span>[9] Requirements on Identity and Access Management AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

<span id="page-10-11"></span>[10] Specification of Update and Configuration Management

<span id="page-10-13"></span>[12] Explanation of Adaptive Platform Software Architecture

AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

11 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

AUTOSAR\_AP\_SWS\_PlatformHealthManagement

AUTOSAR\_AP\_SWS\_CommunicationManagement

[ment](#page-9-0) are:

<span id="page-10-2"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

The main documents that serve as input for the specification of the [State Manage-](#page-9-0)

<span id="page-11-0"></span>**3.2 Further applicable specification**

[State Management](#page-9-0).

AUTOSAR provides a core specification [\[11\]](#page-10-12) which is also applicable for [State Man](#page-9-0)[agement](#page-9-0). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered an additional and required specification for implementing

12 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-12-0"></span>**4 Constraints and assumptions**

This section lists known limitations of [State Management](#page-9-0) and their relation to this release of the [AUTOSAR Adaptive Platform](#page-9-2) with the intent to provide an indication how [State Management](#page-9-0) within the context of the [AUTOSAR Adaptive Platform](#page-9-2)

The following functionality is mentioned within this document but is not (fully) specified

13 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

• interaction with [Diagnostic Management](#page-9-12) has to be clarified in one of the up-

<span id="page-12-1"></span>**4.1 Known limitations**

will evolve in future releases.

coming releases.

in this release:

<span id="page-13-0"></span>**5 Dependencies to other Functional Clusters**

required by [State Management](#page-9-0).

[Platform](#page-9-2) is provided in [\[12\]](#page-10-13).

<span id="page-13-1"></span>**5.1 Provided Interfaces**

[Platform](#page-9-2).

This chapter provides an informative guideline of the interaction of [State Manage](#page-9-0)[ment](#page-9-0) with other Functional Clusters in the [AUTOSAR Adaptive Platform](#page-9-2). Section [5.1](#page-13-1) ["Provided Interfaces"](#page-13-1) lists the public interfaces provided by [State Management](#page-9-0) to other Functional Clusters. Section [5.2](#page-14-0) ["Required Interfaces"](#page-14-0) lists the public interfaces

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of internal interfaces are up to the platform provider. Additional internal interfaces, parameters and return values can be added.

A detailed technical architecture documentation of the overall [AUTOSAR Adaptive](#page-9-2)

«aapFunctionalCluster» State Management

**Figure 5.1: Interfaces provided by State Management to other Functional Clusters**

Figure [5.1](#page-13-2) shows interfaces provided by [State Management](#page-9-0) to other Functional Clusters within the [AUTOSAR Adaptive Platform](#page-9-2). [Table](#page-0-0) [5.1](#page-0-0) provides a complete list of interfaces provided to other Functional Clusters within the [AUTOSAR Adaptive](#page-9-2)

14 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

«aapRequiredPort» «use»

«aapProvidedPort» «aapProvidedPort»

«aapPortInterface,aapAPI» RecoveryAction

«aapFunctionalCluster» Platform Health Management

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

daemon-based

<span id="page-13-2"></span>daemon-based

«aapAraComServiceInterface,aapInte... UpdateRequest «aapAccessControlled, aapServiceFie...

«use»

«aapFunctionalCluster» Update and Configuration Management

«aapAccessControlled, aapServiceMe...

+ ResetMachineNotifier

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

daemon-based

This interface is used to interact with State Management

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetCurrentValueSize() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use» «aapRequiredPort»

«aapFunctionalClust... Persistency

«aapAPI,aapNativeInterface» FunctionGroupState

+ Create()

of the Adaptive Platform during an update.

*Interface Functional Cluster Purpose*

Management

UpdateRequest Update and Configuration

<span id="page-14-0"></span>**5.2 Required Interfaces**

daemon-based

«aapFunctionalCluster» Platform Health Management

<span id="page-14-2"></span>daemon-based

daemon-based

+ Create(function) + GetExecutionError()

tional Clusters within the [AUTOSAR Adaptive Platform](#page-9-2).

«aapAPI,aapNativeInterface» StateClient

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

«aapAPI,aapPortInterface» SupervisedEntity

«use» «aapRequiredPort»

+ ReportCheckpoint()

<span id="page-14-1"></span>daemon-based

RecoveryAction Platform Health Management Platform Health Management uses this interface to

**Table 5.1: Interfaces provided to other Functional Clusters**

«aapFunctionalCluster» State Management

+ GetNetworkRequestedState() + GetNetworkState()

«aapAPI,aapPortInterface» NetworkHandle

«use» «aapRequiredPort»

+ RegisterNetworkRequestedStateChangeNotifier() + RegisterNetworkStateChangeNotifier() + SetNetworkRequestedState()

+ UnregisterNetworkRequestedStateChangeNotifier() + UnregisterNetworkStateChangeNotifier()

> «aapFunctionalCluster» Network Management

**Figure 5.2: Interfaces required by State Management from other Functional Clusters**

Figure [5.2](#page-14-1) shows the interfaces required by [State Management](#page-9-0) from other Func-

«aapFunctionalCluster» State Management

> «aapAPI,aapPortInterface» FunctionGroup

«use» «use» «use» «aapRequiredPort»

> «aapFunctionalCluster» Execution Management

**Figure 5.3: Interfaces required by State Management from Execution Management**

Figure [5.3](#page-14-2) shows interfaces required by [State Management](#page-9-0) from [Execution Man](#page-9-8)[agement](#page-9-8) within the [AUTOSAR Adaptive Platform](#page-9-2). [Table](#page-0-0) [5.2](#page-0-0) provides a complete

15 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

+ Create()

trigger failure recovery.

list of required interfaces from other Functional Clusters within the [AUTOSAR Adap-](#page-9-2)

ExecutionClient This interface shall be used to report the state of the

FunctionGroup This interface shall be used to construct

FunctionGroupState This interface shall be used to request

StateClient This interface shall be used to request

Log and Trace Logger State Management shall use this interface to log

Network Management NetworkHandle This interface shall be used to retrieve information about

Persistency KeyValueStorage Used to store the internal state of State Management.

**Table 5.2: Interfaces required from other Functional Clusters**

16 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

State Management process(es).

FunctionGroupState transitions.

FunctionGroupState transitions.

the network status of a NetworkHandle.

supervision of its process(es) by Platform Health

FunctionGroupStates.

standardized messages.

SupervisedEntity State Management shall use this interface to enable

Management.

[tive Platform](#page-9-2).

Execution Management

Execution Management

Execution Management

Execution Management

Platform Health Management

*Functional Cluster Interface Purpose*

<span id="page-16-0"></span>**6 Requirements Tracing**

<span id="page-16-10"></span>**[RS\_AP\_00149]** Error handling for non-initialized

<span id="page-16-2"></span>**[RS\_AP\_00150]** Provide only interfaces that are

<span id="page-16-1"></span>**[RS\_SM\_00001]** State Management shall coordinate

Applications.

Functional Cluster

The following tables reference the requirements specified in [\[3\]](#page-10-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

[\[SWS\\_SM\\_91028\]](#page-89-0)

[\[SWS\\_SM\\_91020\]](#page-81-2)

[\[SWS\\_SM\\_91028\]](#page-89-0)

[\[SWS\\_SM\\_91010\]](#page-94-2)

[\[SWS\\_SM\\_91010\]](#page-94-2) [\[SWS\\_SM\\_91016\]](#page-83-3) [\[SWS\\_SM\\_91017\]](#page-83-2) [\[SWS\\_SM\\_91018\]](#page-80-3) [\[SWS\\_SM\\_91019\]](#page-80-4) [\[SWS\\_SM\\_91020\]](#page-81-2) [\[SWS\\_SM\\_91021\]](#page-88-2) [\[SWS\\_SM\\_91023\]](#page-81-3) [\[SWS\\_SM\\_91024\]](#page-91-2) [\[SWS\\_SM\\_91028\]](#page-89-0)

[\[SWS\\_SM\\_00203\]](#page-25-1) [\[SWS\\_SM\\_00210\]](#page-26-0) [\[SWS\\_SM\\_00400\]](#page-30-1) [\[SWS\\_SM\\_00401\]](#page-31-0) [\[SWS\\_SM\\_00600\]](#page-35-0) [\[SWS\\_SM\\_00601\]](#page-41-0) [\[SWS\\_SM\\_00602\]](#page-42-0) [\[SWS\\_SM\\_00603\]](#page-42-1) [\[SWS\\_SM\\_00604\]](#page-42-2) [\[SWS\\_SM\\_00605\]](#page-42-3) [\[SWS\\_SM\\_00606\]](#page-43-0) [\[SWS\\_SM\\_00607\]](#page-43-1) [\[SWS\\_SM\\_00608\]](#page-46-0) [\[SWS\\_SM\\_00609\]](#page-46-1) [\[SWS\\_SM\\_00610\]](#page-46-2) [\[SWS\\_SM\\_00611\]](#page-46-3) [\[SWS\\_SM\\_00612\]](#page-50-0) [\[SWS\\_SM\\_00613\]](#page-50-1) [\[SWS\\_SM\\_00614\]](#page-52-0) [\[SWS\\_SM\\_00615\]](#page-52-1) [\[SWS\\_SM\\_00616\]](#page-57-0) [\[SWS\\_SM\\_00617\]](#page-57-1) [\[SWS\\_SM\\_00618\]](#page-36-1) [\[SWS\\_SM\\_00619\]](#page-36-2) [\[SWS\\_SM\\_00620\]](#page-44-0) [\[SWS\\_SM\\_00621\]](#page-44-1) [\[SWS\\_SM\\_00622\]](#page-50-2) [\[SWS\\_SM\\_00623\]](#page-50-3) [\[SWS\\_SM\\_00624\]](#page-54-1) [\[SWS\\_SM\\_00625\]](#page-55-0) [\[SWS\\_SM\\_00626\]](#page-55-1) [\[SWS\\_SM\\_00627\]](#page-64-0) [\[SWS\\_SM\\_00628\]](#page-67-0) [\[SWS\\_SM\\_00629\]](#page-60-0) [\[SWS\\_SM\\_00630\]](#page-61-0) [\[SWS\\_SM\\_00631\]](#page-61-1) [\[SWS\\_SM\\_00633\]](#page-64-1) [\[SWS\\_SM\\_00634\]](#page-65-0) [\[SWS\\_SM\\_00635\]](#page-65-1) [\[SWS\\_SM\\_00636\]](#page-65-2) [\[SWS\\_SM\\_00638\]](#page-66-0) [\[SWS\\_SM\\_00639\]](#page-67-1) [\[SWS\\_SM\\_00640\]](#page-67-2) [\[SWS\\_SM\\_00642\]](#page-70-0) [\[SWS\\_SM\\_00643\]](#page-70-1) [\[SWS\\_SM\\_00644\]](#page-70-2) [\[SWS\\_SM\\_00645\]](#page-70-3) [\[SWS\\_SM\\_00646\]](#page-76-0) [\[SWS\\_SM\\_00647\]](#page-76-1) [\[SWS\\_SM\\_00648\]](#page-37-0) [\[SWS\\_SM\\_00649\]](#page-64-2) [\[SWS\\_SM\\_00650\]](#page-43-2) [\[SWS\\_SM\\_00651\]](#page-52-2) [\[SWS\\_SM\\_00654\]](#page-62-0) [\[SWS\\_SM\\_00655\]](#page-63-0) [\[SWS\\_SM\\_00656\]](#page-76-2) [\[SWS\\_SM\\_00657\]](#page-72-0) [\[SWS\\_SM\\_00658\]](#page-71-0) [\[SWS\\_SM\\_00659\]](#page-61-2) [\[SWS\\_SM\\_00660\]](#page-76-3) [\[SWS\\_SM\\_00661\]](#page-71-1) [\[SWS\\_SM\\_00662\]](#page-74-0) [\[SWS\\_SM\\_00663\]](#page-74-1) [\[SWS\\_SM\\_00664\]](#page-63-1) [\[SWS\\_SM\\_00665\]](#page-35-1) [\[SWS\\_SM\\_91016\]](#page-83-3) [\[SWS\\_SM\\_91017\]](#page-83-2) [\[SWS\\_SM\\_91021\]](#page-88-2) [\[SWS\\_SM\\_91022\]](#page-88-3) [\[SWS\\_SM\\_91023\]](#page-81-3)

5

ment this means that this requirement is not fulfilled by this document.

<span id="page-16-7"></span><span id="page-16-4"></span>**[RS\_AP\_00115]** Public namespaces [\[SWS\\_SM\\_91017\]](#page-83-2) [\[SWS\\_SM\\_91028\]](#page-89-0) **[RS\_AP\_00119]** Return values / application errors [\[SWS\\_SM\\_91010\]](#page-94-2) [\[SWS\\_SM\\_91017\]](#page-83-2)

<span id="page-16-8"></span><span id="page-16-5"></span><span id="page-16-3"></span>**[RS\_AP\_00120]** Method and Function names [\[SWS\\_SM\\_91017\]](#page-83-2) [\[SWS\\_SM\\_91028\]](#page-89-0) **[RS\_AP\_00121]** Parameter names [\[SWS\\_SM\\_91017\]](#page-83-2) [\[SWS\\_SM\\_91028\]](#page-89-0) **[RS\_AP\_00122]** Type names [\[SWS\\_SM\\_91018\]](#page-80-3) [\[SWS\\_SM\\_91019\]](#page-80-4)

<span id="page-16-6"></span>**[RS\_AP\_00142]** Handling of unsuccessful operations [\[SWS\\_SM\\_91010\]](#page-94-2) [\[SWS\\_SM\\_91017\]](#page-83-2)

5

17 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**Requirement Description Satisfied by**

<span id="page-16-9"></span>**[RS\_AP\_00125]** Enumerator and constant names [\[SWS\\_SM\\_91010\]](#page-94-2)

intended to be used by AUTOSAR Applications and Functional Clusters

and control multiple sets of

4

[\[SWS\\_SM\\_91024\]](#page-91-2) [\[SWS\\_SM\\_91025\]](#page-91-3) [\[SWS\\_SM\\_91026\]](#page-82-2) [\[SWS\\_SM\\_91027\]](#page-82-3) [\[SWS\\_SM\\_91028\]](#page-89-0) [\[SWS\\_SM\\_91100\]](#page-84-0) [\[SWS\\_SM\\_91101\]](#page-84-1) [\[SWS\\_SM\\_91102\]](#page-85-0) [\[SWS\\_SM\\_91103\]](#page-85-1) [\[SWS\\_SM\\_91104\]](#page-86-0) [\[SWS\\_SM\\_91105\]](#page-86-1) [\[SWS\\_SM\\_91106\]](#page-84-2) [\[SWS\\_SM\\_91107\]](#page-88-4) [\[SWS\\_SM\\_91108\]](#page-91-4)

[\[SWS\\_SM\\_00202\]](#page-27-0) [\[SWS\\_SM\\_00204\]](#page-27-1) [\[SWS\\_SM\\_00205\]](#page-27-2) [\[SWS\\_SM\\_00206\]](#page-28-0) [\[SWS\\_SM\\_00207\]](#page-28-1) [\[SWS\\_SM\\_00208\]](#page-28-2) [\[SWS\\_SM\\_00209\]](#page-26-1) [\[SWS\\_SM\\_00211\]](#page-29-1) [\[SWS\\_SM\\_00212\]](#page-29-2) [\[SWS\\_SM\\_00213\]](#page-27-3) [\[SWS\\_SM\\_91010\]](#page-94-2) [\[SWS\\_SM\\_91016\]](#page-83-3) [\[SWS\\_SM\\_91017\]](#page-83-2) [\[SWS\\_SM\\_91018\]](#page-80-3) [\[SWS\\_SM\\_91019\]](#page-80-4) [\[SWS\\_SM\\_91020\]](#page-81-2) [\[SWS\\_SM\\_91021\]](#page-88-2) [\[SWS\\_SM\\_91022\]](#page-88-3) [\[SWS\\_SM\\_91023\]](#page-81-3) [\[SWS\\_SM\\_91024\]](#page-91-2) [\[SWS\\_SM\\_91025\]](#page-91-3) [\[SWS\\_SM\\_91026\]](#page-82-2) [\[SWS\\_SM\\_91027\]](#page-82-3) [\[SWS\\_SM\\_91028\]](#page-89-0) [\[SWS\\_SM\\_91100\]](#page-84-0) [\[SWS\\_SM\\_91101\]](#page-84-1) [\[SWS\\_SM\\_91102\]](#page-85-0) [\[SWS\\_SM\\_91103\]](#page-85-1) [\[SWS\\_SM\\_91104\]](#page-86-0) [\[SWS\\_SM\\_91105\]](#page-86-1) [\[SWS\\_SM\\_91106\]](#page-84-2) [\[SWS\\_SM\\_91107\]](#page-88-4) [\[SWS\\_SM\\_91108\]](#page-91-4) [\[SWS\\_SM\\_91109\]](#page-89-1)

[\[SWS\\_SM\\_00600\]](#page-35-0) [\[SWS\\_SM\\_00601\]](#page-41-0) [\[SWS\\_SM\\_00602\]](#page-42-0) [\[SWS\\_SM\\_00603\]](#page-42-1) [\[SWS\\_SM\\_00604\]](#page-42-2) [\[SWS\\_SM\\_00605\]](#page-42-3) [\[SWS\\_SM\\_00606\]](#page-43-0) [\[SWS\\_SM\\_00607\]](#page-43-1) [\[SWS\\_SM\\_00608\]](#page-46-0) [\[SWS\\_SM\\_00609\]](#page-46-1) [\[SWS\\_SM\\_00610\]](#page-46-2) [\[SWS\\_SM\\_00611\]](#page-46-3) [\[SWS\\_SM\\_00612\]](#page-50-0) [\[SWS\\_SM\\_00613\]](#page-50-1) [\[SWS\\_SM\\_00614\]](#page-52-0) [\[SWS\\_SM\\_00615\]](#page-52-1) [\[SWS\\_SM\\_00616\]](#page-57-0) [\[SWS\\_SM\\_00617\]](#page-57-1) [\[SWS\\_SM\\_00618\]](#page-36-1) [\[SWS\\_SM\\_00619\]](#page-36-2) [\[SWS\\_SM\\_00620\]](#page-44-0) [\[SWS\\_SM\\_00621\]](#page-44-1) [\[SWS\\_SM\\_00622\]](#page-50-2) [\[SWS\\_SM\\_00623\]](#page-50-3) [\[SWS\\_SM\\_00624\]](#page-54-1) [\[SWS\\_SM\\_00625\]](#page-55-0) [\[SWS\\_SM\\_00626\]](#page-55-1) [\[SWS\\_SM\\_00627\]](#page-64-0) [\[SWS\\_SM\\_00628\]](#page-67-0) [\[SWS\\_SM\\_00629\]](#page-60-0) [\[SWS\\_SM\\_00630\]](#page-61-0) [\[SWS\\_SM\\_00631\]](#page-61-1) [\[SWS\\_SM\\_00633\]](#page-64-1) [\[SWS\\_SM\\_00634\]](#page-65-0) [\[SWS\\_SM\\_00635\]](#page-65-1) [\[SWS\\_SM\\_00636\]](#page-65-2) [\[SWS\\_SM\\_00638\]](#page-66-0) [\[SWS\\_SM\\_00639\]](#page-67-1) [\[SWS\\_SM\\_00640\]](#page-67-2) [\[SWS\\_SM\\_00642\]](#page-70-0) [\[SWS\\_SM\\_00643\]](#page-70-1) [\[SWS\\_SM\\_00644\]](#page-70-2) [\[SWS\\_SM\\_00645\]](#page-70-3) [\[SWS\\_SM\\_00646\]](#page-76-0) [\[SWS\\_SM\\_00647\]](#page-76-1) [\[SWS\\_SM\\_00648\]](#page-37-0) [\[SWS\\_SM\\_00649\]](#page-64-2) [\[SWS\\_SM\\_00650\]](#page-43-2) [\[SWS\\_SM\\_00651\]](#page-52-2) [\[SWS\\_SM\\_00654\]](#page-62-0) [\[SWS\\_SM\\_00655\]](#page-63-0) [\[SWS\\_SM\\_00656\]](#page-76-2) [\[SWS\\_SM\\_00657\]](#page-72-0) [\[SWS\\_SM\\_00658\]](#page-71-0) [\[SWS\\_SM\\_00659\]](#page-61-2) [\[SWS\\_SM\\_00660\]](#page-76-3) [\[SWS\\_SM\\_00661\]](#page-71-1) [\[SWS\\_SM\\_00662\]](#page-74-0) [\[SWS\\_SM\\_00663\]](#page-74-1) [\[SWS\\_SM\\_00664\]](#page-63-1)

[\[SWS\\_SM\\_00665\]](#page-35-1)

[\[SWS\\_SM\\_00620\]](#page-44-0) [\[SWS\\_SM\\_00621\]](#page-44-1) [\[SWS\\_SM\\_00625\]](#page-55-0) [\[SWS\\_SM\\_00626\]](#page-55-1)

[\[SWS\\_SM\\_91109\]](#page-89-1)

4

**Requirement Description Satisfied by**

standardized interfaces.

<span id="page-17-0"></span>**[RS\_SM\_00005]** State Management internal states. [\[SWS\\_SM\\_00203\]](#page-25-1) [\[SWS\\_SM\\_00210\]](#page-26-0)

<span id="page-17-1"></span>**[RS\_SM\_00004]** State Management shall provide

<span id="page-17-2"></span>**[RS\_SM\_00401]** State Management shall control

Applications depending on dynamic

5

18 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

communication paths .

[\[SWS\\_SM\\_00030\]](#page-24-1) [\[SWS\\_SM\\_00031\]](#page-25-2)

[\[SWS\\_SM\\_00666\]](#page-42-4)

4

**Table 6.1: Requirements Tracing**

19 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**Requirement Description Satisfied by**

<span id="page-18-0"></span>**[RS\_SM\_00601]** State Management shall coordinate recovery actions.

<span id="page-19-0"></span>**7 Functional specification**

loosely coupled depending on project needs.

faces of [Execution Management](#page-9-8).

[Management](#page-9-6)s [NetworkHandle](#page-8-1).

ing the start of [Adaptive Applications](#page-9-3).

[tion Group State](#page-9-4) or [Machine State](#page-9-13).

<span id="page-19-1"></span>**7.1 State Management Responsibilities**

sitions by requesting them from [Execution Management](#page-9-8).

acts with [State Management](#page-9-0)

vice versa.

[Function Group State](#page-9-4).

with.

[State Management](#page-9-0) is a functional cluster contained in the [Adaptive Platform](#page-9-1) [Services](#page-9-1). [State Management](#page-9-0) is responsible for handling of incoming events, prioritization of these events/requests setting the corresponding internal States. [State](#page-9-0) [Management](#page-9-0) may consist of one or more state machines, which might be more or less

Additionally the [State Management](#page-9-0) takes care of not shutting down the system as long as an update session is active as part of [State Managements](#page-9-0) internal State.

In dependency of the current internal States, [State Management](#page-9-0) might decide to request [Function Groups](#page-9-5) or [Machine State](#page-9-13) to enter specific state by using inter-

[State Management](#page-9-0) is responsible for en- and disabling (partial) networks by means of [Network Management](#page-9-6). [State Management](#page-9-0) can influence [Network Manage](#page-9-6)[ment](#page-9-6)'s [NetworkHandle](#page-8-1) in dependency of [Function Groups](#page-9-5) states and - vice versa - can set [Function Groups](#page-9-5) to a defined state depending on the value of [Network](#page-9-6)

This chapter describes the functional behavior of [State Management](#page-9-0) and the relation to other [AUTOSAR Adaptive Platform](#page-9-2) Applications [State Management](#page-9-0) interacts

• Section [7.1](#page-19-1) covers the core [State Management](#page-9-0) run-time responsibilities includ-

• Section [7.3](#page-25-0) describes how [Update and Configuration Management](#page-9-14) inter-

• Section [7.4](#page-29-0) documents support provided by [Network Management](#page-9-6) to de- /activate (partial) networks in dependency of [Function Group States](#page-9-4) and

• Section [7.5](#page-30-0) describes how [Execution Management](#page-9-8) is used to change [Func-](#page-9-4)

[State Management](#page-9-0) is the functional cluster which is responsible for determining the current internal States, and for initiating [Function Group](#page-9-5) and [Machine State](#page-9-13) tran-

If an [State Managements](#page-9-0) internal State change is triggered then [Execution Man](#page-9-8)[agement](#page-9-8) may be requested to set [Function Groups](#page-9-5) or [Machine State](#page-9-13) into new

20 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

The state change request for [Function Groups](#page-9-5) can be issued by several entities,

recovery, e.g. to activate fallback Functionality.

ters to and reacts on changes of them.

[StateMachine](#page-8-2) approach.

[Management](#page-9-7).

<span id="page-20-0"></span>**7.1.1 Machine State**

[agements](#page-9-0) internal States.

about its current internal States

• Machine State see Section [7.1.1](#page-20-0)

• [Function Group State](#page-9-4) see Section [7.1.2](#page-22-0)

• [NetworkHandle](#page-8-1) state see Section [7.4](#page-29-0)

[Management](#page-9-15).

• [Platform Health Management](#page-9-7) reports supervision errors that trigger error

• [Update and Configuration Management](#page-9-14) to switch the system into states where software or configuration can be updated and updates can be verified.

• [Network Management](#page-9-6) to coordinate required functionality and network state. This is no active request by [Network Management](#page-9-6). [Network Management](#page-9-6) provides several sets of [NetworkHandles](#page-8-1), where [State Management](#page-9-0) regis-

The final decision if any effect is performed is taken by [State Managements](#page-9-0) internal logic based on project-specific requirements or based on configuration in case of using

[Adaptive Applications](#page-9-3) may provide their own property or event via an ara com interface, where the [State Management](#page-9-0) is subscribing to, to trigger [State Manage](#page-9-0)[ment](#page-9-0) internal events. Since [State Management](#page-9-0) functionality is critical, access from other [Adaptive Applications](#page-9-3) must be secured, e.g. by [Identity and Access](#page-9-15)

• [State Management](#page-9-0) shall be monitored and supervised by [Platform Health](#page-9-7)

• [State Management](#page-9-0) provides ara::com fields as interface to provide information

A [Machine State](#page-9-13) is a specific type of [Function Group State](#page-9-4) (see Section [7.1.2\)](#page-22-0). [Machine States](#page-9-13) and all other [Function Group States](#page-9-4) are determined and requested by the [State Management](#page-9-0) functional cluster, see Section [7.1.3.](#page-23-0) The set of active States is significantly influenced by vehiclewide events and modes which are evaluated into [State Managements](#page-9-0) internal States. A [Machine State](#page-9-13) is a specific type of [Function Group State](#page-9-4) (see Section [7.1.2\)](#page-22-0). [Machine States](#page-9-13) and all other [Function Group States](#page-9-4) are determined and requested by the [State Man](#page-9-0)[agement](#page-9-0) functional cluster, see Section [7.1.3.](#page-23-0) The set of active States is significantly influenced by vehiclewide events and modes which are evaluated into [State Man-](#page-9-0)

21 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[State Management](#page-9-0) is responsible for handling the following states:

such as:

The [Function Group States](#page-9-4), including the [Machine State](#page-9-13), define the current set of running [Modelled Processes](#page-9-16). Each [Adaptive Application](#page-9-3) can declare in its [Execution Manifests](#page-9-17) in which [Function Group States](#page-9-4) its [Modelled](#page-9-16)

The start-up sequence from initial state Startup to the point where [State Manage](#page-9-0)[ment](#page-9-0), requests the initial running machine state Driving is illustrated in Figure [7.1](#page-21-0) as an example Driving [Function Group State](#page-9-4) is no mandatory [Function Group](#page-9-4)

<span id="page-21-0"></span>**Figure 7.1: Start-up Sequence – from Startup to initial running state Driving**

An arbitrary state change sequence to machine state StateXYZ is illustrated in Figure [7.2.](#page-22-1) Here, on receipt of the state change request, [Execution Management](#page-9-8) terminates running [Modelled Processes](#page-9-16) and then starts [Modelled Processes](#page-9-16) active

22 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

in the new state before confirming the state change to [State Management](#page-9-0).

[Processes](#page-9-16) have to be running.

[State](#page-9-4).

<span id="page-22-1"></span>**Figure 7.2: State Change Sequence – Transition to machine state StateXYZ**

If more than one group of functionally coherent [Adaptive Applications](#page-9-3) is installed on the same machine, the [Machine State](#page-9-13) mechanism is not flexible enough to control these functional clusters individually, in particular if they have to be started and terminated with interleaving lifecycles. Many different [Machine States](#page-9-13) would be required in this case to cover all possible combinations of active functional clusters.

To support this use case, additional [Function Groups](#page-9-5) and [Function Group](#page-9-4) [States](#page-9-4) can be configured. Other use cases where starting and terminating individual

In general, [Machine States](#page-9-13) are used to control [Machine](#page-9-11) lifecycle (startup/shutdown/restart) and [Modelled Processes](#page-9-16) of platform level Applications while other [Function Group States](#page-9-4) individually control [Modelled Processes](#page-9-16) which belong

[Modelled Processes](#page-9-16) reference in their [Execution Manifest](#page-9-17) the states in which they want to be executed. A state can be any [Function Group State](#page-9-4), including a [Machine State](#page-9-13). For details see [\[13\]](#page-10-14), especially "Mode-dependent Startup Configu-

The arbitrary state change sequence as shown in Figure [7.2](#page-22-1) applies to state changes of any [Function Group](#page-9-5) - just replace "MachineState" by the name of the [Function](#page-9-5) [Group](#page-9-5). On receipt of the state change request, [Execution Management](#page-9-8) terminates not longer needed [Modelled Processes](#page-9-16) and then starts [Modelled Processes](#page-9-16)

23 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

groups of [Modelled Processes](#page-9-16) might be necessary including error recovery.

to groups of functionally coherent user level [Adaptive Applications](#page-9-3).

ration" chapter and "Function Groups" chapter.

<span id="page-22-0"></span>**7.1.2 Function Group State**

active in the new [Function Group State](#page-9-4) before confirming the state change to

From the point of view of [Execution Management](#page-9-8), [Function Groups](#page-9-5) are independent entities that doesn't influence each other. However from the point of view of [State Management](#page-9-0) this may not always be the true. Let's consider a simple use case of [Machine](#page-9-11) shutdown. From the point of view of [Execution Management](#page-9-8) [State Management](#page-9-0) (at some point in time) will request a [Machine State](#page-9-13) transition to Shutdown state. One of the [Modelled Processes](#page-9-16) configured to run in that particular state, will initiate OS / HW shutdown and the [Machine](#page-9-11) will power off. However from the point of view of [State Management](#page-9-0) you will need to asses, if it's valid to request a [Machine State](#page-9-13) transition to Shutdown state. Even if the assessment was positive and the [Machine](#page-9-11) can be powered off, project specific requirements may mandate to switch all available [Function Groups](#page-9-5) to Off state before we start power off sequence. For this reason we are considering existence of dependencies between [Function Groups](#page-9-5). Please note that currently those dependencies are implementation specific and configurable by integrator (i.e. all [Function Groups](#page-9-5) are

[State Management](#page-9-0) is the functional cluster which is responsible for determining the current set of active [Function Group States](#page-9-4), including the [Machine State](#page-9-13), and for initiating State transitions by requesting them from [Execution Management](#page-9-8). [Execution Management](#page-9-8) performs the State transitions and controls the actual set

[State Management](#page-9-0) is the central point where new [Function Group States](#page-9-4) can be requested and where the requests are arbitrated, including coordination of contradicting requests from different sources. Additional data and events might need to be

[State Management](#page-9-0) functionality is highly project specific, and AUTOSAR decided against specifying functionality like the Classic Platform BswM for the Adaptive Platform. It is planned to only specify a set of basic service interfaces, and to encapsulate the actual arbitration logic into project specific code (e.g. a library), which can be plugged into the [State Management](#page-9-0) framework and has standardized interfaces between framework and arbitration logic, so the code can be reused on different plat-

The arbitration logic code might be individually developed or (partly) generated, based

• Only the interfaces are defined. As [State Management](#page-9-0) functionality is highly project specific, the actual project specific arbitration logic code could be encapsulated within e.g. a library, which can be plugged into the [State Management](#page-9-0)

24 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

There are currently two architectural approaches within [State Management](#page-9-0):

of running [Modelled Processes](#page-9-16), depending on the current States.

[State Management](#page-9-0).

independent unless integrator change this).

<span id="page-23-0"></span>**7.1.3 State Management Architecture**

on standardized configuration parameters.

considered for arbitration.

forms.

framework, thus it has standardized interfaces between framework and arbitration

The arbitration logic code might be individually developed or (partly) generated,

• Additionally a [StateMachine](#page-8-2) approach is defined, thus project specific arbitration logic code can be implemented in [SMControlApplication](#page-8-8), which will request configured transitions. [SMControlApplication](#page-8-8) does not have to care about concrete [Function Group States](#page-9-4), related [NmNetworkHandle](#page-99-0) set-

An overview of the interaction of [State Management](#page-9-0) with [AUTOSAR Adaptive](#page-9-2)

[Platform Health Management](#page-9-7) is responsible for monitoring supervised entities via local supervision(s). Failures in local supervision(s) will be accumulated in a global supervision. The scope of a global supervision is a single [Function Group](#page-9-5) (or a part of it). For details see SWS-PlatformHealthManagement [\[6\]](#page-10-7). As soon as a global supervision enters the stopped state, [Platform Health Management](#page-9-7) will notify [State Management](#page-9-0) via C++ API provided by Platform Health Manager. C++ interface is provided as a class with virtual functions, which have to be implemented by

When [State Management](#page-9-0) receives notification from [Platform Health Manage](#page-9-7)[ment](#page-9-7) it can evaluate the information from the notification and initiate the project-specific actions to recover from the failure (e.g. request [Execution Management](#page-9-8) to switch a [Function Group](#page-9-5) to another [Function Group State](#page-9-4), request [Execution Man](#page-9-8)[agement](#page-9-8) for a restart of the Machine, ...). Via the response value to RecoveryHandler() [State Management](#page-9-0) can indicate to [Platform Health Management](#page-9-7) whether the recovery can be handled in a controlled manner or it can request [Platform Health](#page-9-7)

d[State Management](#page-9-0) shall return kSMCanNotHandleRecovery when the parameters

When [State Management](#page-9-0) performs project-specific recovery actions it might happen, that due to the performed recovery actions a new issue is reported by [Platform](#page-9-7)

25 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

provided in RecoveryHandler() are invalid (e.g. unknown FunctionGroup).c

logic, so the code can be reused on different platforms.

<span id="page-24-0"></span>**7.2 Interaction with Platform Health Management**

[Management](#page-9-7) to fire a watchdog reaction as a last resort.

<span id="page-24-1"></span>**[SWS\_SM\_00030] RecoveryHandler can not be handled**

[Health Management](#page-9-7). This is called "nested recovery".

*Upstream requirements:* [RS\\_SM\\_00601](#page-18-0)

based on standardized configuration parameters.

tings and recovery actions.

[Platforms](#page-9-2) is shown in Figure [5.](#page-13-0)

[State Management](#page-9-0).

<span id="page-25-2"></span>**[SWS\_SM\_00031] Nested recovery handling**

dIn case of a nested recovery [State Management](#page-9-0) shall return from all RecoveryHandler() calls only when the latest recovery action issued by the last RecoveryHandler()

Note: If it is a "nested recovery" is very project specific and therefore an implementation

Note: [Platform Health Management](#page-9-7) monitors the return of the RecoverHandler() with a configurable timeout. If [State Management](#page-9-0) gives no response to RecoveryHandler() [Platform Health Management](#page-9-7) will do its own countermeasures by

If [State Management](#page-9-0) is used in Safety Critical Platform, then it is suggested to use Alive/Logical/Deadline supervision(s) and report their checkpoints appropriately

How issue notification from [Platform Health Management](#page-9-7) towards [State Man](#page-9-0)[agement](#page-9-0) is handled when using [StateMachine](#page-8-2) approach is shown in section [7.6.5.](#page-40-0)

[Update and Configuration Management](#page-9-14) is responsible for installing, removing or updating [Software Clusters](#page-9-18) as smallest updatable entity. To enable [Update](#page-9-14) [and Configuration Management](#page-9-14) to fulfill its functionality [State Management](#page-9-0) offers a service interface (see Section [9.2.1\)](#page-83-1) to be used by [Update and Config-](#page-9-14)

Please note that system integrator has to limit usage of this interface to [Update and](#page-9-14) [Configuration Management](#page-9-14) by configuring [Identity and Access Manage-](#page-9-15)

In a first step [Update and Configuration Management](#page-9-14) will ask [State Man](#page-9-0)[agement](#page-9-0) if it is allowed to perform an update. The decision will depend on current state of the machine (or whole vehicle) and has to be done in a project specific way.

d[State Management](#page-9-0) shall provide the service interface [UpdateRequest](#page-83-4) to [Update](#page-9-14) [and Configuration Management](#page-9-14) with the method call [RequestUpdateSession](#page-85-2)

26 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-25-0"></span>**7.3 Interaction with Update and Configuration Management**

detail. For [StateMachine](#page-8-2) approach this detail is explained in chapter [7.6.5.](#page-40-0)

wrongly triggering or stop triggering the serviced watchdog.

*Upstream requirements:* [RS\\_SM\\_00601](#page-18-0)

to [Platform Health Management](#page-9-7).

<span id="page-25-1"></span>**[SWS\_SM\_00203] Start update session**

to check if an update can be performed.c

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

[uration Management](#page-9-14).

[ment](#page-9-15).

call is finished without any issue.c

<span id="page-26-0"></span>**[SWS\_SM\_00210] Active update session**

update session".c

[cation](#page-8-8).

date Sessionc

the AUTOSAR.

time shall be not allowed.

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

<span id="page-26-1"></span>**[SWS\_SM\_00209] Preventing multiple update sessions**

*Upstream requirements:* [RS\\_SM\\_00004](#page-17-1)

[agement](#page-9-0) prevents system from shutting down.

dThe period between accepting an update session [\[SWS\\_SM\\_00631\]](#page-61-1) and ending an update session [\[SWS\\_SM\\_00646\]](#page-76-0) is considered by [State Management](#page-9-0) as "active

As soon as [State Management](#page-9-0) allows updating, it is necessary that [State Man](#page-9-0)[agement](#page-9-0) denies any further request for a new update session. To assure a higher consistency in the [AUTOSAR Adaptive Platform](#page-9-2), multiple update sessions at a

For the [StateMachine](#page-8-2) approach a separate interface [UpdateAllowed](#page-91-1) is provided to check if an update is allowed or not. This interface was introduced, because the limited logic of the [StateMachine](#page-8-2) is not able to decide if an update is allowed. Therefore this decision is delegated to a customer specific application e.g. [SMControlAppli-](#page-8-8)

d[RequestUpdateSession](#page-85-2) shall return [kNotAllowedMultipleUpdateSessions](#page-94-3) in case the method [RequestUpdateSession](#page-85-2) is called during an already active Up-

As soon as [State Management](#page-9-0) allows updating, it is necessary that [State Man-](#page-9-0)

However AUTOSAR fully recognizes that there could be valid reasons to restart/shutdown machine even during an active update session (e.g. low voltage, high temperature,...). For that reasons AUTOSAR does not prevent [State Management](#page-9-0) from restarting/shutting down machine, but advises that such a decision should be carefully evaluated before being executed. Please note that AUTOSAR also recognizes that projects could have an arbitrary timeout restriction on the duration of the update session. This could be done for practical reasons and is allowed from the perspective of

Additionally [State Management](#page-9-0) has to persist the information about an ongoing update session, thus, after a machine restart (independently if restart was expected or not), [Update and Configuration Management](#page-9-14) can continue to update. To continue the update in a consistent way it will be needed that only a few [Function](#page-9-5) [Groups](#page-9-5) will be set to a meaningful [Function Group State](#page-9-4) (project specific). At least [Update and Configuration Management](#page-9-14) has to be in a running state.

27 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-27-1"></span>**[SWS\_SM\_00204] Persist session status**

can be read out after any kind of [Machine](#page-9-11) reset.c

<span id="page-27-3"></span>**[SWS\_SM\_00213] UpdateRequest method call rejection**

d[State Management](#page-9-0) shall persist information about ongoing update session, thus it

dA call to [PrepareUpdate](#page-85-3), [VerifyUpdate](#page-86-2), [PrepareRollback](#page-86-3) or [StopUpdate-](#page-84-3)[Session](#page-84-3) shall return [kOperationRejected](#page-94-4) if invoked outside an active update ses-

Please note that [RequestUpdateSession](#page-85-2) is not in the list of the rejected method calls ([\[SWS\\_SM\\_00213\]](#page-27-3)), because it is the call which starts the active update session.

In some cases it is needed that [Update and Configuration Management](#page-9-14) issues a reset of the [Machine](#page-9-11) (expected reset), e.g. when [Functional Clusters](#page-9-19) like [State Management](#page-9-0), [Platform Health Management](#page-9-7) or [Execution Manage](#page-9-8)[ment](#page-9-8) are affected by the update. This has to be supported by [State Management](#page-9-0). At least this might be simply implemented by requesting [Machine State](#page-9-13) restart from

d[State Management](#page-9-0) shall implement the service interface [UpdateRequest](#page-83-4) to [Up](#page-9-14)[date and Configuration Management](#page-9-14) with the method call [ResetMachine](#page-84-4) to

[Update and Configuration Management](#page-9-14) has to inform [State Management](#page-9-0) when no more operations for the update have to be done, thus [State Management](#page-9-0) can clear now the information about an ongoing update and can continue its regular job. Please note, that all [State Management](#page-9-0) activities after the [StopUpdateSession](#page-84-3) is requested are fully project specific, like setting the impacted [Function Groups](#page-9-5) into

d[State Management](#page-9-0) shall provide the service interface [UpdateRequest](#page-83-4) to [Up](#page-9-14)[date and Configuration Management](#page-9-14) with the method call [StopUpdateSes](#page-84-3)[sion](#page-84-3) thus it can inform [State Management](#page-9-0) that the update session is finished.c

28 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Upstream requirements:* [RS\\_SM\\_00004](#page-17-1)

*Upstream requirements:* [RS\\_SM\\_00004](#page-17-1)

[Execution Management](#page-9-8).

request a [Machine](#page-9-11) reset.c

<span id="page-27-0"></span>**[SWS\_SM\_00202] Reset Execution** *Upstream requirements:* [RS\\_SM\\_00004](#page-17-1)

a meaningful [Function Group State](#page-9-4).

<span id="page-27-2"></span>**[SWS\_SM\_00205] Stop update session** *Upstream requirements:* [RS\\_SM\\_00004](#page-17-1)

sion.c

During the update there will be up to three different steps, depending if a [Software](#page-9-18) [Cluster](#page-9-18) is installed, removed or updated. If and when the steps are done depends additionally on the success or fail of the previous steps. To support [Update and Con](#page-9-14)[figuration Management](#page-9-14) to request these steps [State Management](#page-9-0) provides

d[State Management](#page-9-0) shall provide the service interface [UpdateRequest](#page-83-4) to [Update](#page-9-14) [and Configuration Management](#page-9-14) with the method call [PrepareUpdate](#page-85-3) thus it can request [State Management](#page-9-0) to perform a preparation of the given [Function](#page-9-5)

d[State Management](#page-9-0) shall provide the service interface [UpdateRequest](#page-83-4) to [Update](#page-9-14) [and Configuration Management](#page-9-14) with the method call [VerifyUpdate](#page-86-2) thus it can request [State Management](#page-9-0) to perform a verification of the given [Function](#page-9-5)

d[State Management](#page-9-0) shall provide the service interface [UpdateRequest](#page-83-4) to [Update](#page-9-14) [and Configuration Management](#page-9-14) with the method call [PrepareRollback](#page-86-3) thus it can request [State Management](#page-9-0) to perform a preparation of the given [Function](#page-9-5)

For updating a [Software Cluster](#page-9-18) [Update and Configuration Management](#page-9-14) will call the method [PrepareUpdate](#page-85-3) (as part of the service interface [Up](#page-83-4)[dateRequest](#page-83-4)) in a first step. [State Management](#page-9-0) will at least set all the [Function](#page-9-5) [Groups](#page-9-5), given as parameter, to Off state. In next step [Update and Configura](#page-9-14)[tion Management](#page-9-14) will perform the real update (e.g. exchange executable, change manifests,...). As following step [Update and Configuration Management](#page-9-14) uses the [VerifyUpdate](#page-86-2) to request [State Management](#page-9-0) to perform a verification of the update. Therefore [State Management](#page-9-0) will at least set all the [Function Groups](#page-9-5), given as parameter, to Verify state. These request will be reported to [Update and](#page-9-14) [Configuration Management](#page-9-14) as failed when any of the [Function Groups](#page-9-5) could not be set to the requested [Function Group State](#page-9-4). A failure will also be reported when one of these functions is called, before [State Management](#page-9-0) granted the right

Once the [ResetMachine](#page-84-4) call is processed, the [Machine](#page-9-11) will be restarted. This means [Machine](#page-9-11) will go through a startup sequence and it will need to restore its

29 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

three different methods as part of the service interface [UpdateRequest](#page-83-4).

<span id="page-28-0"></span>**[SWS\_SM\_00206] prepare update** *Upstream requirements:* [RS\\_SM\\_00004](#page-17-1)

<span id="page-28-1"></span>**[SWS\_SM\_00207] prepare verify** *Upstream requirements:* [RS\\_SM\\_00004](#page-17-1)

<span id="page-28-2"></span>**[SWS\_SM\_00208] prepare rollback** *Upstream requirements:* [RS\\_SM\\_00004](#page-17-1)

[Groups](#page-9-5) to be rolled back.c

[Groups](#page-9-5) to be updated.c

[Groups](#page-9-5).c

to update.

own state. For [State Management](#page-9-0) this means a transition to the ContinueUpdate state for the [StateMachine](#page-8-2) of type [Controller](#page-9-9). However, the [Update and Con](#page-9-14)[figuration Management](#page-9-14) and the [State Management](#page-9-0) need to synchronize again. For this reason the result of the [ResetMachine](#page-84-4) request is connected to a notification mechanism, which can be traced by the [Update and Configuration Manage-](#page-9-14)

d[State Management](#page-9-0) shall provide the service interface [UpdateRequest](#page-83-4) to [Update](#page-9-14) [and Configuration Management](#page-9-14) with the field [ResetMachineNotifier](#page-84-5) thus it can trace the status from the [ResetMachine](#page-84-4) call during and after it is performed.c

When any of these steps fails, [Update and Configuration Management](#page-9-14) can decide to revert previous changes. Therefore [Update and Configuration Manage](#page-9-14)[ment](#page-9-14) uses [PrepareRollback](#page-86-3) function, where [State Management](#page-9-0) will at least set

For more detail about the update process see sequence diagrams and descriptions in

How interaction between [Update and Configuration Management](#page-9-14) and [State](#page-9-0) [Management](#page-9-0) is handled when using [StateMachine](#page-8-2) approach is shown in section

To be portable between different ECUs the [Adaptive Applications](#page-9-3) should not have the need to know which networks are needed to fulfill its functionality, because on different ECUs the networks could be configured differently. To control the availability of networks for several [Adaptive Applications](#page-9-3) [State Management](#page-9-0) interacts with

[Network Management](#page-9-6) provides multiple instances of NetworkHandles, where each

To fulfill the project-specific needs [StateMachine](#page-8-2) might set [NmNetworkHandle](#page-99-0)

30 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

states depending on [Function Group States](#page-9-4) and vice versa.

[ment](#page-9-14).

[\[10\]](#page-10-11).

[7.6.12.](#page-58-0)

<span id="page-29-1"></span>**[SWS\_SM\_00211] ResetMachine notification**

<span id="page-29-2"></span>**[SWS\_SM\_00212] Default value for ResetMachineNotifier**

all the [Function Groups](#page-9-5), given as parameter, to Off state.

<span id="page-29-0"></span>**7.4 Interaction with Network Management**

[Network Management](#page-9-6) via a C++ API.

represents a set of (partial) networks.

dThe default value for the field [ResetMachineNotifier](#page-84-5) shall be [kIdle](#page-82-4).c

*Upstream requirements:* [RS\\_SM\\_00004](#page-17-1)

*Upstream requirements:* [RS\\_SM\\_00004](#page-17-1)

How interaction between [Network Management](#page-9-6) and [State Management](#page-9-0) is handled when using [StateMachine](#page-8-2) approach is shown in section [7.6.10](#page-54-0) and in section

[Execution Management](#page-9-8) is used to execute the [Function Group State](#page-9-4) changes. The decision to change the state of [Machine State](#page-9-13) or the [Function](#page-9-4) [Group State](#page-9-4) of [Function Groups](#page-9-5) might come from inside of [State Manage](#page-9-0)[ment](#page-9-0) based on [State Management](#page-9-0) States (or other project specific requirements) or might be requested at [State Management](#page-9-0) from an external [Adaptive Appli-](#page-9-3)

An overview of the interaction of [State Management](#page-9-0), [Execution Management](#page-9-8)

<span id="page-30-2"></span>**Figure 7.3: Switching FunctionGroup State by "Trigger"**

d[State Management](#page-9-0) shall use StateClient API of [Execution Management](#page-9-8) to request a change in the [Function Group State](#page-9-4) of any [Function Group](#page-9-5) (including

31 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-30-0"></span>**7.5 Interaction with Execution Management**

and [Adaptive Applications](#page-9-3) is shown in Figure [7.3.](#page-30-2)

<span id="page-30-1"></span>**[SWS\_SM\_00400] Execution Management**

*Upstream requirements:* [RS\\_SM\\_00001](#page-16-1)

[Machine State](#page-9-13)).c

[7.6.5.](#page-40-0)

[cation](#page-9-3).

[Execution Management](#page-9-8) might not be able to carry out the requested [Function](#page-9-4) [Group State](#page-9-4) change due to several reasons (e.g. corrupted binary). [Execution](#page-9-8)

When [State Management](#page-9-0) gets kIntegrityOrAuthenticityCheckFailed as error to a [Function Group](#page-9-5) SetState request it is expected that every subsequent request for the same [Function Group State](#page-9-4) will fail with the same value. So any further action to solve this issue (e.g. update/fix application) is out of scope of [State Management](#page-9-0). Please note that this error indicates that the trusted platform has been compromised.

d[State Management](#page-9-0) shall evaluate the results of request to [Execution Manage](#page-9-8)[ment](#page-9-8). Based on the results [State Management](#page-9-0) may do project-specific actionsc

Depending on ExecErrc returned by [Execution Management](#page-9-8) during [Function](#page-9-4) [Group State](#page-9-4) transition, [State Management](#page-9-0) can perform variety of countermea-

• request another [Function Group State](#page-9-4) for the same [Function Group](#page-9-5) e.g.

• persist the error information (at least for current power cycle) to not request the [Function Group State](#page-9-4) again, when it is an unrecoverable error e.g. kMeta-

• trigger a system restart (e.g. report wrong supervision checkpoint to PHM, project specific) in case it is a generic unrecoverable error e.g. kGeneralError, kCommu-

Please note that these error reactions are only valid when [State Management](#page-9-0) is individually implemented. When [StateMachine](#page-8-2) approach is used, a change in the

Implementation hint: [State Management](#page-9-0) needs to take into account that supervision failures may be reported by [Platform Health Management](#page-9-7) before [Execu](#page-9-8)[tion Management](#page-9-8) has reported that a requested [Function Group State](#page-9-4) has

32 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

• request a [Function Group State](#page-9-4) for another [Function Group](#page-9-5)

[Management](#page-9-8) returns the result of the request.

<span id="page-31-0"></span>**[SWS\_SM\_00401] Execution Management Results**

sures which include but are not limited to following actions

ModelError, kIntegrityOrAuthenticityCheckFailed

StateMachine state should be configured as error reaction.

set current [Function Group](#page-9-5) to "Off" state

*Upstream requirements:* [RS\\_SM\\_00001](#page-16-1)

nicationError

been reached.

<span id="page-32-0"></span>**7.6 StateManagement StateMachine**

Introducing [StateMachines](#page-8-2) in the scope of [State Management](#page-9-0) will give the integrator the possibility to define which set of [Function Groups](#page-9-5) become active ([Func](#page-9-4)[tion Group State](#page-9-4) != "Off") under a certain condition. The integrator can define error reactions (violated supervisions, abnormal or unexpected termination) via configuration in the scope of a set of [Function Group States](#page-9-4), reflected by a [StateMa-](#page-8-3)

[StateMachines](#page-8-2) are comprised by set of [StateMachine States](#page-8-3). Each [StateMa](#page-8-2)[chine](#page-8-2) has to have at least five [StateMachine States](#page-8-3): The [Initial State](#page-8-9), Off, PrepareUpdate, VerifyUpdate and PrepareRollback. There probably will be a number of additional project-specific [StateMachine States](#page-8-3) (e.g. degraded States). Each State references an [ActionList](#page-8-4), which is comprised of a set of [ActionLis](#page-8-7)[tItems](#page-8-7). All [ActionListItems](#page-8-7) in an [ActionList](#page-8-4) are executed as soon as a [StateMachine State](#page-8-3) of a [StateMachine](#page-8-2) is entered. Currently available Types

• Request [Function Group State](#page-9-4), (represented by meta-class [StateMan-](#page-103-1)

• Start/Stop [StateMachine](#page-8-2), (represented by meta-class [StateManage-](#page-104-0)

• Sleep (represented by meta-class [StateManagementSleepActionItem](#page-104-1)) to

• SetNetworkHandle switches the provided NetworkHandle to the configured state(NoCom or FullCom, see [NmStateRequestEnum](#page-99-1)) (represented by meta-

A [StateMachine State](#page-8-3) change can be triggered by several different types of actors:

• An [Adaptive Application](#page-9-3) (called [SMControlApplication](#page-8-8)) can request [StateMachine State](#page-8-3) change through publicly available interface. Please note

• [Platform Health Management](#page-9-7) and [Execution Management](#page-9-8) can trigger

• [Network Management](#page-9-6) can trigger state change as a result of change in a

• [Update and Configuration Management](#page-9-14) can trigger state change tem-

33 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

• SYNC, (represented by meta-class [StateManagementSyncActionItem](#page-105-2))

[agementSetFunctionGroupStateActionItem](#page-103-1))

delay processing the next [ActionListItems](#page-8-7)

class [StateManagementNmActionItem](#page-103-2))

that IAM configuration may be applied here.

porary caused by processing an update.

state change as a result of an error.

[NmNetworkHandle](#page-99-0).

[mentStateMachineActionItem](#page-104-0))

<span id="page-32-1"></span>**7.6.1 StateMachine introduction**

[chine State](#page-8-3) of [State Management](#page-9-0).

for an [ActionListItem](#page-8-7) are:

if configured, the current [StateMachine State](#page-8-3) will be published on the dedicated

The following figure shows how [Platform Health Management](#page-9-7), [Execution](#page-9-8) [Management](#page-9-8), [Network Management](#page-9-6), [Update and Configuration Manage](#page-9-14)[ment](#page-9-14), [SMControlApplication](#page-8-8) and a [StateMachine](#page-8-2) as part of [State Manage-](#page-9-0)

**Figure 7.4: Interactions with StateMachine**

**[StateMachines](#page-8-2) are an optional element of [State Management](#page-9-0). However, the integrator can decide to implement [State Management](#page-9-0) fully by its own. This is**

As [State Management](#page-9-0) shall not contain any project-specific logic (under which condition a [StateMachine State](#page-8-3) is requested) it is assumed that a project-specific Process ([SMControlApplication](#page-8-8) ) exists. As [SMControlApplication](#page-8-8) and [StateMachine](#page-8-2) within [State Management](#page-9-0) instance belong together it would make

• The [Process](#page-9-20) is configured to run in the same [Function Group State](#page-9-4) like

34 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**achieved by keeping interfaces towards [State Management](#page-9-0) public.**

<span id="page-33-0"></span>**7.6.2 Controlling application for StateMachine States**

sense to instantiate them somehow together like follows:

the [Process](#page-9-20) which contains the [StateMachine](#page-8-2).

[StateMachineNotification](#page-89-2) interface.

[ment](#page-9-0) interact:

**Figure 7.5: SMControlApplication and StateManagement Process started together**

**Figure 7.6: SMControlApplication started in initial State of StateManagements StateMa-**

Even if it would make sense to start these [Processs](#page-9-20) as shown above, they could be part of different, decoupled [Function Group States](#page-9-4), depending on project needs.

[SMControlApplication](#page-8-8) is needed when arbitrary state changes could be requested as per [StateMachine](#page-8-2) configuration. If the only functionality provided by [StateMachine](#page-8-2) is the reaction to errors reported by [Platform Health Manage](#page-9-7)[ment](#page-9-7) and/or [Execution Management](#page-9-8), or reaction to changes in [NetworkHandles](#page-8-1),

35 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

• The [Process](#page-9-20) is configured to run in a [Function Group State](#page-9-4), as [Action-](#page-8-7)[ListItem](#page-8-7) in the [ActionList](#page-8-4) referenced by the [Initial State](#page-8-9) of the

[StateMachine](#page-8-2).

**chine**

then there is no need to have a [SMControlApplication](#page-8-8). In that case, [StateMa-](#page-8-2)

<span id="page-35-2"></span>**[SWS\_SM\_CONSTR\_00010] ActionItems in initial StateMachine State** dWhen there is no [SMControlApplication](#page-8-8) at least one [ActionListItem](#page-8-7) in the [Action-](#page-8-4)[List](#page-8-4), referencing the [Initial State](#page-8-9) of the [StateMachine](#page-8-2), shall reference a [Function Group State](#page-9-4) different than "Off" or a Start [StateMachine](#page-8-2) [Action-](#page-8-7)

The [SMControlApplication](#page-8-8), uses the RequestTransition method of [StateMa](#page-88-1)[chineService](#page-88-1)(modelled as meta-class [ServiceInterface](#page-100-0)) to request another [StateMachine State](#page-8-3). As not all transitions might be possible(project-specific) a mapping table ([TransitionRequestTable](#page-8-5)) is introduced which maps the input value provided by [SMControlApplication](#page-8-8) to [StateMachines](#page-8-2) next state, depend-

**Figure 7.7: TransitionRequestTable**

Please note that appendix A.10 of TPS Manifest Specification [\[13\]](#page-10-14) shows in detail how the [TransitionRequestTable](#page-8-5) and the [ErrorRecoveryTable](#page-8-6) can be build with

d[State Management](#page-9-0) shall provide the ara::com based service [StateMachineSer-](#page-88-1)

dIf configured [StateMachineNotification](#page-89-2) [State Management](#page-9-0) shall instantiate

36 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[chine](#page-8-2) should start intended functionality when it enters the [Initial State](#page-8-9).

[ListItem](#page-8-7).c

ing on current [StateMachine State](#page-8-3).

the available meta-class elements.

<span id="page-35-0"></span>**[SWS\_SM\_00600] StateMachineService interface** *Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

[vice](#page-88-1) for each instance of the [StateMachine](#page-8-2) configured.c

<span id="page-35-1"></span>**[SWS\_SM\_00665] StateMachineNotification service interface**

[StateMachineNotification](#page-89-2) interface for that [StateMachine](#page-8-2)c

Please note that the [StateMachineNotification](#page-89-2) service interface mostly interacts with [Adaptive Applications](#page-9-3). Therefore it may be possible, in a project specific context, that some [StateMachines](#page-8-2) are not relevant for the application layer, and therefore there is no need to force the creation and offering of their respective

dEach configured ara::com based service ([StateMachineService](#page-88-1), [StateMachi](#page-89-2)[neNotification](#page-89-2)) for the [StateMachine](#page-8-2) to be started shall be available (offered)

Please note that see [\[SWS\\_SM\\_00618\]](#page-36-1) allows the [SMControlApplication](#page-8-8) the possibility to request a new [StateMachine State](#page-8-3) transition immediately after the successful [StateMachine](#page-8-2) creation, even if the [StateMachine](#page-8-2) is processing the initial

dEach configured ara::com based service ([StateMachineService](#page-88-1), [StateMachi](#page-89-2)[neNotification](#page-89-2)) for a [StateMachine](#page-8-2) shall be no longer available (offered) at the

Even if it is possible to manage all [Function Groups](#page-9-5) within a single [StateMa](#page-8-2)[chine](#page-8-2), it makes sense to control [Function Group States](#page-9-4) of a sub-set of [Func](#page-9-5)[tion Groups](#page-9-5) in separate [StateMachine](#page-8-2) instances. This design decision is heavily project-specific and depends e.g. on the number of installed [Software Clus](#page-9-18)[ters](#page-9-18), amount of [Function Groups](#page-9-5) and their [Function Group States](#page-9-4). With an increasing number of these items and the needed combinations (project-specific), the number of states within a single [StateMachine](#page-8-2) might become very hard to manage. For this reason [State Management](#page-9-0) supports multiple [StateMachine](#page-8-2) instances: As soon as any [StateMachine](#page-8-2) is configured exactly one [StateMachine](#page-8-2) has to have the role of a [Controller](#page-9-9). All other - optionally - configured [StateMachines](#page-8-2) have to have the role of an [Agent](#page-9-10) see [StateManagementStateNotification](#page-105-0).[stateMa-](#page-105-1)

<span id="page-36-3"></span>**[SWS\_SM\_CONSTR\_00031] Existence of StateMachine of type Controller** dAs soon as any [StateMachine](#page-8-2) is configured in a [Machine](#page-9-11) exactly one [StateMachine](#page-8-2) has to have the role of a [Controller](#page-9-9), at the time when the creation of the manifest is

37 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

time when processing of [ActionListItem](#page-8-7) "StopStateMachine" is finished.c

when the [ActionListItem](#page-8-7) "StartStateMachine" is processed successfully.c

[StateMachineNotification](#page-89-2) service interfaces.

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

<span id="page-36-0"></span>**7.6.3 StateMachine design considerations**

[ActionList](#page-8-4).

[chine](#page-105-1).[category](#page-97-0).

finished.c

<span id="page-36-1"></span>**[SWS\_SM\_00618] StateMachine service interfaces - Offer**

<span id="page-36-2"></span>**[SWS\_SM\_00619] StateMachine service interfaces - StopOffer**

The [Controller](#page-9-9) is the [StateMachine](#page-8-2), which is automatically started, when [State](#page-9-0) [Management](#page-9-0) starts. It is in the responsibility of [Controller](#page-9-9) to manage the life-cyle

[StateMachine](#page-8-2) of type [Controller](#page-9-9) is responsible for starting [StateMachine](#page-8-2) instances of type ([Agent](#page-9-10)). Therefore the [StateMachine](#page-8-2) of type [Controller](#page-9-9) is the

dWhen [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) starts

As [Controller](#page-9-9) is managing the life-cycle of the [Machine](#page-9-11) it has to reference [Ma-](#page-9-13)

<span id="page-37-1"></span>**[SWS\_SM\_CONSTR\_00017] ActionListItem "Function Group State" in Action-Lists of StateMachine in the Controller** dAll [ActionLists](#page-8-4), referencing states of the [Controller](#page-9-9) [StateMachine](#page-8-2) shall contain [ActionListItem](#page-8-7) "Function Group

To be able to control life-cycle of the [Machine](#page-9-11) in a consistent way no other [StateMa](#page-8-2)[chine](#page-8-2) than the [Controller](#page-9-9) is able to manage states of MachineFG. This is covered

Please note that the shutdown/ restart of the [Machine](#page-9-11) is achieved by MachineFG Shutdown, respectively Restart state. Therefore it is recommended to configure states for the [Controller](#page-9-9), where the referencing [ActionList](#page-8-4) references MachineFG Shut-

38 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

by [\[SWS\\_SM\\_CONSTR\\_00017\]](#page-37-1) and [\[SWS\\_SM\\_CONSTR\\_00013\]](#page-40-1).

first [StateMachine](#page-8-2) which has to be started in [State Management](#page-9-0) Process.

of

• the whole [Machine](#page-9-11)

[chine State](#page-9-13) ("MachineFG").

State" for MachineFG.c

down or Restart state.

• [StateMachine](#page-8-2) [Agents](#page-9-10)(if configured)

<span id="page-37-0"></span>**[SWS\_SM\_00648] StateMachine of type Controller start**

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

it shall start [StateMachine](#page-8-2) of type [Controller](#page-9-9).c

**Figure 7.8: Example for Controller StateMachineStates with MachineFG**

To support update ability of [StateMachines](#page-8-2) it is needed, that the [Function](#page-9-5) [Groups](#page-9-5), which are provided in the update steps, do not interfere with [Function](#page-9-5) [Groups](#page-9-5), which are not affected by the update. As a [Software Cluster](#page-9-18) is the scope of an update, [Update and Configuration Management](#page-9-14) will provide the list of claimedFunctionGroups of the [Software Cluster](#page-9-18) to be updated. Therefore it is needed that [Agent](#page-9-10) do not manage [Function Groups](#page-9-5) which are claimed by

<span id="page-38-0"></span>**[SWS\_SM\_CONSTR\_00018] Limitations of managed FunctionGroups** [d](#page-8-2) [StateMachines](#page-8-2) in the role [Agent](#page-9-10) shall only manage [Function Groups](#page-9-5) from the

39 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

different [Software Clusters](#page-9-18).

same set of claimedFunctionGroups.c

**Figure 7.9: Agent - FunctionGroup relation**

Please note that a [Controller](#page-9-9) could manage [Function Groups](#page-9-5) which are claimed by different [Software Clusters](#page-9-18), but that feature is only recommended to be used

When a [StateMachine](#page-8-2) exits it shall leave the system in a consistent state. This means that no [Function Group](#page-9-5), which are under control of the [StateMachine](#page-8-2) should be in a state where no further influence on their state can be taken as error reaction. Therefore all controlled [Function Groups](#page-9-5) shall be in "Off" state thus they

<span id="page-39-1"></span>**[SWS\_SM\_CONSTR\_00024] Existence of StateMachine Off state** dEach configured [StateMachine](#page-8-2) of type [Agent](#page-9-10) shall have corresponding "Off" [StateMachine](#page-8-3)

<span id="page-39-2"></span>**[SWS\_SM\_CONSTR\_00011] ActionListItems allowed in the "Off" state of a StateMachine of type Agent** dIn the [ActionList](#page-8-4) referencing the "Off" State of a [StateMachine](#page-8-2) of type [Agent](#page-9-10), only the following [ActionListItems](#page-8-7) shall be al-

40 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[State](#page-8-3) configured, at the time when the creation of the manifest is finished.c

when no [Agents](#page-9-10) are configured.

do not cause any error.

• [Function Group](#page-9-5)::Off

• [NmNetworkHandle](#page-99-0)::NoCom

lowed:

<span id="page-39-0"></span>**7.6.4 StateMachine general conditions**

It is recommended that any [StateMachine State](#page-8-3) from the [StateMachine](#page-8-2) of type [Controller](#page-9-9) containing MachineFG::Shutdown or MachineFG::Restart should stop all [StateMachines](#page-8-2) of type [Agent](#page-9-10). By not doing so, the still running processes would

To keep a consistent [Function Group State](#page-9-4) it is needed, that no [Function](#page-9-5) [Group](#page-9-5) is controlled by different [StateMachines](#page-8-2), as it would not be clear which

**Figure 7.10: Function Group controlled by single StateMachine**

<span id="page-40-1"></span>**[SWS\_SM\_CONSTR\_00013] Function Group shall only be controlled by single StateMachine** dA [Function Group](#page-9-5) shall only be referenced by [ActionListItems](#page-8-7)

One of the important configuration abilities is to define which [StateMachine State](#page-8-3) shall be entered on which error. The reaction is the same, independent if the issue is reported by [Platform Health Management](#page-9-7) or [Execution Manage](#page-9-8)[ment](#page-9-8), as the issue causing [Process](#page-9-20) is the same. To achieve this, a mapping table, the [ErrorRecoveryTable](#page-8-6) is introduced, which maps the Execution-Error::EventexecutionError (modelled as [ProcessExecutionError](#page-100-1).[execution-](#page-100-2)

41 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

• SYNC

• Sleep

be abruptly terminated when host is shut down.

[StateMachine](#page-8-2) is finally responsible.

of exactly one [StateMachine](#page-8-2).c

<span id="page-40-0"></span>**7.6.5 StateMachine state changes**

[Error](#page-100-2)) to the required [StateMachine State](#page-8-3).

c

**Figure 7.11: ErrorRecoveryTable**

<span id="page-41-1"></span>**[SWS\_SM\_CONSTR\_00014] Handling of non-mapped ExecutionError** dEach [Er](#page-8-6)[rorRecoveryTable](#page-8-6) shall have exactly one entry configured with value ANY as the

The ANY entry will be used to change to the configured [StateMachine State](#page-8-3) when a not configured ExecutionError is reported by [Platform Health Management](#page-9-7) or

During an active update session, handling of the recovery actions (see [\[SWS\\_SM\\_00601\]](#page-41-0) and [\[SWS\\_SM\\_00664\]](#page-63-1)) should be treated differently, depending on whether the [StateMachine](#page-8-2) itself is "ImpactedByUpdate" [\[SWS\\_SM\\_00654\]](#page-62-0) or not. Otherwise errors occurred during or after methods called by the [Update and Con](#page-9-14)[figuration Management](#page-9-14) could result in [StateMachines](#page-8-2) transiting to recovery

<span id="page-41-0"></span>**[SWS\_SM\_00601] StateMachine error notification reaction of StateMachines not**

dWhen EventexecutionErrorEvent::ExecutionError is reported from [Platform](#page-9-7) [Health Management](#page-9-7) or from [Execution Management](#page-9-8) and the [StateMachine](#page-8-2)

• evaluate the next [StateMachine State](#page-8-3) configured for executionError from

• stop processing [ActionListItems](#page-8-7) from the [ActionList](#page-8-4) referencing the cur-

• switch to the next [StateMachine State](#page-8-3) immediately and start processing [ActionListItems](#page-8-7) from the [ActionList](#page-8-4) referencing this [StateMachine](#page-8-3)

42 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

To ensure that all errors are covered the following constraint is needed:

[StateMachine State](#page-8-3), which might not be the intended action.

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

is not "ImpactedByUpdate", [StateMachine](#page-8-2) shall

[ErrorRecoveryTable](#page-8-6)

rent [StateMachine State](#page-8-3)

• set internal flag that error recovery is ongoing

ExecutionErrorc

[Execution Management](#page-9-8).

**"ImpactedByUpdate"**

[State](#page-8-3)

c

<span id="page-42-4"></span>**[SWS\_SM\_00666] Nested recovery** *Upstream requirements:* [RS\\_SM\\_00601](#page-18-0)

"nested recovery" (see [\[SWS\\_SM\\_00031\]](#page-25-2)).c

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

due to error reaction, are successfully processed.c

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

further processing of the request.c

[plication](#page-8-8) there are more steps to consider:

**lowed transition**

request.c

**transition**

**ongoing**

of the request.c

dIn case that a new issue is reported by [Platform Health Management](#page-9-7) via RecoveryHandler() call and the issue has to be handled by a [StateMachine](#page-8-2) where internal flag ErrorRecoveryOngoing is set (see [\[SWS\\_SM\\_00601\]](#page-41-0)), this shall be considered as

dThe internal flag that error recovery is ongoing, shall be reset, when all [ActionLis](#page-8-7)[tItems](#page-8-7) of an [ActionList](#page-8-4) referencing a [StateMachine State](#page-8-3), which is requested

When a request to change a [StateMachine State](#page-8-3) is issued by a [SMControlAp-](#page-8-8)

<span id="page-42-1"></span>**[SWS\_SM\_00603] StateMachine service interface RequestTransition - not al-**

dThe [RequestTransition](#page-88-5) method shall return [kTransitionNotAllowed](#page-94-5) if the current state of the [StateMachine](#page-8-2) is not configured for the [TransitionRequest](#page-88-6) value in [TransitionRequestTable](#page-8-5) and shall cease any further processing of the

<span id="page-42-2"></span>**[SWS\_SM\_00604] StateMachine service interface RequestTransition - invalid**

dThe [RequestTransition](#page-88-5) method shall return [kInvalidValue](#page-94-6) if [Transition-](#page-88-6)[Request](#page-88-6) value is not configured in [TransitionRequestTable](#page-8-5) and shall cease any

<span id="page-42-3"></span>**[SWS\_SM\_00605] StateMachine service interface RequestTransition - recovery**

dThe [RequestTransition](#page-88-5) method shall return [kRecoveryTransitionOngoing](#page-94-7) if internal flag is set that error recovery is ongoing and shall cease any further processing

43 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-42-0"></span>**[SWS\_SM\_00602] StateMachine ErrorRecoveryOngoing flag reset**

<span id="page-43-0"></span>**[SWS\_SM\_00606] Canceling ongoing state transition of StateMachine**

dIf transition request was accepted, [RequestTransition](#page-88-5) method shall return [kOp](#page-94-8)[erationCanceled](#page-94-8) to previous [RequestTransition](#page-88-5) requests if any is still pending

• evaluate the next [StateMachine State](#page-8-3) configured for TransitionRequest value

• stop processing [ActionListItems](#page-8-7) from the [ActionList](#page-8-4) referencing the cur-

• switch to the next [StateMachine State](#page-8-3) immediately and start processing [ActionListItems](#page-8-7) from the [ActionList](#page-8-4) referencing this [StateMachine](#page-8-3)

<span id="page-43-2"></span>**[SWS\_SM\_00650] StateMachine service interface RequestTransition - transition**

dThe [RequestTransition](#page-88-5) method shall return [kTransitionFailed](#page-94-9), if an error

There is another source for [StateMachine State](#page-8-3) change requests: [Network](#page-9-6) [Management](#page-9-6) [NetworkHandle](#page-8-1) changes. As [NetworkHandles](#page-8-1) are modelled as Port-Prototypes, they can be used as input towards [TransitionRequestTable](#page-8-5). This means that a change in a [NetworkHandle](#page-8-1) from NoCom to FullCom (or vice versa) will trigger [StateMachine States](#page-8-3) when configured (and conditions are met). To make this work a mapping [NmInteractsWithSmMapping](#page-99-2) between [NmNetworkHandle](#page-99-0) and [StateManagementStateRequest](#page-105-3) (as "input" to the transition table) has to be

44 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

occurred during processing of [ActionListItems](#page-8-7) (see [\[SWS\\_SM\\_00607\]](#page-43-1)).c

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

<span id="page-43-1"></span>**[SWS\_SM\_00607] StateMachine transition execution**

dWhen [StateMachine](#page-8-2) receives a valid state change request it shall

and current state from [TransitionRequestTable](#page-8-5)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

rent [StateMachine State](#page-8-3)

for the [StateMachine](#page-8-2).c

[State](#page-8-3).

c

**failed**

configured.

**Figure 7.12: Extended transition request table**

dWhen [StateMachine](#page-8-2) receives a change of a [NetworkHandles](#page-8-1) to FullCom it shall

• evaluate the next [StateMachine State](#page-8-3) configured for TransitionRequest value

• stop processing [ActionListItems](#page-8-7) from the [ActionList](#page-8-4) referencing the cur-

• switch to the next [StateMachine State](#page-8-3) immediately and start processing [ActionListItems](#page-8-7) from the [ActionList](#page-8-4) referencing this [StateMachine](#page-8-3)

<span id="page-44-1"></span>**[SWS\_SM\_00621] StateMachine transition - NetworkHandle goes to NoCom**

dWhen [StateMachine](#page-8-2) receives a change of a [NetworkHandles](#page-8-1) to NoCom it shall

• evaluate the next [StateMachine State](#page-8-3) configured for TransitionRequest value

• stop processing [ActionListItems](#page-8-7) from the [ActionList](#page-8-4) referencing the cur-

• switch to the next [StateMachine State](#page-8-3) immediately and start processing [ActionListItems](#page-8-7) from the [ActionList](#page-8-4) referencing this [StateMachine](#page-8-3)

Please note that a change in a [NmNetworkHandle](#page-99-0) can cause state transitions to more than one [StateMachine](#page-8-2). [NmNetworkHandle](#page-99-0) could be seen as a kind of "remote

45 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-44-0"></span>**[SWS\_SM\_00620] StateMachine transition - NetworkHandle goes to FullCom**

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005,](#page-17-0) [RS\\_SM\\_00401](#page-17-2)

and current state from [TransitionRequestTable](#page-8-5)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005,](#page-17-0) [RS\\_SM\\_00401](#page-17-2)

and current state from [TransitionRequestTable](#page-8-5)

rent [StateMachine State](#page-8-3)

rent [StateMachine State](#page-8-3)

[State](#page-8-3).

[State](#page-8-3).

c

c

control", and for this reason a change in a [NmNetworkHandle](#page-99-0) could activate functionality in more than one [StateMachine](#page-8-2). E.g. switching on parking assistance could activate the rear camera and proximity sensor, which could be controlled by different

**Figure 7.13: Example of one NmNetworkHandle influencing multiple StateMachines**

[ActionLists](#page-8-4) are a collection of [ActionListItems](#page-8-7) and are referencing a [StateMachine State](#page-8-3). An [ActionList](#page-8-4), respectively its [ActionListItems](#page-8-7) are executed as soon as a [StateMachine State](#page-8-3) is entered. [ActionLists](#page-8-4) are repre-

46 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[StateMachines](#page-8-2).

<span id="page-45-0"></span>**7.6.6 StateMachine ActionLists**

<span id="page-45-1"></span>**7.6.7 StateMachine ActionListItems**

• Stop a [StateMachine](#page-8-2)

There are multiple kinds of [ActionListItems](#page-8-7):

• Requesting a [Function Group State](#page-9-4)

• Start a [StateMachine](#page-8-2) with optional parameter state

• SYNC to sync between different [ActionListItems](#page-8-7)

• Sleep to delay processing the next [ActionListItems](#page-8-7)

sented by meta-class [StateManagementActionList](#page-102-0).

• SetNetworkHandle switches the provided [NetworkHandle](#page-8-1) to the configured

dWhen a Function Group State [ActionListItem](#page-8-7) is found in the [ActionLists](#page-8-4), [StateMachine](#page-8-2) shall request the configured [Function Group State](#page-9-4) from [Exe-](#page-9-8)

To enable [State Management](#page-9-0) to build a [Function Group](#page-9-5) dependency the [Ac-](#page-8-7)

dThe [ActionListItems](#page-8-7) in the [ActionLists](#page-8-4) shall be processed in the order they

To fully support this kind of dependency a "SYNC" item is introduced, that waits till all

dWhen processing "SYNC" [ActionListItem](#page-8-7) on the list, [StateMachine](#page-8-2) shall wait until all previously processed [ActionListItems](#page-8-7) are finished before moving to the

d[ActionListItems](#page-8-7) shall be processed in parallel unless SYNC [ActionListItem](#page-8-7)

47 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

state (NoCom or FullCom)

[cution Management](#page-9-8).c

are configured.c

[ActionListItems](#page-8-7) since

• the last "SYNC" item

next item after "SYNC".c

is processed.c

have been successfully executed.

<span id="page-46-0"></span>**[SWS\_SM\_00608] ActionListItem - Function Group State**

[tionListItems](#page-8-7) shall be executed in the order they are configured.

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

<span id="page-46-1"></span>**[SWS\_SM\_00609] ActionList processing order** *Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

• the beginning of the [ActionList](#page-8-4)

<span id="page-46-2"></span>**[SWS\_SM\_00610] processing SYNC ActionListItem** *Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

<span id="page-46-3"></span>**[SWS\_SM\_00611] processing ActionListItem** *Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

**Figure 7.14: Parallel ActionListItem execution and SYNC**

Please note that parallel execution of the [ActionListItems](#page-8-7) is heavily dependent of

As - together with the "SYNC" [ActionListItem](#page-8-7) - [Function Group State](#page-9-4) dependencies can be realized, the referenced [Function Groups](#page-9-5) can be given in an

48 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

the implementation and the underlaying hardware and operating system

arbitrary order to fulfill the project-specific needs.

**Figure 7.15: Arbitrary order for ActionListItems**

To ensure that no [Function Group](#page-9-5) nor any [NmNetworkHandle](#page-99-0) is missed in any state, as it might lead to inconsistencies in the expected functionality, it is needed within a single [StateMachine](#page-8-2), that each [ActionList](#page-8-4) contains the same [Func](#page-9-5)[tion Groups](#page-9-5) and [NmNetworkHandle](#page-99-0)s, even if their state does not change from a

<span id="page-48-0"></span>**[SWS\_SM\_CONSTR\_00015] Completeness of controlled Function Groups** dEach [ActionList](#page-8-4) referencing different [StateMachine States](#page-8-3) of the same [StateMa-](#page-8-2)

49 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[chine](#page-8-2) shall reference the same set of [Function Groups](#page-9-5).c

[StateMachine State](#page-8-3) to another.

<span id="page-49-1"></span>**[SWS\_SM\_CONSTR\_00032] Completeness of controlled NmNetworkHandles** dEach [ActionList](#page-8-4) referencing different [StateMachine States](#page-8-3) of the same

**Figure 7.16: Completeness of controlled Function Groups**

The [ActionListItem](#page-8-7) approach offers the ability to start/stop [StateMachine](#page-8-2) in-

To reduce complexity in configuration there should be only one level of [StateMachine](#page-8-2) nesting. Therefore, only the [StateMachine](#page-8-2) with the role [Controller](#page-9-9) should be

50 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-49-0"></span>**7.6.8 Controlling multiple StateMachine Instances**

stances, as it might be needed in a project-specific environment.

used to Start/Stop other [StateMachine](#page-8-2) instances, called [Agents](#page-9-10).

[StateMachine](#page-8-2) shall reference the same set of [NmNetworkHandle](#page-99-0)s.c

<span id="page-50-5"></span>**[SWS\_SM\_CONSTR\_00019] Usage of ActionListItem "StartStateMachine" and "StopStateMachine"** dOnly the [StateMachine](#page-8-2) with the role [Controller](#page-9-9) shall use

<span id="page-50-4"></span>**[SWS\_SM\_CONSTR\_00016] Completeness of controlled StateMachines** dEach ActionList referencing a [StateMachine State](#page-8-3) of the same [StateMachine](#page-8-2) shall

<span id="page-50-0"></span>**[SWS\_SM\_00612] ActionListItem "Start StateMachine" without parameter,**

dWhen the [ActionListItem](#page-8-7) "Start StateMachine" is processed, the referenced [StateMachine](#page-8-2) shall be started. The [StateMachine](#page-8-2) shall transition to the config-

<span id="page-50-2"></span>**[SWS\_SM\_00622] ActionListItem "Start StateMachine" with parameter, StateMa-**

dWhen the [ActionListItem](#page-8-7) "Start StateMachine" is processed, the referenced [StateMachine](#page-8-2) shall be started. The [StateMachine](#page-8-2) shall transition to the state,

<span id="page-50-1"></span>**[SWS\_SM\_00613] ActionListItem "Start StateMachine" - without parameter,**

dWhen the [ActionListItem](#page-8-7) "Start StateMachine" is processed, and the referenced

<span id="page-50-3"></span>**[SWS\_SM\_00623] ActionListItem "Start StateMachine" - with parameter, StateMa-**

dWhen the [ActionListItem](#page-8-7) "Start StateMachine" is processed, and the referenced [StateMachine](#page-8-2) is already started, the [StateMachine](#page-8-2) shall transition to the state,

51 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[StateMachine](#page-8-2) is already started, this processing shall be skipped.c

the [ActionListItem](#page-8-7) "StartStateMachine" and "StopStateMachine".c

reference the same set of controlled [StateMachines](#page-8-2).c

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

**StateMachine is not running**

which is provided as parameter.c

**StateMachine is already running**

**chine is already running**

which is provided as parameter.c

ured initial state.c

**chine is not running**

**Figure 7.17: ActionListItem Start StateMachine** 52 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

Please note that all [ActionListItems](#page-8-7) of a requested [StateMachine State](#page-8-3) will always be executed, independently if the [StateMachine](#page-8-2) was already in the requested [StateMachine State](#page-8-3) directly before the request. This is valid for [\[SWS\\_SM\\_00623\]](#page-50-3), [\[SWS\\_SM\\_00620\]](#page-44-0), [\[SWS\\_SM\\_00621\]](#page-44-1), [\[SWS\\_SM\\_00601\]](#page-41-0) and

**Figure 7.18: StartStateMachine decision tree**

dWhen the [ActionListItem](#page-8-7) "Stop StateMachine" is processed, the [StateMachine](#page-8-2)

<span id="page-52-1"></span>**[SWS\_SM\_00615] ActionListItem "Stop StateMachine" processing - StateMa-**

dWhen the [ActionListItem](#page-8-7) "Stop StateMachine" is processed, and the [StateMa-](#page-8-2)

dWhen an [ActionListItem](#page-8-7) "Stop StateMachine" is processed (by [StateMachine](#page-8-2) of type [Controller](#page-9-9)) the given [StateMachine](#page-8-2) shall transition to the "Off" [StateMa-](#page-8-3)

53 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[chine](#page-8-2) with the provided ID is not running, this processing shall be skipped.c

<span id="page-52-2"></span>**[SWS\_SM\_00651] Processing StopStateMachine ActionListItem**

<span id="page-52-0"></span>**[SWS\_SM\_00614] ActionListItem "Stop StateMachine" processing**

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

with the provided ID shall be stopped.c

**chine is not running**

[chine State](#page-8-3).c

[\[SWS\\_SM\\_00607\]](#page-43-1).

**Figure 7.19: Processing ActionListItem StopStateMachine**

Please note, that only [StateMachines](#page-8-2) of type [Agent](#page-9-10) need an "Off" [StateMachine](#page-8-3) [State](#page-8-3). This is needed to ensure that, no processes or [NmNetworkHandle](#page-99-0)s are left "uncontrolled" when the [StateMachine](#page-8-2) is being stopped (see [\[SWS\\_SM\\_00614\]](#page-52-0)). A [StateMachine](#page-8-2) of type [Controller](#page-9-9) is representing life-cycle of a [Machine](#page-9-11). For this reason stopping a [StateMachine](#page-8-2) of type [Controller](#page-9-9) should consider usage of MachineFG Shutdown state. The name of [StateMachine State](#page-8-3) which is performing this task does not need to be standardized as the [State Management](#page-9-0) does not intent

To support timed actions of [StateMachine States](#page-8-3) e.g. to realize "afterrun use-

54 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

to shutdown [Machine](#page-9-11) on its own.

cases" the Sleep [ActionListItem](#page-8-7) was introduced.

<span id="page-53-0"></span>**7.6.9 ActionListItem Sleep**

<span id="page-54-1"></span>**[SWS\_SM\_00624] ActionListItem - Sleep**

<span id="page-54-0"></span>**7.6.10 ActionListItem SetNetworkHandle**

[mentNmActionItem](#page-103-2) has to be configured.

ured time.c

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

[StateMachine State](#page-8-3) change (depending on configuration).

dWhen a Sleep [ActionListItem](#page-8-7) is found in the [ActionLists](#page-8-4), [StateMachine](#page-8-2) shall delay processing next [ActionListItem](#page-8-7) on the [ActionLists](#page-8-4) for the config-

Please note that Sleep [ActionListItem](#page-8-7) will not "block" processing incoming triggers meanwhile. This means that a call to [RequestTransition](#page-88-5), an error Notification ([\[SWS\\_SM\\_00601\]](#page-41-0)) or a change in a [NmNetworkHandle](#page-99-0) ([\[SWS\\_SM\\_00620\]](#page-44-0) / [\[SWS\\_SM\\_00621\]](#page-44-1)) for the sleeping the [StateMachine State](#page-8-3) might cause a

**Figure 7.20: Example for an ActionList using ActionListItem Sleep**

To support switching of NetworkHandles within [StateMachine States](#page-8-3) the Set-NetworkHandle [ActionListItem](#page-8-7) was introduced. To make this work a mapping [SmInteractsWithNmMapping](#page-101-0) between [NmNetworkHandle](#page-99-0) and [StateManage-](#page-103-2)

55 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-55-0"></span>**[SWS\_SM\_00625] ActionListItem - SetNetworkHandle FullCom** *Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005,](#page-17-0) [RS\\_SM\\_00401](#page-17-2)

<span id="page-55-1"></span>**[SWS\_SM\_00626] ActionListItem - SetNetworkHandle NoCom** *Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005,](#page-17-0) [RS\\_SM\\_00401](#page-17-2)

FullCom.c

NoCom.c

[NmNetworkHandle](#page-99-0).

[tItems](#page-8-7) of exactly one [StateMachine](#page-8-2).c

dWhen a SetNetworkHandle [ActionListItem](#page-8-7) with parameter FullCom is found in the [ActionLists](#page-8-4), [StateMachine](#page-8-2) shall set the corresponding NetworkHandle to

dWhen a SetNetworkHandle [ActionListItem](#page-8-7) with parameter NoCom is found in the [ActionLists](#page-8-4), [StateMachine](#page-8-2) shall set the corresponding NetworkHandle to

**Figure 7.21: Afterrun example using the SetNetworkHandle in combination with Sleep**

Please note that only one [StateMachine](#page-8-2) should be able to request state changes to a specific [NmNetworkHandle](#page-99-0). Letting more than one [StateMachine](#page-8-2) control the same [NmNetworkHandle](#page-99-0) could bring non-predictable behavior to the state of the

<span id="page-55-2"></span>**[SWS\_SM\_CONSTR\_00025] NmNetworkHandle shall only be controlled by single StateMachine** dA [NmNetworkHandle](#page-99-0) shall only be referenced by [ActionLis-](#page-8-7)

56 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**Figure 7.22: StateMachine to NmNetworkHandle restriction**

As [State Management](#page-9-0) [StateMachine States](#page-8-3) reflect the current functionality of a [Machine](#page-9-11), which might be in the interest of several entities in the [Machine](#page-9-11) (e.g. Firewall, SystemHealthManagement, ...) it shall be possible to make the [StateMachine](#page-8-3) [States](#page-8-3) available to them. Therefore, it shall be possible to configure a [StateMachi](#page-89-2)[neNotification](#page-89-2) service interface (modelled as meta-class [ServiceInterface](#page-100-0))

57 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-56-0"></span>**7.6.11 StateMachine State notification**

for a [StateMachine](#page-8-2).

**Figure 7.23: Value of configured StateMachineNotification::CurrentState field**

dWhen a [StateMachineNotification](#page-89-2) interface is configured for the [StateMa](#page-8-2)[chine](#page-8-2) and a [StateMachine State](#page-8-3) transition has been started, the value of the

Please note that the value "inTransition" is set independently of the source ([Platform](#page-9-7) [Health Management](#page-9-7), [Execution Management](#page-9-8), [SMControlApplication](#page-8-8), ...) and is kept, even if another [StateMachine State](#page-8-3) transition, as reaction to an er-

dWhen a [StateMachineNotification](#page-89-2) interface is configured for the [StateMa](#page-8-2)[chine](#page-8-2)the value of the [CurrentState](#page-89-3) field shall be set to the current [StateMachine](#page-8-3) [State](#page-8-3) as soon as all [ActionListItems](#page-8-7) (in the [ActionList](#page-8-4) referencing the current [StateMachine State](#page-8-3)) have been executed and all results have been collected.c

58 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-57-1"></span>**[SWS\_SM\_00617] CurrentState value after StateMachine State transition**

<span id="page-57-0"></span>**[SWS\_SM\_00616] CurrentState value during StateMachine State transition**

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

[CurrentState](#page-89-3) field shall be set to "inTransition".c

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

ror notification, is performed.

<span id="page-58-1"></span>**[SWS\_SM\_CONSTR\_00026] Forbidden usage of "inTransition" as a StateMachine State** dAt the time when the creation of the manifest is finished, each configured

To support [Update and Configuration Management](#page-9-14) [\[10\]](#page-10-11) during [Machine](#page-9-11) update, [State Management](#page-9-0) provides [UpdateRequest](#page-83-4) interface. In general, update process can be roughly divided into five steps (when we look from [State Manage-](#page-9-0)

This section provides a closer look at how [Machine](#page-9-11) update is realized using

59 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-58-0"></span>**7.6.12 StateMachine support for Update and Configuration Management**

• Verification of the software after deployment on the [Machine](#page-9-11).

• Potential rollback of the software deployed to the [Machine](#page-9-11).

[StateMachine](#page-8-2) shall not define a State named "inTransition".c

[ment](#page-9-0) point of view):

[StateMachines](#page-8-2).

• Starting update session.

• Finishing update session.

• Preparing for update.

**Figure 7.24: Overview of update session within StateMachine approach (part 1 of 2)**

60 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**Figure 7.25: Overview of update session within StateMachine approach (part 2 of 2)**

The [Update and Configuration Management](#page-9-14) expects that a single logical entity will be responsible for [StateMachine](#page-8-2) during update session. For this reason it is needed to restrict who can instantiate [UpdateRequest](#page-83-4) interface and how many

<span id="page-60-1"></span>**[SWS\_SM\_CONSTR\_00020] Upper multiplicity of UpdateRequest interface** dIn the context of [Machine](#page-9-11) there shall be at most one instance of [UpdateRequest](#page-83-4) interface

<span id="page-60-0"></span>**[SWS\_SM\_00629] Only Process controlling StateMachine of type Controller can**

dOnly [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) shall be

[Machine](#page-9-11) update starts with [Update and Configuration Management](#page-9-14) calling [RequestUpdateSession](#page-85-2) method. The [Modelled Process](#page-9-16) controlling [StateMa](#page-8-2)[chine](#page-8-2) of type [Controller](#page-9-9) cannot decide on its own if the update can be started. This decision is delegated to [SMControlApplication](#page-8-8), where project specific logic [c](#page-91-1)an asses if update process can be started. [SMControlApplication](#page-8-8) has to set

61 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

instances are permitted per [Machine](#page-9-11).

**provide UpdateRequest interface**

at the time when the creation of the manifest is finished.c

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

able to instantiate [UpdateRequest](#page-83-4) interface.c

[UpdateAllowed](#page-91-1) accordingly. Please note that it is expected the feasibility of an update campaign should be assessed at the vehicle level and [Update and Configu](#page-9-14)[ration Management](#page-9-14) is not expected to call [RequestUpdateSession](#page-85-2) without upfront synchronization. However, update campaign may involve multiple [Machines](#page-9-11) and therefore take some time. During this time local circumstances may change and for

When [SMControlApplication](#page-8-8) does not allow update, [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) should refuse update request from [Up-](#page-9-14)

dWhen [UpdateAllowed](#page-91-1) is set to [kUpdateNotAllowed](#page-82-5), [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) shall return [kOperationRejected](#page-94-4) er-

If [SMControlApplication](#page-8-8) allow update session to start, [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) should return a positive response back

dWhen [UpdateAllowed](#page-91-1) is set to [kUpdateAllowed](#page-82-6), [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) shall return success from the [RequestUp-](#page-85-2)

<span id="page-61-2"></span>**[SWS\_SM\_00659] Set ResetMachineNotifier to its default value when update ses-**

dOnce an update session is accepted [\[SWS\\_SM\\_00631\]](#page-61-1) [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) shall set the field [ResetMachineNoti-](#page-84-5)

As per [\[SWS\\_SM\\_00630\]](#page-61-0) and [\[SWS\\_SM\\_00631\]](#page-61-1) the [UpdateAllowed](#page-91-1) field is only evaluated during a call to [RequestUpdateSession](#page-85-2). For this reason once an update session is granted any subsequent change to the [UpdateAllowed](#page-91-1) field will have no effect on the currently active session. Additionally it is possible that multiple [SMCon](#page-8-8)[trolApplications](#page-8-8) can have access to the [UpdateAllowedService](#page-91-5) interface and could modify the [UpdateAllowed](#page-91-1) field at the same time. Each project can configure

62 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

this reason call to [RequestUpdateSession](#page-85-2) is necessary.

[date and Configuration Management](#page-9-14).

<span id="page-61-0"></span>**[SWS\_SM\_00630] Rejection of update session** *Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

ror from the [RequestUpdateSession](#page-85-2) method.c

to [Update and Configuration Management](#page-9-14).

<span id="page-61-1"></span>**[SWS\_SM\_00631] Acceptance of update session** *Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

[fier](#page-84-5) to its default value (see [\[SWS\\_SM\\_00212\]](#page-29-2))c

access to this interface using IAM configuration.

[dateSession](#page-85-2) method.c

**sion starts**

**Figure 7.26: Requesting update session within StateMachine approach**

Please note that it is deliberately left as an implementation detail when [RequestTran](#page-88-5)[sition](#page-88-5) method should be blocked. [AUTOSAR Adaptive Platform](#page-9-2) will only specify the latest point in time when this should happen. Implementations may choose to keep [StateMachine](#page-8-2) of type [Controller](#page-9-9) more responsive, by accepting state change requests, in case there is a delay between calling [RequestUpdateSession](#page-85-2) and actual

dDuring a call to [PrepareUpdate](#page-85-3), [VerifyUpdate](#page-86-2) or [PrepareRollback](#page-86-3), the [Mod](#page-9-16)[elled Process](#page-9-16) controlling the [StateMachine](#page-8-2) of type [Controller](#page-9-9) shall mark a

63 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-62-0"></span>**[SWS\_SM\_00654] StateMachine marked as "ImpactedByUpdate"**

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

start of the update process.

[StateMachine](#page-8-2) as "ImpactedByUpdate", if any of the [Function Groups](#page-9-5) managed

Because the [StateMachine](#page-8-2) of type [Controller](#page-9-9) manages also the [StateMa](#page-8-2)[chines](#page-8-2) of type [Agent](#page-9-10), the [Controller](#page-9-9) is also affected by update session when

<span id="page-63-0"></span>**[SWS\_SM\_00655] Indirect marking of StateMachine of type Controller as "Im-**

dWhenever a [StateMachine](#page-8-2) of type [Agent](#page-9-10) is marked as "ImpactedByUpdate" the [StateMachine](#page-8-2) of type [Controller](#page-9-9) shall also be marked as "ImpactedByUpdate".c

<span id="page-63-1"></span>**[SWS\_SM\_00664] StateMachine error reaction of StateMachines "ImpactedByUp-**

dWhen ExecutionErrorEvent::executionError is reported from [Platform Health](#page-9-7) [Management](#page-9-7) or from [Execution Management](#page-9-8) and the [StateMachine](#page-8-2) is "Impact-

Please note that errors during an update session are notified to [Update](#page-9-14) [and Configuration Management](#page-9-14) via [\[SWS\\_SM\\_00635\]](#page-65-1) for [PrepareUpdate](#page-85-3), [\[SWS\\_SM\\_00639\]](#page-67-1) for [VerifyUpdate](#page-86-2), [\[SWS\\_SM\\_00644\]](#page-70-2) for [PrepareRollback](#page-86-3)

Preparation for update marks the next step in the update process. Before [Update and](#page-9-14) [Configuration Management](#page-9-14) can perform any software changes, all [StateMa](#page-8-2)[chines](#page-8-2) affected by this update should be adequately prepared. For this reason every [StateMachine](#page-8-2) should have a dedicated state configured and in that state all necessary actions should be performed. For simplicity reasons, if there is no need to perform any special operations before update can be started, all [Function Groups](#page-9-5) managed

<span id="page-63-2"></span>**[SWS\_SM\_CONSTR\_00021] Existence of StateMachine PrepareUpdate state** dEach configured [StateMachine](#page-8-2) shall have corresponding PrepareUpdate [StateMachine State](#page-8-3) configured, at the time when the creation of the manifest is

64 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

by the [StateMachine](#page-8-2) is listed in the parameter passed to the method call.c

a [StateMachine](#page-8-2) of type [Agent](#page-9-10) is marked "ImpactedByUpdate".

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

• ignore the recovery request

• log the event, if logging is activated

and [\[SWS\\_SM\\_00663\]](#page-74-1) for [ResetMachine](#page-84-4).

by [StateMachine](#page-8-2) can be transitioned to the Off state.

edByUpdate" [\[SWS\\_SM\\_00654\]](#page-62-0), the [StateMachine](#page-8-2) shall

**pactedByUpdate"**

**date"**

c

finished.c

When [Update and Configuration Management](#page-9-14) invoke [PrepareUpdate](#page-85-3) method, actions that needs to be performed by [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) are relatively simple. As [Update and](#page-9-14) [Configuration Management](#page-9-14) needs exclusive access to the [Machine](#page-9-11) and [StateMachine](#page-8-2) of type [Controller](#page-9-9) can not only command [Function Groups](#page-9-5), but also others [StateMachines](#page-8-2), it should prevent any further changes to its own [StateMachine State](#page-8-3) to avoid a situation where, for example, a [Function Group](#page-9-5)

Please note that once a call to [RequestTransition](#page-88-5) of [StateMachine](#page-8-2) of type [Controller](#page-9-9) has been answered with [kUpdateInProgress](#page-94-10), each consecutive call should be answered with [kUpdateInProgress](#page-94-10), until [Update and Configura-](#page-9-14)

To enable a [StateMachine](#page-8-2) of type [Agent](#page-9-10) to fulfill all steps which are needed during an update session it is needed that the [StateMachine State](#page-8-3) cannot be influenced

<span id="page-64-2"></span>**[SWS\_SM\_00649] Block RequestTransition method during an update session**

dAny call to the [RequestTransition](#page-88-5) for a [StateMachine](#page-8-2) shall return [kUpdateIn-](#page-94-10)

<span id="page-64-0"></span>**[SWS\_SM\_00627] Evaluation of NetworkHandle changes during an update ses-**

d[StateMachines](#page-8-2) shall keep their [StateMachine State](#page-8-3), if the [StateMachine](#page-8-2) is marked as "ImpactedByUpdate" and changes in a [NmNetworkHandle](#page-99-0) are recog-

After preventing changes to the internal state, [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) needs to identify which parts of the [Machine](#page-9-11) are affected and should transition any affected [StateMachines](#page-8-2) to the PrepareUpdate state. Identification can be based on the list that [Update and Configuration](#page-9-14) [Management](#page-9-14) supplies as a parameter to the [PrepareUpdate](#page-85-3) method. Additionally any [StateMachine](#page-8-2) of type [Agent](#page-9-10), that is affected by the update session, shall be

<span id="page-64-1"></span>**[SWS\_SM\_00633] Transition affected StateMachines to PrepareUpdate state**

d[Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9), during a call to [PrepareUpdate](#page-85-3) method, shall transition every affected [StateMachine](#page-8-2) to the

65 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[tion Management](#page-9-14) calls [StopUpdateSession](#page-84-3) (see [\[SWS\\_SM\\_00647\]](#page-76-1)).

[Progress](#page-94-10) when the [StateMachine](#page-8-2) is marked as "ImpactedByUpdate".c

from the outside if they are marked as "ImpactedByUpdate".

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

stopped as a part of preparation process.

PrepareUpdate state.c

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

**sion**

nized.c

is at the same time updated and activated.

<span id="page-65-0"></span>**[SWS\_SM\_00634] Shutdown of affected StateMachines during a call to Prepare-**

d[Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9), during a call to [PrepareUpdate](#page-85-3) method, shall stop every affected [StateMachine](#page-8-2) of type

Please note that it is expected that [\[SWS\\_SM\\_00634\]](#page-65-0) is only executed after a success-

Stopping an [StateMachine](#page-8-2) effectively transition all [Function Groups](#page-9-5) managed by that [StateMachine](#page-8-2), to the Off state. For this reason a transition to the Off state in [\[SWS\\_SM\\_CONSTR\\_00021\]](#page-63-2) is not mandatory, but can be performed for clarity

If any of the steps required to prepare for update fails, [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) should return an error to [Update and Con](#page-9-14)[figuration Management](#page-9-14). For example, a transition of affected [StateMachine](#page-8-2) to the PrepareUpdate state could fail. Continuing in such a scenario can be potentially fatal, as not all operations configured for that state were executed. In such scenario

dIf [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) fails to prepare for the update process, it shall return [kOperationFailed](#page-94-11) error from the [Pre-](#page-85-3)

When [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) is finally ready for update it should return a positive response back to [Update and Config-](#page-9-14)

dWhen [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) successfully prepares for update, it shall return success from the [PrepareUpdate](#page-85-3)

After [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) successfully prepared for update, [Update and Configuration Management](#page-9-14) will perform any necessary changes. When deployment is finished it is needed to verify if software was successfully updated. Software verification happens during a call to [VerifyUp](#page-86-2)[date](#page-86-2) method. Here the steps that needs to be performed by [Modelled Process](#page-9-16)

66 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

ful execution of [\[SWS\\_SM\\_00633\]](#page-64-1) for a particular [StateMachine](#page-8-2).

the [Machine](#page-9-11) itself is not considered to be prepared for update.

<span id="page-65-1"></span>**[SWS\_SM\_00635] Failing to prepare for update** *Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

<span id="page-65-2"></span>**[SWS\_SM\_00636] Successful preparation for update**

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

**Update method**

[Agent](#page-9-10).c

reasons.

[pareUpdate](#page-85-3) method.c

[uration Management](#page-9-14).

method.c

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) are analogous to the steps for update preparation and thus will be discussed in less details. Each [StateMachine](#page-8-2) should have VerifyUpdate state configured and in this state all necessary steps need to verify that software was successfully updated, should be configured. It is recommended that Verify state, which is mandatory for every [Function Group](#page-9-5), is

<span id="page-66-1"></span>**[SWS\_SM\_CONSTR\_00022] Existence of StateMachine VerifyUpdate state** dEach configured [StateMachine](#page-8-2) shall have corresponding VerifyUpdate [StateMa](#page-8-3)[chine State](#page-8-3) configured, at the time when the creation of the manifest is finished.c

Before starting verification, it is needed to block [RequestTransition](#page-88-5) method - when

As the next step, transition of all affected [StateMachines](#page-8-2) to the VerifyUpdate state is needed. When identifying which [StateMachines](#page-8-2) are affected, the list that [Update and Configuration Management](#page-9-14) supplies as a parameter to the [Veri-](#page-86-2)

d[Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9), during a call to [VerifyUpdate](#page-86-2) method, shall transition every affected [StateMachine](#page-8-2) to the Ver-

As all affected [StateMachines](#page-8-2) (except [Controller](#page-9-9)) are stopped, this implies that

**Figure 7.27: Example for StateMachineState VerifyUpdate for an Agent**

67 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-66-0"></span>**[SWS\_SM\_00638] Transition affected StateMachines to VerifyUpdate state**

used.

not already done.

ifyUpdate state.c

they need to be started first.

[fyUpdate](#page-86-2) method can be used.

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

For the same reason it is needed that changes in [NetworkHandles](#page-8-1) are not evaluated during [StateMachines](#page-8-2) of type [Agent](#page-9-10) are in [StateMachine State](#page-8-3) VerifyUp-

This is only needed for [StateMachine State](#page-8-3) VerifyUpdate and not for PrepareUpdate and PrepareRollback, as the corresponding [StateMachine](#page-8-2) will be

As [StateMachine State](#page-8-3) of [StateMachine](#page-8-2) of type [Controller](#page-9-9) should not change during an "active update session" it is additionally needed, that its [StateMa-](#page-8-3)

<span id="page-67-0"></span>**[SWS\_SM\_00628] Evaluation of NetworkHandle changes for StateMachine of**

d[StateMachine](#page-8-2) of type [Controller](#page-9-9) shall keep its [StateMachine State](#page-8-3), when the [RequestTransition](#page-88-5) for [StateMachine](#page-8-2) of type [Agent](#page-9-10) returns [kUpdateIn-](#page-94-10)

[Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) needs to check the result of all operations needed for verification. For example, if the VerifyUpdate state for [StateMachine](#page-8-2) of type [Agent](#page-9-10) requires a [Function Group](#page-9-5) state transition and that transition is unsuccessful, [StateMachine](#page-8-2) of type [Agent](#page-9-10) should pass this information to the[Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Con](#page-9-9)[troller](#page-9-9). As mentioned earlier this cooperation is not restricted to the VerifyUpdate. The result of verification should be ultimately passed back to [Update and](#page-9-14)

dIf [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) fails to verify any [StateMachine](#page-8-2) marked as "ImpactedByUpdate", it shall return [kOpera-](#page-94-11)

dWhen [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) successfully verifies the [StateMachines](#page-8-2) marked as "ImpactedByUpdate", it shall return

If verification of the updated software fails, [Update and Configuration Manage](#page-9-14)[ment](#page-9-14) will have to roll back changes. Preparation for rollback is very similar to the

68 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

stopped after these [StateMachine States](#page-8-3) (see [\[SWS\\_SM\\_00634\]](#page-65-0))

[chine State](#page-8-3) does not change when a [NmNetworkHandle](#page-99-0) changes.

[Progress](#page-94-10) and changes in a [NmNetworkHandle](#page-99-0) are recognized.c

<span id="page-67-1"></span>**[SWS\_SM\_00639] Unsuccessful verification of updated software**

<span id="page-67-2"></span>**[SWS\_SM\_00640] Successful verification of updated software**

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

[tionFailed](#page-94-11) error from the [VerifyUpdate](#page-86-2) method.c

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

success from the [VerifyUpdate](#page-86-2) method.c

[Configuration Management](#page-9-14).

date

**type Controller**

preparation for update, but it uses a separate configuration. Please note, that if processes remain running after a successful verification (see [\[SWS\\_SM\\_00640\]](#page-67-2)) any error after that point in time is no longer relevant to the [Update and Configuration](#page-9-14)

**Figure 7.28: Verify and prepare rollback within StateMachine approach - part 1/2**

69 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[Management](#page-9-14).

**Figure 7.29: Verify and prepare rollback within StateMachine approach - part 2/2**

<span id="page-69-0"></span>**[SWS\_SM\_CONSTR\_00023] Existence of StateMachine PrepareRollback state** dEach configured [StateMachine](#page-8-2) shall have PrepareRollback [StateMachine](#page-8-3)

70 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[State](#page-8-3) configured, at the time when the creation of the manifest is finished.c

After this preparation for rollback can be started.

<span id="page-70-0"></span>**[SWS\_SM\_00642] Transition affected StateMachines to PrepareRollback state**

d[Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9), during a call to [PrepareRollback](#page-86-3) method, shall transition every affected [StateMachine](#page-8-2) to the

<span id="page-70-1"></span>**[SWS\_SM\_00643] Shutdown of affected StateMachines during a call to Pre-**

d[Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9), during a call to [PrepareRollback](#page-86-3) method, shall stop every affected [StateMachine](#page-8-2) of type

Result of the preparation for rollback should be communicated back to [Update and](#page-9-14)

dIf [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) fails to prepare for the rollback process, it shall return [kOperationFailed](#page-94-11) error from the [Pre-](#page-86-3)

dWhen [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) successfully prepares for rollback, it shall return success from the [PrepareRollback](#page-86-3)

As already mentioned in chapter [7.3,](#page-25-0) a restart of the [Machine](#page-9-11) should be supported during an active update session. Therefore a well defined [Controller](#page-9-9)'s [StateMa](#page-8-3)[chine State](#page-8-3) shall support a coordinated shutdown of all running [Agents](#page-9-10), NetworkHandlers and [Function Groups](#page-9-5) as well as ensure the request of the Ma-

<span id="page-70-4"></span>**[SWS\_SM\_CONSTR\_00029] Existence of StateMachine State Restart for StateMachine of type Controller** dThe configured [StateMachine](#page-8-2) of type [Con](#page-9-9)[troller](#page-9-9) shall have corresponding Restart [StateMachine State](#page-8-3) configured, at

<span id="page-70-5"></span>**[SWS\_SM\_CONSTR\_00030] Existence of MachineFG Restart in StateMachine [S](#page-8-3)tate Restart** dThe [ActionList](#page-8-4) for the configured Restart [StateMachine](#page-8-3)

71 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

<span id="page-70-2"></span>**[SWS\_SM\_00644] Failing to prepare for rollback** *Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

<span id="page-70-3"></span>**[SWS\_SM\_00645] Successful preparation for rollback**

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

chineFG Restart to the [Execution Management](#page-9-8).

the time when the creation of the manifest is finished.c

PrepareRollback state.c

[Configuration Management](#page-9-14).

[pareRollback](#page-86-3) method.c

**pareRollback method**

[Agent](#page-9-10).c

method.c

[State](#page-8-3) of the [StateMachine](#page-8-2) of type [Controller](#page-9-9) [\[SWS\\_SM\\_CONSTR\\_00029\]](#page-70-4), shall contain an [ActionListItem](#page-8-7) that references MachineFG Restart state.c

Please be aware that a project configuration may contain the [ActionListItem](#page-8-7) that references MachineFG Restart state in more than one [Controller](#page-9-9)'s [StateMa](#page-8-3)[chine State](#page-8-3). Those [StateMachine States](#page-8-3) may be entered following the [Con](#page-9-9)[troller](#page-9-9)'s [TransitionRequestTable](#page-8-5) or [ErrorRecoveryTable](#page-8-6) triggered by incoming Triggers or ExecutionErrors. But in the scope of an update session, only the [StateMachine State](#page-8-3) Restart [\[SWS\\_SM\\_CONSTR\\_00029\]](#page-70-4) is the state which will be processed once the [Update and Configuration Management](#page-9-14) requests the

<span id="page-71-0"></span>**[SWS\_SM\_00658] Transition to Restart state for StateMachine of type Controller**

dModelled Process controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9), during a call to [ResetMachine](#page-84-4) method, shall transition the [StateMachine](#page-8-2) of type [Controller](#page-9-9) to

dIf [ResetMachine](#page-84-4) is called outside an update session [Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9) shall set the Field [ResetMachineNoti-](#page-84-5)

Update session ends with a call to [StopUpdateSession](#page-84-3) method. At that point the [Machine](#page-9-11) is in an undefined state. [StateMachines](#page-8-2) may have been installed, updated or removed. Depending on the changes done during the update, the [StateMa](#page-8-3)[chine States](#page-8-3) and their [ActionLists](#page-8-4) managed by the [StateMachine](#page-8-2) of type [Controller](#page-9-9) may have changed as well. To counter this situation the [StateMachine](#page-8-2) of type [Controller](#page-9-9) needs to retake full control of the [Machine](#page-9-11) and transit it to a well

<span id="page-71-2"></span>**[SWS\_SM\_CONSTR\_00027] Existence of StateMachine State AfterUpdate for StateMachine of type Controller** dThe configured [StateMachine](#page-8-2) of type [Con](#page-9-9)[troller](#page-9-9) shall have corresponding AfterUpdate [StateMachine State](#page-8-3) config-

The [ResetMachineNotifier](#page-84-5) field will be updated with its default value (see [\[SWS\\_SM\\_00212\]](#page-29-2) at [Machine](#page-9-11) startup. [State Management](#page-9-0) performs initialization

72 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

restart of the [Machine](#page-9-11).

[fier](#page-84-5) to [kRejected](#page-82-7).c

of the Field.

defined [StateMachine State](#page-8-3).

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

<span id="page-71-1"></span>**[SWS\_SM\_00661] Set ResetMachineNotifier to kRejected**

ured, at the time when the creation of the manifest is finished.c

the Restart [StateMachine State](#page-8-3).c

To enable the possibility to avoid an execution of processes which might have been changed during an update, it is needed that the [StateMachine](#page-8-2) of type [Controller](#page-9-9) behaves differently on startup after a restart (intended or unintended) of the [Ma](#page-9-11)[chine](#page-9-11). Therefore a well defined state, that differs from the [Initial State](#page-8-9), for the

<span id="page-72-1"></span>**[SWS\_SM\_CONSTR\_00028] Existence of StateMachine State ContinueUpdate** dThe configured [StateMachine](#page-8-2) of type [Controller](#page-9-9) shall have ContinueUpdate [StateMachine State](#page-8-3) configured, at the time when the creation of the manifest is

dWhen the [StateMachine](#page-8-2) of type [Controller](#page-9-9) is started [\[SWS\\_SM\\_00648\]](#page-37-0) during an active update session it shall enter ContinueUpdate State instead of [Initial](#page-8-9)

Please note that a reset can happen either on request of [Update and Configura](#page-9-14)[tion Management](#page-9-14) (see [\[SWS\\_SM\\_00202\]](#page-27-0)) or in an unintended way (e.g. Watchdog

A different behavior is needed, because [State Management](#page-9-0) is not aware how far [Update and Configuration Management](#page-9-14) proceeded with the update. Therefore

73 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

only processes should be started which are essential to continue the update.

<span id="page-72-0"></span>**[SWS\_SM\_00657] Transition to StateMachine State ContinueUpdate**

[StateMachine](#page-8-2) of type [Controller](#page-9-9) is needed.

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

finished.c

[State](#page-8-9).c

reset, power loss, ...).

**Figure 7.30: Reset machine handling within StateMachine approach**

74 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-74-0"></span>**[SWS\_SM\_00662] Set ResetMachineNotifier to kSuccessful**

d[Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9), upon successfully finalizing the ContinueUpdate transition, shall set the Field [ResetMachi-](#page-84-5)

d[Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9), upon failing to perform the transition to ContinueUpdate, shall set the Field [ResetMachineNoti-](#page-84-5)

**Figure 7.31: Start-up Sequence to [Initial State](#page-8-9) or ContinueUpdate state**

There are different - fully project-specific - solutions how to ensure that only the essen-

75 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

• [Update and Configuration Management](#page-9-14) is part of MachineFG [\(](#page-9-14) [Update and Configuration Management](#page-9-14) is intended to run in MachineFG::extended State; all other processes should not be changed [\(](#page-9-7)

tial parts of the [Machine](#page-9-11) are started. Here are some examples:

[Platform Health Management](#page-9-7), [State Management](#page-9-0), . . .):

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

<span id="page-74-1"></span>**[SWS\_SM\_00663] Set ResetMachineNotifier to kFailed**

[neNotifier](#page-84-5) to [kSuccessful](#page-82-8).c

[fier](#page-84-5) to [kFailed](#page-82-9).c

**–** normal startup ⇒ [Initial State](#page-8-9) is entered when [StateMachine](#page-8-2) of type

∗ MachineFG::extended ⇒ [Update and Configuration Manage-](#page-9-14)

∗ MachineFG::extended ⇒ [Update and Configuration Manage-](#page-9-14)

**–** startup during update ⇒ ContinueUpdate state is entered when

• [Update and Configuration Management](#page-9-14) is not part of MachineFG ([Up](#page-9-14)[date and Configuration Management](#page-9-14) is intended to run in [Function](#page-9-4)

**–** normal startup ⇒ [Initial State](#page-8-9) is entered when [StateMachine](#page-8-2) of type

∗ Agent1::start ⇒ Initial [StateMachine State](#page-8-3) of Agent1 is entered ⇒ FG\_UCM::On ⇒ [Update and Configuration Management](#page-9-14) avail-

∗ Agent1::start ⇒ Initial [StateMachine State](#page-8-3) of Agent1 is entered ⇒ FG\_UCM::On ⇒ [Update and Configuration Management](#page-9-14) avail-

76 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**–** startup during update ⇒ ContinueUpdate state is entered when

[Controller](#page-9-9) starts:

∗ Agent1::start

[ment](#page-9-14) available

[ment](#page-9-14) available

∗ Agent1::stop

[Controller](#page-9-9) starts:

∗ Agent2::start

∗ SYNC

able

∗ SYNC

able

∗ . . .

∗ MachineFG::Startup

∗ MachineFG::Startup

∗ . . .

[StateMachine](#page-8-2) of type [Controller](#page-9-9) starts:

[Group State](#page-9-4) controlled by Agent1 (e.g. FG\_UCM))

[StateMachine](#page-8-2) of type [Controller](#page-9-9) starts:

∗ SYNC

∗ SYNC

∗ . . .

∗ MachineFG::Startup

∗ Agent2::stop

This kind of configuration is just an example for optimization to show how e.g. [Update](#page-9-14)

d[Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9), upon receiving [StopUpdateSession](#page-84-3) call, shall transition [StateMachine](#page-8-2) of type [Controller](#page-9-9)

<span id="page-76-3"></span>**[SWS\_SM\_00660] Set ResetMachineNotifier to default value when stopping up-**

d[Modelled Process](#page-9-16) controlling [StateMachine](#page-8-2) of type [Controller](#page-9-9), upon receiving [StopUpdateSession](#page-84-3) call during an update session, shall set the Field [Reset-](#page-84-5)

After [StopUpdateSession](#page-84-3) is called, requests to [RequestTransition](#page-88-5) method as well as Recovery Actions will be enabled again as described in [\[SWS\\_SM\\_00656\]](#page-76-2).

<span id="page-76-1"></span>**[SWS\_SM\_00647] Enabling RequestTransition method after StopUpdateSession**

dOnce [StopUpdateSession](#page-84-3) method has been invoked any call to [RequestTransi](#page-88-5)[tion](#page-88-5) for [StateMachine](#page-8-2) of type [Controller](#page-9-9) shall not return [kUpdateInProgress](#page-94-10)

dOnce the [StopUpdateSession](#page-84-3) method has been invoked any [StateMachine](#page-8-2)

When call to [StopUpdateSession](#page-84-3) method ends, the update session is considered to

77 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-76-2"></span>**[SWS\_SM\_00656] Unmark "ImpactedByUpdate" from StateMachine**

[and Configuration Management](#page-9-14) could be started late on [Machine](#page-9-11) startup.

<span id="page-76-0"></span>**[SWS\_SM\_00646] Transition Controller to AfterUpdate state**

[MachineNotifier](#page-84-5) to its default value (see [\[SWS\\_SM\\_00212\]](#page-29-2)).c

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

to the AfterUpdate [StateMachine State](#page-8-3).c

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00005](#page-17-0)

marked as "ImpactedByUpdate" shall be unmarked.c

∗ . . .

**date session**

**call**

any longer.c

be finished.

<span id="page-77-0"></span>**7.7 Functional cluster life-cycle**

[and Configuration Management](#page-9-14)

<span id="page-77-2"></span>**7.7.2 Shutdown**

even in case of shutdown.

[Execution Management](#page-9-8) will be controlled by [State Management](#page-9-0) and therefore it should not execute any [Function Group State](#page-9-4) changes on its own. This creates some expectations towards system configuration. The configuration shall be done in this way that [State Management](#page-9-0) will run in every [Machine State](#page-9-13) (this includes Startup, Shutdown and Restart). Above expectation is needed in order to ensure that there is always a software entity that can introduce changes in the current state of the [Machine](#page-9-11). If (for example) system integrator doesn't configure [State Manage](#page-9-0)[ment](#page-9-0) to be started in Startup [Machine State](#page-9-13), then [Machine](#page-9-11) will never be able transit to any other state and will be stuck forever in it. This also applies to any other

As [State Management](#page-9-0) might be supervised by [Platform Health Management](#page-9-7) it might be needed to run [Platform Health Management](#page-9-7) before [State Manage](#page-9-0)[ment](#page-9-0) as part of Startup of [Machine State](#page-9-13). Additionally Some/IP and logging has to be available before [State Management](#page-9-0) is started, as it is needed for execution. As soon as any [Adaptive Application](#page-9-3) is interacting with [State Management](#page-9-0) it has to call ara::core initialize before. During startup of [State Management](#page-9-0) the state of ongoing update has to be recovered from ara::per, to ensure a correct sequence of update and to ensure that no Process is started, which might interfere with [Update](#page-9-14)

As mentioned in Section [7.7.1](#page-77-1) AUTOSAR assumes that [State Management](#page-9-0) will be configured to run in Shutdown. State transition is not a trivial system change and it can fail for a number of reasons. When ever this happens you may want [State Manage](#page-9-0)[ment](#page-9-0) to be still alive, so you can report an error and wait for further instructions. Please note that the very purpose of this state is to shutdown [Machine](#page-9-11) (this includes [State](#page-9-0) [Management](#page-9-0)) in a clean manner. Unfortunately this means that at some point [State](#page-9-0) [Management](#page-9-0) will no longer be available and it will not be able to report errors anymore. Those errors will be handled in a implementation specific way. At least it is assumed that [State Management](#page-9-0) will run in every [Machine State](#page-9-13) including shutdown. This means that there are only very rare cases, where [State Management](#page-9-0) should react on SIGTERM from [Execution Management](#page-9-8). This depends at lest for [StateMachine](#page-8-2) approach on configuration of [Machine State](#page-9-13). So on reception of SIGTERM [State](#page-9-0) [Management](#page-9-0) should terminate gracefully. It is expected that every [SMControlAp](#page-8-8)[plication](#page-8-8) will terminate before [State Management](#page-9-0) receives SIGTERM. Therefore each [SMControlApplication](#page-8-8) should call ara::core::deinitialize before terminating. [Platform Health Management](#page-9-7), Some/IP and logging should be terminated after [State Management](#page-9-0) has received SIGTERM, thus all dependencies are still fulfilled

78 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[Machine State](#page-9-13) state that doesn't have [State Management](#page-9-0) configured.

<span id="page-77-1"></span>**7.7.1 Startup**

As mentioned in Section [7.7.1](#page-77-1) AUTOSAR assumes that [State Management](#page-9-0) will be configured to run in [Machine State](#page-9-13) Restart. The reasons for doing so are the same as for Section [7.7.2.](#page-77-2) Only difference to shutdown is, that the [Machine](#page-9-11) is being

The chapter shall define the behavior of the [State Management](#page-9-0) in case the daemon crashes. As [State Management](#page-9-0) is the central entity within a [Machine](#page-9-11) the complete [Machine](#page-9-11) becomes unusable. Therefore [State Management](#page-9-0) should be supervised in terms of checkpoints by [Platform Health Management](#page-9-7). When [Platform Health Management](#page-9-7) might trigger watchdog reaction, when [Platform](#page-9-7) [Health Management](#page-9-7) detects [State Management](#page-9-0) to misbehave/being crashed.

Up to now no security events are defined for [State Management](#page-9-0).

Up to now no log messages are defined for [State Management](#page-9-0)

Up to now no violation messages are defined for [State Management](#page-9-0)

79 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

Up to now no production are defined for [State Management](#page-9-0)

<span id="page-78-0"></span>**7.7.3 Restart**

<span id="page-78-1"></span>**7.7.4 Daemon crash**

<span id="page-78-2"></span>**7.8 Reporting**

<span id="page-78-3"></span>**7.8.1 Security Events**

<span id="page-78-4"></span>**7.8.2 Log Messages**

<span id="page-78-5"></span>**7.8.3 Violation Messages**

<span id="page-78-6"></span>**7.8.4 Production Errors**

restarted instead of being just shutdown.

<span id="page-79-0"></span>**8 API specification**

in Section [9](#page-80-0) Service Interfaces.

[State Management](#page-9-0) does not provide any API. All functional interfaces will be found

80 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-80-0"></span>**9 Service Interfaces**

d

c

d

c

**Type**

<span id="page-80-1"></span>**9.1 Implementation Data Types**

<span id="page-80-6"></span>*Name* FunctionGroupListType

*Description* A list of FunctionGroups.

<span id="page-80-5"></span>*Name* FunctionGroupNameType

*Description* full qualified FunctionGroup shortName.

*Namespace* ara::sm *Kind* STRING *Derived from* -

*Kind* VECTOR <[FunctionGroupNameType](#page-80-5)>

*Namespace* ara::sm

*Derived from* -

<span id="page-80-2"></span>**9.1.1 Data types for Update And Configuration Management interaction**

*Upstream requirements:* [RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00122](#page-16-3)

*Upstream requirements:* [RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00122](#page-16-3)

<span id="page-80-3"></span>**[SWS\_SM\_91018] Definition of ImplementationDataType FunctionGroupListType**

<span id="page-80-4"></span>**[SWS\_SM\_91019] Definition of ImplementationDataType FunctionGroupName**

81 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-81-0"></span>**9.1.2 Data types for StateMachine interaction**

*Name* TransitionRequestType

*Kind* TYPE\_REFERENCE

<span id="page-81-4"></span>Table.

<span id="page-81-1"></span>**9.1.3 Data types for StateMachine notification**

*Name* StateMachineStateNameType

*Namespace* ara::sm *Kind* STRING *Derived from* -

*Upstream requirements:* [RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00122](#page-16-3)

<span id="page-81-5"></span>[SWS\_SM\_91019].

*Namespace* ara::sm

*Derived from* uint32\_t

d

c

d

c

**NameType**

*Upstream requirements:* [RS\\_SM\\_00004,](#page-17-1) [RS\\_SM\\_00001,](#page-16-1) [RS\\_AP\\_00150](#page-16-2)

<span id="page-81-3"></span>**[SWS\_SM\_91023] Definition of ImplementationDataType TransitionRequestType**

*Description* A value which represents the TransitionRequest value to be used in the TransitionRequest

<span id="page-81-2"></span>**[SWS\_SM\_91020] Definition of ImplementationDataType StateMachineState**

*Description* A data type used to represent the name of the StateMachine State. For more details see

82 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-82-0"></span>**9.1.4 Data types for UpdateAllowed service interface**

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

<span id="page-82-11"></span>*Name* UpdateAllowedType

*Kind* TYPE\_REFERENCE

*Description* UpdateAllowedType

<span id="page-82-6"></span><span id="page-82-5"></span>*Range / Symbol Limit Description* kUpdateAllowed kUpdateAllowed kUpdateNotAllowed kUpdateNotAllowed

<span id="page-82-1"></span>**9.1.5 Data types for ResetMachineNotifier**

<span id="page-82-10"></span>*Name* UpdateStatusType

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-82-4"></span>kIdle no request was performed

*Namespace* ara::sm

*Derived from* uint32\_t

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

*Namespace* ara::sm

*Derived from* uint32\_t

d

c

d

c

<span id="page-82-2"></span>**[SWS\_SM\_91026] Definition of ImplementationDataType UpdateAllowedType**

<span id="page-82-3"></span>**[SWS\_SM\_91027] Definition of ImplementationDataType UpdateStatusType**

*Description* Defines the current state of the operation requested through the UpdateRequest service.

<span id="page-82-7"></span>kRejected operation was requested outside of the update session

<span id="page-82-9"></span>kFailed the processing associated with the request failed

<span id="page-82-8"></span>kSuccessful the processing associated with the request successfully finished

83 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-83-0"></span>**9.2 Provided Service Interfaces**

ing installation and removal) of [Software Clusters](#page-9-18).

updating SoftwareClusters.

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150](#page-16-2)

*Kind* ProvidedPort *Interface* [UpdateRequest](#page-83-4)

<span id="page-83-2"></span>**[SWS\_SM\_91017] Definition of ServiceInterface UpdateRequest**

The [UpdateRequest](#page-83-4) interface is intended to be used by [Update and Configura](#page-9-14)[tion Management](#page-9-14) to interact with [State Management](#page-9-0) to perform updates (includ-

<span id="page-83-3"></span>**[SWS\_SM\_91016] Definition of Port UpdateRequest provided by functional clus-**

*Description* To be used by Update And Configuration Management to request State Management to perform steps for

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00115,](#page-16-4) [RS\\_-](#page-16-5)

84 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-83-4"></span>[AP\\_00120,](#page-16-5) [RS\\_AP\\_00142,](#page-16-6) [RS\\_AP\\_00119,](#page-16-7) [RS\\_AP\\_00121](#page-16-8)

<span id="page-83-1"></span>**9.2.1 UpdateRequest**

*Name* UpdateRequest

*Name* UpdateRequest *Namespace* ara::sm *Version* 1.0

*Fields* [ResetMachineNotifier](#page-84-5) *Methods* • [ResetMachine](#page-84-4)

> • [StopUpdateSession](#page-84-3) • [RequestUpdateSession](#page-85-2)

• [PrepareUpdate](#page-85-3) • [VerifyUpdate](#page-86-2) • [PrepareRollback](#page-86-3)

Port

**ter SM**

*Variation*

Service Interface

d

c

d

c

<span id="page-84-2"></span>**[SWS\_SM\_91106] Definition of Field UpdateRequest.ResetMachineNotifier**

*Description* To be set by State Management to inform UCM about changes during and after processing the method

<span id="page-84-0"></span>**[SWS\_SM\_91100] Definition of Method UpdateRequest.ResetMachine**

*Description* Requests a reset of the machine. Before the reset is performed all information within the machine shall

<span id="page-84-1"></span>**[SWS\_SM\_91101] Definition of Method UpdateRequest.StopUpdateSession**

*Description* Has to be called by Update And Configuration Management once the update is finished to let State

5

85 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

when RequestUpdateSession was not called successfully before.

state.

<span id="page-84-4"></span>be persisted. Request will be rejected when RequestUpdateSession was not called successfully before.

<span id="page-84-3"></span>Management know that the update is done and the Machine is in a stable state. Request will be rejected

Requested operation was rejected due to State Managements/machines internal

Requested operation was rejected due to State Managements/machines internal

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

*Field* ResetMachineNotifier

*Type* [UpdateStatusType](#page-82-10)

*Method* ResetMachine

[kOpera](#page-94-4)[tionRejected](#page-94-4)

*Method* StopUpdateSession

[kOpera](#page-94-4)[tionRejected](#page-94-4)

*Version* 1.0 *FireAndForget* false

*Application Errors*

[UpdateRequest](#page-83-4)

*Version* 1.0 *FireAndForget* true

*Application Errors*

*Enclosing Service Interface*

*Version* 1.0

*HasGetter* true *HasNotifier* true *HasSetter* false

*Enclosing Service Interface*

c

d

c

d

<span id="page-84-5"></span>ResetMachine().

[UpdateRequest](#page-83-4)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

state.

d

4

<span id="page-85-0"></span>**[SWS\_SM\_91102] Definition of Method UpdateRequest.RequestUpdateSession**

*Description* Has to be called by Update And Configuration Management once it has to start interaction with State

Management. State Management might decline this request when machine is not in a state to be

<span id="page-85-2"></span>Requested operation was rejected due to State Managements/machines internal

Request for new session was rejected as only single active (update) session is

*Enclosing Service Interface*

c

d

[UpdateRequest](#page-83-4)

*Method* RequestUpdateSession

*Version* 1.0 *FireAndForget* false

*Application Errors*

*Application Errors*

*Enclosing Service Interface*

c

d

updated.

[kOpera](#page-94-4)[tionRejected](#page-94-4)

*Method* PrepareUpdate

*Version* 1.0 *FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

successfully.

*Variation*

[kOpera](#page-94-4)[tionRejected](#page-94-4)

[kOpera](#page-94-11)[tionFailed](#page-94-11)

functionGroupList

*Direction* IN

[kNotAllowed-](#page-94-3)[MultipleUp](#page-94-3)[dateSessions](#page-94-3)

[UpdateRequest](#page-83-4)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

state.

allowed.

*Type* [FunctionGroupListType](#page-80-6)

state.

Requested operation failed.

5

86 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-85-1"></span>**[SWS\_SM\_91103] Definition of Method UpdateRequest.PrepareUpdate**

*Description* Has to be called by Update And Configuration Management after State Management allowed to update.

<span id="page-85-3"></span>State Management will decline this request when RequestUpdateSession was not called before

*Description* The list of FunctionGroups within the SoftwareCluster to be prepared to be updated.

Requested operation was rejected due to State Managements/machines internal

4

*Description* Has to be called by Update And Configuration Management after State Management allowed to update

*Description* The list of FunctionGroups within the SoftwareCluster to be verified.

<span id="page-86-2"></span>and the update preparation has been done. State Management will decline this request when Prepare

Requested operation was rejected due to State Managements/machines internal

<span id="page-86-0"></span>**[SWS\_SM\_91104] Definition of Method UpdateRequest.VerifyUpdate**

*Enclosing Service Interface*

c

d

*Method* VerifyUpdate

*Version* 1.0 *FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

*Enclosing Service Interface*

c

d

[UpdateRequest](#page-83-4)

functionGroupList

*Direction* IN

*Variation*

[kOpera](#page-94-4)[tionRejected](#page-94-4)

[kOpera](#page-94-11)[tionFailed](#page-94-11)

*Method* PrepareRollback

*Version* 1.0 *FireAndForget* false

*Parameter*

*Application Errors*

[UpdateRequest](#page-83-4)

<span id="page-86-3"></span>functionGroupList

*Direction* IN

*Variation*

[kOpera](#page-94-4)[tionRejected](#page-94-4)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

*Type* [FunctionGroupListType](#page-80-6)

state.

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

Update was not called before successfully.

*Type* [FunctionGroupListType](#page-80-6)

state.

Requested operation failed.

<span id="page-86-1"></span>**[SWS\_SM\_91105] Definition of Method UpdateRequest.PrepareRollback**

*Description* Has to be called by Update And Configuration Management after State Management allowed to update.

5

87 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Description* The list of FunctionGroups within the SoftwareCluster to be prepared to roll back.

Requested operation was rejected due to State Managements/machines internal

4

88 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

Requested operation failed.

*Application Errors*

*Enclosing Service Interface*

c

[kOpera](#page-94-11)[tionFailed](#page-94-11)

[UpdateRequest](#page-83-4)

The [StateMachineService](#page-88-1) interface is intended to be used by [SMControlAppli](#page-8-8)[cation](#page-8-8) to interact with [State Management](#page-9-0)'s [StateMachine](#page-8-2) to request [StateMa-](#page-8-3)

<span id="page-88-2"></span>**[SWS\_SM\_91021] Definition of Port StateMachineService provided by functional**

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150](#page-16-2)

*Kind* ProvidedPort *Interface* [StateMachineService](#page-88-1) *Description* To be used by SMControlApplications to request a change in the referenced StateMachine.

<span id="page-88-3"></span>**[SWS\_SM\_91022] Definition of ServiceInterface StateMachineService**

<span id="page-88-4"></span>**[SWS\_SM\_91107] Definition of Method StateMachineService.RequestTransition**

*Description* Has to be called by a SMControlApplication to request a change in the referenced StateMachine.

<span id="page-88-6"></span><span id="page-88-5"></span>5

89 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

<span id="page-88-0"></span>**9.2.2 StateMachine service**

*Name* StateMachineService

<span id="page-88-1"></span>*Name* StateMachineService

*Methods* [RequestTransition](#page-88-5)

*Method* RequestTransition

*Parameter* TransitionRequest

*Version* 1.0 *FireAndForget* false

*Namespace* ara::sm *Version* 1.0

[chine State](#page-8-3) changes.

Port

d

c

d

c

d

**cluster SM**

*Variation*

Service Interface

4

RequestTable. *Type* [TransitionRequestType](#page-81-4)

*Variation*

[kInvalid-](#page-94-6)[Value](#page-94-6)

[kTransition-](#page-94-5)[NotAllowed](#page-94-5)

[kTransition-](#page-94-9)[Failed](#page-94-9)

[kOpera](#page-94-8)[tionCanceled](#page-94-8)

*Name* StateMachineNotification

*Namespace* ara::sm *Version* 1.0

*Fields* [CurrentState](#page-89-3)

*Field* CurrentState

*Type* [StateMachineStateNameType](#page-81-5)

*Version* 1.0

[kUpdateIn-](#page-94-10)[Progress](#page-94-10)

[StateMachineService](#page-88-1)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

[kRecovery-](#page-94-7)[Transi](#page-94-7)[tionOngoing](#page-94-7)

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Enclosing Service Interface*

Service Interface

c

d

c

d

*Direction* IN

*Description* Represents the value to be used as TransitionRequest value in the Transition

The provided value is not mapped to any transition.

During transition to the requested state an error occurred.

<span id="page-89-0"></span>**[SWS\_SM\_91028] Definition of ServiceInterface StateMachineNotification**

<span id="page-89-1"></span>**[SWS\_SM\_91109] Definition of Field StateMachineNotification.CurrentState**

*Description* This field represents the current state of StateMachine. If StateMachine is currently in transition between

5

90 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

field for notifications if they are interested in state changes of a particular StateMachine.

<span id="page-89-3"></span>two different states, then the value of this field is set to "InTransition". Adaptive Applications can use this

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00115,](#page-16-4) [RS\\_-](#page-16-5)

<span id="page-89-2"></span>[AP\\_00120,](#page-16-5) [RS\\_AP\\_00142,](#page-16-6) [RS\\_AP\\_00119,](#page-16-7) [RS\\_AP\\_00121](#page-16-8)

Requested transition is not possible from current StateMachine state.

Request will not be carried out, because currently recovery is ongoing.

The request was replaced by a newer one and therefore it was cancelled

Requested operation is not allowed as update session is in progress.

4

91 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*HasGetter* true *HasNotifier* true *HasSetter* false

[StateMachineNotification](#page-89-2)

*Enclosing Service Interface*

c

<span id="page-91-0"></span>**9.2.3 StateMachine UpdateAllowed service**

will be used to grant update session or not.

Port

d

c

d

c

d

*Variation*

Service Interface

**tional cluster SM**

*Name* UpdateAllowedService

<span id="page-91-5"></span>*Name* UpdateAllowedService

*Fields* [UpdateAllowed](#page-91-1)

<span id="page-91-1"></span>*Field* UpdateAllowed

*Type* [UpdateAllowedType](#page-82-11)

*Version* 1.0

*HasGetter* true *HasNotifier* true *HasSetter* true

*Namespace* ara::sm *Version* 1.0

The [UpdateAllowedService](#page-91-5) interface is intended to be used by [SMControlAp](#page-8-8)[plication](#page-8-8) to interact with [State Management](#page-9-0)'s [Controller](#page-9-9). Content of the field

<span id="page-91-2"></span>**[SWS\_SM\_91024] Definition of Port UpdateAllowedService provided by func-**

*Kind* ProvidedPort *Interface* [UpdateAllowedService](#page-91-5)

<span id="page-91-3"></span>**[SWS\_SM\_91025] Definition of ServiceInterface UpdateAllowedService**

<span id="page-91-4"></span>**[SWS\_SM\_91108] Definition of Field UpdateAllowedService.UpdateAllowed**

5

92 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150](#page-16-2)

*Description* To be used by SMControlApplications to allow or deny update session.

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

*Upstream requirements:* [RS\\_SM\\_00001,](#page-16-1) [RS\\_SM\\_00004](#page-17-1)

*Description* to be set by SMControlApplication to signal if update is allowed or not

4

93 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[UpdateAllowedService](#page-91-5)

*Enclosing Service Interface*

c

<span id="page-93-0"></span>**9.3 Required Service Interfaces**

94 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

No required interfaces

<span id="page-94-0"></span>**9.4 Application Errors**

d

c

This chapter lists all errors of [State Management](#page-9-0)

*Name Code Description*

kOperationFailed 6 Requested operation failed.

<span id="page-94-2"></span>**[SWS\_SM\_91010] Definition of Application Error Domain of functional cluster SM** *Upstream requirements:* [RS\\_SM\\_00004,](#page-17-1) [RS\\_AP\\_00150,](#page-16-2) [RS\\_AP\\_00125,](#page-16-9) [RS\\_AP\\_00142,](#page-16-6) [RS\\_-](#page-16-7)

<span id="page-94-8"></span><span id="page-94-6"></span><span id="page-94-3"></span>(update) session is allowed.

<span id="page-94-11"></span><span id="page-94-10"></span><span id="page-94-9"></span><span id="page-94-7"></span><span id="page-94-5"></span><span id="page-94-4"></span>machines internal state.

[AP\\_00119,](#page-16-7) [RS\\_AP\\_00149](#page-16-10)

kInvalidValue 10 The provided value is not mapped to any transition. kNotAllowedMultipleUpdateSessions 9 Request for new session was rejected as only single active

kOperationCanceled 14 The request was replaced by a newer one and therefore it was cancelled

kOperationRejected 5 Requested operation was rejected due to State Managements/

kRecoveryTransitionOngoing 12 Request will not be carried out, because currently recovery is ongoing.

95 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

kTransitionFailed 13 During transition to the requested state an error occurred. kTransitionNotAllowed 11 Requested transition is not possible from current StateMachine state. kUpdateInProgress 15 Requested operation is not allowed as update session is in progress.

<span id="page-94-1"></span>**9.4.1 StateManagement Error Domain**

The configuration structure of [State Management](#page-9-0) (only valid for [StateMachine](#page-8-2) ap-

This chapter defines default values and semantic constraints for this configuration

This section defines semantic constraints for the configuration elements of [State](#page-9-0)

State Management should be configured to run in every Machine State (this includes Startup, Shutdown and Restart) other than Off. This expectation is needed to ensure that there is always a software entity that can introduce changes in the current state of the Machine. If (for example) the system integrator does not configure State Management to be started in Startup Machine State, then Machine will never be able transit to

<span id="page-95-4"></span>**[SWS\_SM\_CONSTR\_00001] Existence of State Management** dAt least one [Modelled Process](#page-9-16) with Process.functionClusterAffinity with the value STATE\_MANAGEMENT shall be configured to run in each MachineFG state except Off, whenever one such [Modelled Process](#page-9-16) is configured to run in MachineFG

<span id="page-95-3"></span>**[SWS\_SM\_CONSTR\_00033] Configurable Namespace** dConfigurable Namespace for StateManagement [StateManagementPortInterface](#page-103-3).[namespace](#page-100-3) shall never

96 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

This section defines the default values for attributes defined in TPS\_Manifest.

There are no default values defined for [State Management](#page-9-0).

<span id="page-95-0"></span>**10 Configuration**

<span id="page-95-1"></span>**10.1 Default Values**

model.

state Startup.c

exist.c

proach) is described in TPS\_Manifest.

<span id="page-95-2"></span>**10.2 Semantic Constraints**

[Management](#page-9-0) defined in TPS\_Manifest.

any other state and will be stuck forever in it.

<span id="page-96-0"></span>**A Mentioned Manifest Elements**

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

*Class Identifiable* (abstract)

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractFunctionalClusterDesign*,

<span id="page-96-1"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractImplementationDataTypeElement*, *AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstance Filter*, *AbstractServiceInstance*, *AbstractSignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternal Behavior, ApApplicationEndpoint, *ApmcAbstractDefinition*, *ApmcConfigurationElementDef*, *Apmc ContainerElementValue*, ApmcContainerValue, ApmcEnumerationLiteralDef, ApplicationEndpoint, ApplicationError, AppliedStandard, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildAction Entity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoKeySlotDesign, CryptoKeySlotUsageDesign, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataPrototypeTransformationPropsIdent, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DdsDomainRange, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DiagnosticSovd MethodPrimitive, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIp LogicalAddress, DoIpNetworkConfigurationDesign, DoIpRoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, Ethernet WakeupSleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForget MethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, Global Supervision, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBus Part*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, Method Mapping, [ModeDeclaration,](#page-98-1) ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm*

*Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSwComposition Prototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecution Context, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *[StateManagementActionItem](#page-102-1)*, [State](#page-102-0) [ManagementActionList,](#page-102-0) [StateManagementStateNotification,](#page-105-0) *[StateManagementStateRequest](#page-105-3)*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwitchAsynchronous TrafficShaperGroupEntry, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSync Accuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, Timing 5

5

97 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-97-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table A.1: Identifiable**

98 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

uuid String 0..1 attr The purpose of this attribute is to provide a globally

VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

4 ModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, UcmStep, VariableAccess,

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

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

*Attribute Type Mult. Kind Note*

generating the source code representation of this Mode

mode is active before any mode switches occurred.

atp.Splitkey=modeDeclaration.shortName, mode

**Stereotypes:** atpSplitable; atpVariation

Declaration.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

Group) supported by a component

**Stereotypes:** isOfType

*Class* **ModeDeclaration**

<span id="page-98-1"></span>*Referrable*

*Class* **ModeDeclarationGroup**

*Aggregated by* ARPackage.element

mode Declaration

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by AtpClassifier*.atpFeature, [ModeDeclarationGroup.](#page-98-2)[modeDeclaration](#page-98-3)

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

provided or required in the given context.

*Attribute Type Mult. Kind Note*

*UploadablePackageElement*

*Class* **ModeDeclarationGroupPrototype**

[Machine](#page-105-1)

*Attribute Type Mult. Kind Note*

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:** atp.recommendedPackage=ModeDeclarationGroups

*Attribute Type Mult. Kind Note*

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*,

<span id="page-98-2"></span>**Table A.2: ModeDeclaration**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

initialMode [ModeDeclaration](#page-98-1) 0..1 ref The initial mode of the ModeDeclarationGroup. This

<span id="page-98-0"></span>**Table A.3: ModeDeclarationGroup**

*Note* The ModeDeclarationGroupPrototype specifies a set of Modes (ModeDeclarationGroup) which is

*Aggregated by AtpClassifier*.atpFeature, BswModuleDescription.providedModeGroup, BswModuleDescription.required

type [ModeDeclarationGroup](#page-98-2) 0..1 tref The "collection of ModeDeclarations" ( = ModeDeclaration

**Table A.4: ModeDeclarationGroupPrototype**

99 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *Referrable*

Declaration.

*[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDesignElement*,

<span id="page-98-3"></span>[ModeDeclaration](#page-98-1) \* aggr The ModeDeclarations collected in this ModeDeclaration Group.

**Tags:**

ModeGroup, FirewallStateSwitchInterface.firewallStateMachine, FunctionGroupSet.functionGroup, Mode SwitchInterface.modeGroup, Process.processStateMachine, [StateManagementStateNotification](#page-105-0)[.state](#page-105-1)

value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

*Class* **NmInteractsWithSmMapping**

atp.Status=draft

atp.recommendedPackage=FCInteractions

*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

<span id="page-99-2"></span>**Tags:**

*Aggregated by* ARPackage.element

stateRequest [StateManagementState](#page-105-3) [Request](#page-105-3)

*Class* **NmNetworkHandle**

*Base ARObject*, *Referrable*

vlan EthernetCommunication Connector

*Enumeration* **NmStateRequestEnum**

*Literal Description*

management.

**Tags:**

atp.Status=draft

**Tags:** atp.Status=draft *Aggregated by* [StateManagementNmActionItem.](#page-103-2)[nmStateRequest](#page-103-4)

atp.EnumerationLiteralIndex=1

Implementation

*Aggregated by* NmInstantiation.networkHandle

*Attribute Type Mult. Kind Note*

nmNetwork Handle

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This mapping represents an interaction from network management to state management.

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

<span id="page-99-0"></span>**Table A.5: NmInteractsWithSmMapping**

partialNetwork PncMappingIdent \* ref Reference to a Partial Network that is included in the Nm

<span id="page-99-1"></span>**Table A.6: NmNetworkHandle**

5

100 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This enumeration defines the description of states that can be requested from the network

fullCom This literal represents that case that full communication should be possible.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

*Note* Group of partialNetworks and/or VLANs that can be controlled collectively.

*[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeployment*

[NmNetworkHandle](#page-99-0) 0..1 ref This reference identifies the network management handle

management.

NetworkHandle.

Handle.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=partialNetwork

\* ref Reference to a VLAN that is included in the NmNetwork

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

0..1 ref This reference identifies the state management state

that wants to interact with state management.

request that is involved in the interaction with the network

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

Management and Platform Health Management reports to State Management if the Process terminates unexpectedly or violates its supervision. It shall give further error information for error recovery.

4

<span id="page-100-4"></span>**Table A.7: NmStateRequestEnum**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

<span id="page-100-1"></span>**Table A.8: PortInterface**

*Note* This meta-class has the ability to describe the value of a execution error along with a documentation of its

<span id="page-100-2"></span>executionError PositiveInteger 0..1 attr This attribute defines the numeric value which Execution

<span id="page-100-0"></span>**Table A.9: ProcessExecutionError**

5

101 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

*CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, FirewallStateSwitchInterface, *IdsmAbstractPort Interface*, LogAndTraceInterface, ModeSwitchInterface, NetworkManagementPortInterface, *Persistency Interface*, *PlatformHealthManagementInterface*, [ServiceInterface,](#page-100-0) *[StateManagementPortInterface](#page-103-3)*,

<span id="page-100-3"></span>SymbolProps \* aggr This represents the SymbolProps used for the definition

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=namespace.shortName

noCom This literal represents that case that no communication should be possible.

atp.EnumerationLiteralIndex=0

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Enumeration* **NmStateRequestEnum**

*Class PortInterface* (abstract)

**Tags:**

TriggerInterface

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Attribute Type Mult. Kind Note*

methods, events and fields.

**Tags:** atp.recommendedPackage=ProcessExecutionErrors

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=ServiceInterfaces

*Aggregated by* ARPackage.element

*Class* **ProcessExecutionError**

*Aggregated by* ARPackage.element

*Class* **ServiceInterface**

semantics.

namespace (ordered)

atp.Status=draft

4

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-100-4)*, *Referrable*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

field Field \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

<span id="page-101-0"></span>**Table A.10: ServiceInterface**

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

5

102 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeployment*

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

*Class* **ServiceInterface**

*Aggregated by* ARPackage.element

*Class* **SmInteractsWithNmMapping**

atp.Status=draft

atp.recommendedPackage=FCInteractions

*Element*, *UploadablePackageElement*

**Tags:**

*Aggregated by* ARPackage.element

*Attribute Type Mult. Kind Note*

0..1 ref This reference identifies the action item with which the

\* aggr This represents the collection of action items in the context of the action item list. **Tags:** atp.Status=draft

> referencing action list applies. **Tags:** atp.Status=draft

**InstanceRef implemented by:** ModeDeclarationInState

ManagementStateNotificationInstanceRef

management.

management.

[NmNetworkHandle](#page-99-0) 0..1 ref This reference identifies the network management handle

[ManagementSleepActionItem,](#page-104-1) [StateManagementStateMachineActionItem,](#page-104-0) [StateManagementSync](#page-105-2)

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

state management wants to interact with network

that is affected by the interaction with the state

4

<span id="page-102-1"></span>**Table A.11: SmInteractsWithNmMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This meta-class represents an action item that is executed in response to a state change.

*Subclasses* [StateManagementNmActionItem,](#page-103-2) [StateManagementSetFunctionGroupStateActionItem,](#page-103-1) [State](#page-104-1)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This meta-class represents the ability to define an action list that is associated with a state of a state

affectedState [ModeDeclaration](#page-98-1) 0..1 iref This reference identifies the state for which the

**Table A.13: StateManagementActionList**

103 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-102-0"></span>**Table A.12: StateManagementActionItem**

*Class* **SmInteractsWithNmMapping**

actionItem [StateManagementNm](#page-103-2) [ActionItem](#page-103-2)

nmNetwork Handle

actionItem (ordered)

*Attribute Type Mult. Kind Note*

*Class StateManagementActionItem* (abstract)

**Tags:** atp.Status=draft

[ActionItem](#page-105-2) *Aggregated by* [StateManagementActionList.](#page-102-0)[actionItem](#page-102-2)

*Class* **StateManagementActionList**

machine.

**Tags:** atp.Status=draft

<span id="page-102-2"></span>[StateManagement](#page-102-1) [ActionItem](#page-102-1)

*Base ARObject*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *Referrable Aggregated by* StateManagementModuleInstantiation.actionItemList *Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note* – – – – –

*Class* **StateManagementErrorCompareRule**

<span id="page-103-0"></span>**Tags:** atp.Status=draft

*Aggregated by* StateManagementCompareFormula.part

*Class* **StateManagementNmActionItem**

**Tags:** atp.Status=draft

*Aggregated by* [StateManagementActionList.](#page-102-0)[actionItem](#page-102-2)

*Class StateManagementPortInterface* (abstract)

**Tags:** atp.Status=draft

*Attribute Type Mult. Kind Note* – – – – –

*Class* **StateManagementSetFunctionGroupStateActionItem**

*Aggregated by* ARPackage.element

group.

**Tags:** atp.Status=draft

*Aggregated by* [StateManagementActionList.](#page-102-0)[actionItem](#page-102-2)

*Attribute Type Mult. Kind Note*

<span id="page-103-4"></span>nmState Request

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement

*Base ARObject*, *StateManagementCompareCondition*, *StateManagementCompareFormulaPart*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement

*Base ARObject*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *Referrable*, *[StateManagementActionItem](#page-102-1)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Subclasses StateManagementNotificationInterface*, *StateManagementRequestInterface*

management on the AUTOSAR adaptive platform.

*Note* This abstract class acts as a base class for PortInterfaces that are used in the context of state

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-100-4)*, *Referrable*

**Table A.16: StateManagementPortInterface**

*Note* This meta-class represents a state management action item to set a specific state in a specific function

<span id="page-103-1"></span>5

104 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement

*Base ARObject*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *Referrable*, *[StateManagementActionItem](#page-102-1)*

*Note* This meta-class represents the configuration of a compare rule for the processing of an error submission.

<span id="page-103-2"></span>**Table A.14: StateManagementErrorCompareRule**

*Note* This meta-class represents a state management action item to interact with the network management.

**Table A.15: StateManagementNmActionItem**

[NmStateRequestEnum](#page-99-1) 0..1 attr This attribute defines the target network management

<span id="page-103-3"></span>**Tags:** atp.Status=draft

state that is requested by state management.

function group state switch shall be communicated.

**InstanceRef implemented by:** RPortPrototypeIn

become active after the action step terminates. **InstanceRef implemented by:** FunctionGroupStateIn

execution of the StateManagementActionItemList is

initial state of the context ModeDeclarationGroup Prototype and the corresponding reference Mode DeclarationGroup.initialMode shall be ignored.

ManagementStateNotificationInstanceRef

0..1 ref This reference identifies the state machine that shall be

0..1 ref This reference identifies the state machine that shall be

**InstanceRef implemented by:** ModeDeclarationInState

started when the enclosing action list item is executed.

stopped when the enclosing action list item is executed.

**Tags:** atp.Status=draft

ExecutableInstanceRef

<span id="page-104-1"></span>FunctionGroupSetInstanceRef

<span id="page-104-0"></span>supposed to go to sleep. **Tags:** atp.Status=draft

[ModeDeclaration](#page-98-1) 0..1 iref The referenced ModeDeclaration shall be considered the

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[ModeDeclaration](#page-98-1) 0..1 iref This reference identifies the funtion group step that shall

4

rPortPrototype RPortPrototype 0..1 iref This reference identifies the PortPrototype over which the

**Table A.17: StateManagementSetFunctionGroupStateActionItem**

*Note* This action item can be used to universally implement afterrun. One specific use case for afterrun comes

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement

*Base ARObject*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *Referrable*, *[StateManagementActionItem](#page-102-1)*

sleepTime TimeValue 0..1 attr This attribute represents the amount of time that the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This meta-class represents a state management action item to start or stop a state machine.

*Base ARObject*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *Referrable*, *[StateManagementActionItem](#page-102-1)*

**Table A.18: StateManagementSleepActionItem**

**Table A.19: StateManagementStateMachineActionItem**

105 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Class* **StateManagementSetFunctionGroupStateActionItem**

up in the context of network management.

*Class* **StateManagementSleepActionItem**

**Tags:** atp.Status=draft

*Aggregated by* [StateManagementActionList.](#page-102-0)[actionItem](#page-102-2)

*Attribute Type Mult. Kind Note*

*Class* **StateManagementStateMachineActionItem**

**Tags:** atp.Status=draft

*Aggregated by* [StateManagementActionList.](#page-102-0)[actionItem](#page-102-2)

[ModeDeclarationGroup](#page-98-0)

[ModeDeclarationGroup](#page-98-0)

[Prototype](#page-98-0)

[Prototype](#page-98-0)

*Attribute Type Mult. Kind Note*

setFunction GroupState

overrideInitial State

startState Machine

stopState Machine

*Class* **StateManagementStateNotification**

<span id="page-105-1"></span>stateMachine [ModeDeclarationGroup](#page-98-0) [Prototype](#page-98-0)

stateRequest Port

**Tags:** atp.Status=draft

*Class StateManagementStateRequest* (abstract)

**Tags:** atp.Status=draft

*Aggregated by* StateManagementModuleInstantiation.request *Attribute Type Mult. Kind Note*

*Class* **StateManagementSyncActionItem**

**Tags:** atp.Status=draft

*Aggregated by* [StateManagementActionList.](#page-102-0)[actionItem](#page-102-2)

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *Referrable Subclasses* StateManagementRequestError, StateManagementRequestTrigger

*Aggregated by* StateManagementModuleInstantiation.notification *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement

*Base ARObject*, *AtpClassifier*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *Referrable*

*Note* This meta-class represents the ability to formalize state notifications on the AUTOSAR adaptive platform.

notificationPort PPortPrototype 0..1 iref This instanceRef identifies the PPortPrototype over which

**Table A.20: StateManagementStateNotification**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This abstract class serves as the base class for state requests on the AUTOSAR adaptive platform.

<span id="page-105-0"></span>the notification is to be conveyed.

<span id="page-105-3"></span>0..1 aggr This aggregation represents the existence of an actual

**InstanceRef implemented by:** PPortPrototypeIn

software that is issuing the request for state change.

**InstanceRef implemented by:** RPortPrototypeIn

**Tags:** atp.Status=draft

ExecutableInstanceRef

state machine. **Tags:** atp.Status=draft

RPortPrototype 0..1 iref This represents the RPortPrototype in the application

**Table A.21: StateManagementStateRequest**

**Table A.22: StateManagementSyncActionItem**

106 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement *Note* This meta-class represents a state management action item to synchronize state machines.

*Base ARObject*, *[Identifiable](#page-96-1)*, *MultilanguageReferrable*, *Referrable*, *[StateManagementActionItem](#page-102-1)*

**Tags:** atp.Status=draft

<span id="page-105-2"></span>ExecutableInstanceRef

*Class* **StateManagementTriggerCompareRule**

**Tags:** atp.Status=draft

*Aggregated by* StateManagementCompareFormula.part

assumed CurrentState

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::StateManagement

*Base ARObject*, *StateManagementCompareCondition*, *StateManagementCompareFormulaPart*

*Note* This meta-class represents the configuration of a compare rule for the processing of a trigger request.

**Table A.23: StateManagementTriggerCompareRule**

107 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[ModeDeclaration](#page-98-1) 0..1 iref This reference denotes the assumed current state for the

**Tags:** atp.Status=draft

<span id="page-106-0"></span>given compare rule for trigger values.

ManagementStateNotificationInstanceRef

**InstanceRef implemented by:** ModeDeclarationInState

<span id="page-107-0"></span>**B Demands and constraints on Base Software**

There are no special demands of [State Management](#page-9-0) for the Base Software on which

108 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**(normative)**

the [AUTOSAR Adaptive Platform](#page-9-2) is running on.

<span id="page-108-0"></span>**C Platform Extension Interfaces (normative)**

There are currently no extensions for [State Management](#page-9-0) foreseen.

109 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-109-0"></span>**D Not implemented requirements**

*Upstream requirements:* RS\_AP\_00134, RS\_AP\_00153, RS\_AP\_00144, RS\_AP\_00145, RS\_-

dThese requirements are not implemented as they are not within the scope of this

110 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

00141, RS\_AP\_00138, RS\_AP\_00139

AP\_00146, RS\_AP\_00147, RS\_AP\_00127, RS\_AP\_00143, RS\_AP\_- 00129, RS\_AP\_00135, RS\_AP\_00136, RS\_AP\_00137, RS\_AP\_00140, RS\_AP\_00148, RS\_AP\_00155, RS\_AP\_00128, RS\_AP\_00114, RS\_- AP\_00151, RS\_AP\_00154, RS\_AP\_00116, RS\_AP\_00124, RS\_AP\_-

<span id="page-109-1"></span>**[SWS\_SM\_NA] Not applicable requirements**

release.c

<span id="page-110-0"></span>**E History of Constraints and Specification Items**

**AUTOSAR Release R23-11 and R24-11**

<span id="page-110-2"></span>**E.1.1 Added Specification Items in R24-11**

[\[SWS\\_SM\\_00031\]](#page-25-2) Nested recovery handling [\[SWS\\_SM\\_00210\]](#page-26-0) Active update session [\[SWS\\_SM\\_00211\]](#page-29-1) ResetMachine notification

[\[SWS\\_SM\\_00030\]](#page-24-1) RecoveryHandler can not be handled

[\[SWS\\_SM\\_00212\]](#page-29-2) Default value for ResetMachineNotifier [\[SWS\\_SM\\_00213\]](#page-27-3) UpdateRequest method call rejection

[\[SWS\\_SM\\_00661\]](#page-71-1) Set ResetMachineNotifier to kRejected [\[SWS\\_SM\\_00662\]](#page-74-0) Set ResetMachineNotifier to kSuccessful [\[SWS\\_SM\\_00663\]](#page-74-1) Set ResetMachineNotifier to kFailed

[\[SWS\\_SM\\_00665\]](#page-35-1) StateMachineNotification service interface

[\[SWS\\_SM\\_00666\]](#page-42-4) Nested recovery

[\[SWS\\_SM\\_00651\]](#page-52-2) Processing StopStateMachine ActionListItem [\[SWS\\_SM\\_00654\]](#page-62-0) StateMachine marked as "ImpactedByUpdate"

[\[SWS\\_SM\\_00656\]](#page-76-2) Unmark "ImpactedByUpdate" from StateMachine [\[SWS\\_SM\\_00657\]](#page-72-0) Transition to StateMachine State ContinueUpdate

**Number Heading**

links in the document.

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-110-1"></span>**E.1 Constraint and Specification Item Changes between**

[\[SWS\\_SM\\_00650\]](#page-43-2) StateMachine service interface RequestTransition - transition failed

[\[SWS\\_SM\\_00658\]](#page-71-0) Transition to Restart state for StateMachine of type Controller

[\[SWS\\_SM\\_00655\]](#page-63-0) Indirect marking of StateMachine of type Controller as "ImpactedByUpdate"

[\[SWS\\_SM\\_00659\]](#page-61-2) Set ResetMachineNotifier to its default value when update session starts [\[SWS\\_SM\\_00660\]](#page-76-3) Set ResetMachineNotifier to default value when stopping update session

[\[SWS\\_SM\\_00664\]](#page-63-1) StateMachine error reaction of StateMachines "ImpactedByUpdate"

[\[SWS\\_SM\\_91020\]](#page-81-2) Definition of ImplementationDataType StateMachineStateNameType

5

111 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[\[SWS\\_SM\\_91027\]](#page-82-3) Definition of ImplementationDataType UpdateStatusType [\[SWS\\_SM\\_91028\]](#page-89-0) Definition of ServiceInterface StateMachineNotification [\[SWS\\_SM\\_91100\]](#page-84-0) Definition of Method UpdateRequest.ResetMachine

[\[SWS\\_SM\\_91101\]](#page-84-1) Definition of Method UpdateRequest.StopUpdateSession [\[SWS\\_SM\\_91102\]](#page-85-0) Definition of Method UpdateRequest.RequestUpdateSession

4

**Table E.1: Added Specification Items in R24-11**

[\[SWS\\_SM\\_00603\]](#page-42-1) StateMachine service interface RequestTransition - not allowed transition [\[SWS\\_SM\\_00604\]](#page-42-2) StateMachine service interface RequestTransition - invalid transition [\[SWS\\_SM\\_00605\]](#page-42-3) StateMachine service interface RequestTransition - recovery ongoing

StateMachine error notification reaction of StateMachines not "ImpactedBy

ActionListItem "Start StateMachine" without parameter, StateMachine is not

ActionListItem "Start StateMachine" - without parameter, StateMachine is

ActionListItem "Stop StateMachine" processing - StateMachine is not

5

112 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[\[SWS\\_SM\\_91103\]](#page-85-1) Definition of Method UpdateRequest.PrepareUpdate [\[SWS\\_SM\\_91104\]](#page-86-0) Definition of Method UpdateRequest.VerifyUpdate [\[SWS\\_SM\\_91105\]](#page-86-1) Definition of Method UpdateRequest.PrepareRollback [\[SWS\\_SM\\_91106\]](#page-84-2) Definition of Field UpdateRequest.ResetMachineNotifier [\[SWS\\_SM\\_91107\]](#page-88-4) Definition of Method StateMachineService.RequestTransition [\[SWS\\_SM\\_91108\]](#page-91-4) Definition of Field UpdateAllowedService.UpdateAllowed [\[SWS\\_SM\\_91109\]](#page-89-1) Definition of Field StateMachineNotification.CurrentState

<span id="page-111-0"></span>**E.1.2 Changed Specification Items in R24-11**

[\[SWS\\_SM\\_00209\]](#page-26-1) Preventing multiple update sessions

[\[SWS\\_SM\\_00600\]](#page-35-0) StateMachineService interface

Update"

[\[SWS\\_SM\\_00607\]](#page-43-1) StateMachine transition execution [\[SWS\\_SM\\_00608\]](#page-46-0) ActionListItem - Function Group State

running

running

already running

[\[SWS\\_SM\\_00614\]](#page-52-0) ActionListItem "Stop StateMachine" processing

[\[SWS\\_SM\\_00616\]](#page-57-0) CurrentState value during StateMachine State transition

[\[SWS\\_SM\\_00609\]](#page-46-1) ActionList processing order [\[SWS\\_SM\\_00610\]](#page-46-2) processing SYNC ActionListItem

[\[SWS\\_SM\\_00611\]](#page-46-3) processing ActionListItem

[\[SWS\\_SM\\_00602\]](#page-42-0) StateMachine ErrorRecoveryOngoing flag reset

[\[SWS\\_SM\\_00606\]](#page-43-0) Canceling ongoing state transition of StateMachine

**Number Heading**

**Number Heading**

[\[SWS\\_SM\\_00601\]](#page-41-0)

[\[SWS\\_SM\\_00612\]](#page-50-0)

[\[SWS\\_SM\\_00613\]](#page-50-1)

[\[SWS\\_SM\\_00615\]](#page-52-1)

[\[SWS\\_SM\\_00203\]](#page-25-1) Start update session [\[SWS\\_SM\\_00204\]](#page-27-1) Persist session status

[\[SWS\\_SM\\_00400\]](#page-30-1) Execution Management

4

ActionListItem "Start StateMachine" with parameter, StateMachine is not

ActionListItem "Start StateMachine" - with parameter, StateMachine is

Only Process controlling StateMachine of type Controller can provide

Shutdown of affected StateMachines during a call to PrepareRollback

[\[SWS\\_SM\\_00617\]](#page-57-1) CurrentState value after StateMachine State transition

[\[SWS\\_SM\\_00620\]](#page-44-0) StateMachine transition - NetworkHandle goes to FullCom [\[SWS\\_SM\\_00621\]](#page-44-1) StateMachine transition - NetworkHandle goes to NoCom

[\[SWS\\_SM\\_00627\]](#page-64-0) Evaluation of NetworkHandle changes during an update session

[\[SWS\\_SM\\_00628\]](#page-67-0) Evaluation of NetworkHandle changes for StateMachine of type Controller

[\[SWS\\_SM\\_00634\]](#page-65-0) Shutdown of affected StateMachines during a call to PrepareUpdate method

[\[SWS\\_SM\\_00618\]](#page-36-1) StateMachine service interfaces - Offer [\[SWS\\_SM\\_00619\]](#page-36-2) StateMachine service interfaces - StopOffer

running

[\[SWS\\_SM\\_00624\]](#page-54-1) ActionListItem - Sleep

[\[SWS\\_SM\\_00630\]](#page-61-0) Rejection of update session [\[SWS\\_SM\\_00631\]](#page-61-1) Acceptance of update session

[\[SWS\\_SM\\_00635\]](#page-65-1) Failing to prepare for update

[\[SWS\\_SM\\_00636\]](#page-65-2) Successful preparation for update

method [\[SWS\\_SM\\_00644\]](#page-70-2) Failing to prepare for rollback

[\[SWS\\_SM\\_00645\]](#page-70-3) Successful preparation for rollback

[\[SWS\\_SM\\_00648\]](#page-37-0) StateMachine of type Controller start

[\[SWS\\_SM\\_00646\]](#page-76-0) Transition Controller to AfterUpdate state

[\[SWS\\_SM\\_91017\]](#page-83-2) Definition of ServiceInterface UpdateRequest

already running

[\[SWS\\_SM\\_00625\]](#page-55-0) ActionListItem - SetNetworkHandle FullCom [\[SWS\\_SM\\_00626\]](#page-55-1) ActionListItem - SetNetworkHandle NoCom

UpdateRequest interface

[\[SWS\\_SM\\_00633\]](#page-64-1) Transition affected StateMachines to PrepareUpdate state

[\[SWS\\_SM\\_00638\]](#page-66-0) Transition affected StateMachines to VerifyUpdate state

[\[SWS\\_SM\\_00642\]](#page-70-0) Transition affected StateMachines to PrepareRollback state

[\[SWS\\_SM\\_00647\]](#page-76-1) Enabling RequestTransition method after StopUpdateSession call

[\[SWS\\_SM\\_00649\]](#page-64-2) Block RequestTransition method during an update session [\[SWS\\_SM\\_91010\]](#page-94-2) Definition of Application Error Domain of functional cluster SM [\[SWS\\_SM\\_91016\]](#page-83-3) Definition of Port UpdateRequest provided by functional cluster SM

[\[SWS\\_SM\\_91018\]](#page-80-3) Definition of ImplementationDataType FunctionGroupListType [\[SWS\\_SM\\_91019\]](#page-80-4) Definition of ImplementationDataType FunctionGroupNameType

5

113 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[\[SWS\\_SM\\_00639\]](#page-67-1) Unsuccessful verification of updated software [\[SWS\\_SM\\_00640\]](#page-67-2) Successful verification of updated software

**Number Heading**

[\[SWS\\_SM\\_00622\]](#page-50-2)

[\[SWS\\_SM\\_00623\]](#page-50-3)

[\[SWS\\_SM\\_00629\]](#page-60-0)

[\[SWS\\_SM\\_00643\]](#page-70-1)

4

[\[SWS\\_SM\\_91021\]](#page-88-2) Definition of Port StateMachineService provided by functional cluster SM

[\[SWS\\_SM\\_91024\]](#page-91-2) Definition of Port UpdateAllowedService provided by functional cluster SM

**Table E.2: Changed Specification Items in R24-11**

[\[SWS\\_SM\\_91022\]](#page-88-3) Definition of ServiceInterface StateMachineService

[\[SWS\\_SM\\_91025\]](#page-91-3) Definition of ServiceInterface UpdateAllowedService

<span id="page-113-0"></span>**E.1.3 Deleted Specification Items in R24-11**

[SWS\_SM\_00001] Available Function Group (states) [SWS\_SM\_00005] Function Group Calibration Support [SWS\_SM\_00006] Function Group Calibration Support

[SWS\_SM\_00020] InternalState Propagation [SWS\_SM\_00021] InternalState Influence [SWS\_SM\_00101] Diagnostic Reset

[SWS\_SM\_00106] Enabling of rapid shutdown [SWS\_SM\_00107] Disabling of rapid shutdown [SWS\_SM\_00300] NetworkHandle Configuration [SWS\_SM\_00301] NetworkHandle Registration

[SWS\_SM\_00304] Network Afterrun

[SWS\_SM\_00302] NetworkHandle to FunctionGroupState [SWS\_SM\_00303] FunctionGroupState to NetworkHandle

[SWS\_SM\_00500] Virtualized/hierarchical State Management

cluster SM [SWS\_SM\_91007] Definition of ServiceInterface TriggerIn [SWS\_SM\_91008] Definition of ServiceInterface TriggerOut

[SWS\_SM\_00501] Virtualized/hierarchical State Management internal State [SWS\_SM\_00632] Block RequestState method after PrepareUpdate call [SWS\_SM\_00637] Block RequestState method after VerifyUpdate call [SWS\_SM\_00641] Block RequestState method after PrepareRollback call

[SWS\_SM\_91001] Definition of Port TriggerIn\_{State} provided by functional cluster SM [SWS\_SM\_91002] Definition of Port TriggerOut\_{State} provided by functional cluster SM [SWS\_SM\_91003] Definition of Port TriggerInOut\_{State} provided by functional cluster SM [SWS\_SM\_91004] Definition of Port NetworkState\_{NetworkHandle} required by functional

5

114 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[\[SWS\\_SM\\_91026\]](#page-82-2) Definition of ImplementationDataType UpdateAllowedType

[\[SWS\\_SM\\_91023\]](#page-81-3) Definition of ImplementationDataType TransitionRequestType

**Number Heading**

**Number Heading**

4

**Table E.3: Deleted Specification Items in R24-11**

NmNetworkHandle shall only be controlled by single StateMachine

Existence of StateMachine State AfterUpdate for StateMachine of type Controller

Existence of StateMachine State Restart for StateMachine of type Controller

Existence of MachineFG Restart in StateMachine State Restart

**Table E.4: Added Constraints in R24-11**

115 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

Forbidden usage of "inTransition" as a StateMachine State

Existence of StateMachine State ContinueUpdate

Existence of StateMachine of type Controller

Completeness of controlled NmNetworkHandles

Configurable Namespace

**Number Heading**

**Number Heading**

[\[SWS\\_SM\\_-](#page-39-1) [CONSTR\\_-](#page-39-1) [00024\]](#page-39-1)

[\[SWS\\_SM\\_-](#page-55-2) [CONSTR\\_-](#page-55-2) [00025\]](#page-55-2)

[\[SWS\\_SM\\_-](#page-58-1) [CONSTR\\_-](#page-58-1) [00026\]](#page-58-1)

[\[SWS\\_SM\\_-](#page-71-2) [CONSTR\\_-](#page-71-2) [00027\]](#page-71-2)

[\[SWS\\_SM\\_-](#page-72-1) [CONSTR\\_-](#page-72-1) [00028\]](#page-72-1)

[\[SWS\\_SM\\_-](#page-70-4) [CONSTR\\_-](#page-70-4) [00029\]](#page-70-4)

[\[SWS\\_SM\\_-](#page-70-5) [CONSTR\\_-](#page-70-5) [00030\]](#page-70-5)

[\[SWS\\_SM\\_-](#page-36-3) [CONSTR\\_-](#page-36-3) [00031\]](#page-36-3)

[\[SWS\\_SM\\_-](#page-49-1) [CONSTR\\_-](#page-49-1) [00032\]](#page-49-1)

[\[SWS\\_SM\\_-](#page-95-3) [CONSTR\\_-](#page-95-3) [00033\]](#page-95-3)

<span id="page-114-0"></span>**E.1.4 Added Constraints in R24-11**

[SWS\_SM\_91009] Definition of ServiceInterface TriggerInOut

Existence of StateMachine Off state

<span id="page-115-0"></span>**E.1.5 Changed Constraints in R24-11**

Controller

Existence of State Management

ActionItems in initial StateMachine State

Handling of non-mapped ExecutionError

Completeness of controlled Function Groups

Completeness of controlled StateMachines

Limitations of managed FunctionGroups

Upper multiplicity of UpdateRequest interface

Existence of StateMachine PrepareUpdate state

Existence of StateMachine VerifyUpdate state

Existence of StateMachine PrepareRollback state

**Table E.5: Changed Constraints in R24-11**

116 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

ActionListItems allowed in the "Off" state of a StateMachine of type Agent

ActionListItem "Function Group State" in ActionLists of StateMachine in the

Usage of ActionListItem "StartStateMachine" and "StopStateMachine"

Function Group shall only be controlled by single StateMachine

**Number Heading**

[\[SWS\\_SM\\_-](#page-95-4) [CONSTR\\_-](#page-95-4) [00001\]](#page-95-4)

[\[SWS\\_SM\\_-](#page-35-2) [CONSTR\\_-](#page-35-2) [00010\]](#page-35-2)

[\[SWS\\_SM\\_-](#page-39-2) [CONSTR\\_-](#page-39-2) [00011\]](#page-39-2)

[\[SWS\\_SM\\_-](#page-40-1) [CONSTR\\_-](#page-40-1) [00013\]](#page-40-1)

[\[SWS\\_SM\\_-](#page-41-1) [CONSTR\\_-](#page-41-1) [00014\]](#page-41-1)

[\[SWS\\_SM\\_-](#page-48-0) [CONSTR\\_-](#page-48-0) [00015\]](#page-48-0)

[\[SWS\\_SM\\_-](#page-50-4) [CONSTR\\_-](#page-50-4) [00016\]](#page-50-4)

[\[SWS\\_SM\\_-](#page-37-1) [CONSTR\\_-](#page-37-1) [00017\]](#page-37-1)

[\[SWS\\_SM\\_-](#page-38-0) [CONSTR\\_-](#page-38-0) [00018\]](#page-38-0)

[\[SWS\\_SM\\_-](#page-50-5) [CONSTR\\_-](#page-50-5) [00019\]](#page-50-5)

[\[SWS\\_SM\\_-](#page-60-1) [CONSTR\\_-](#page-60-1) [00020\]](#page-60-1)

[\[SWS\\_SM\\_-](#page-63-2) [CONSTR\\_-](#page-63-2) [00021\]](#page-63-2)

[\[SWS\\_SM\\_-](#page-66-1) [CONSTR\\_-](#page-66-1) [00022\]](#page-66-1)

[\[SWS\\_SM\\_-](#page-69-0) [CONSTR\\_-](#page-69-0) [00023\]](#page-69-0)

<span id="page-116-0"></span>**E.1.6 Deleted Constraints in R24-11**

Stop running StateMachines in the final state of a StateMachine

**Table E.6: Deleted Constraints in R24-11**

<span id="page-116-1"></span>**E.2 Constraint and Specification Item Changes between**

ActionListItem "Start StateMachine" with parameter, StateMachine is not

ActionListItem "Start StateMachine" - with parameter, StateMachine is

Evaluation of NetworkHandle changes for [StateMachine](#page-8-2) of type

Only Process controlling StateMachine of type Controller can provide

**AUTOSAR Release R22-11 and R23-11**

[\[SWS\\_SM\\_00620\]](#page-44-0) StateMachine transition - NetworkHandle goes to FullCom [\[SWS\\_SM\\_00621\]](#page-44-1) StateMachine transition - NetworkHandle goes to NoCom

[\[SWS\\_SM\\_00627\]](#page-64-0) Evaluation of NetworkHandle changes during VerifyUpdate state

[\[SWS\\_SM\\_00634\]](#page-65-0) Shutdown of affected StateMachines during a call to PrepareUpdate method

5

117 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-116-2"></span>**E.2.1 Added Specification Items in R23-11**

[\[SWS\\_SM\\_00618\]](#page-36-1) StateMachine service interface - Offer [\[SWS\\_SM\\_00619\]](#page-36-2) StateMachine service interface - StopOffer

running

[\[SWS\\_SM\\_00624\]](#page-54-1) ActionListItem - Sleep

already running

[Controller](#page-9-9)

[\[SWS\\_SM\\_00630\]](#page-61-0) Rejection of update session [\[SWS\\_SM\\_00631\]](#page-61-1) Acceptance of update session

[\[SWS\\_SM\\_00635\]](#page-65-1) Failing to prepare for update

[\[SWS\\_SM\\_00636\]](#page-65-2) Successful preparation for update

UpdateRequest interface

[SWS\_SM\_00632] Block RequestState method after PrepareUpdate call [\[SWS\\_SM\\_00633\]](#page-64-1) Transition affected StateMachines to PrepareUpdate state

[SWS\_SM\_00637] Block RequestState method after VerifyUpdate call [\[SWS\\_SM\\_00638\]](#page-66-0) Transition affected StateMachines to VerifyUpdate state

[\[SWS\\_SM\\_00625\]](#page-55-0) ActionListItem - SetNetworkHandle FullCom [\[SWS\\_SM\\_00626\]](#page-55-1) ActionListItem - SetNetworkHandle NoCom

**Number Heading**

[\[SWS\\_SM\\_00622\]](#page-50-2)

[\[SWS\\_SM\\_00623\]](#page-50-3)

[\[SWS\\_SM\\_00628\]](#page-67-0)

[\[SWS\\_SM\\_00629\]](#page-60-0)

**Number Heading**

[SWS\_SM\_- CONSTR\_- 00012]

4

Shutdown of affected StateMachines during a call to PrepareRollback

ActionListItem "Start StateMachine" without parameter, StateMachine is not

ActionListItem "Start StateMachine" - without parameter, StateMachine is

[\[SWS\\_SM\\_00639\]](#page-67-1) Unsuccessful verification of updated software [\[SWS\\_SM\\_00640\]](#page-67-2) Successful verification of updated software

method [\[SWS\\_SM\\_00644\]](#page-70-2) Failing to prepare for rollback

[\[SWS\\_SM\\_00645\]](#page-70-3) Successful preparation for rollback

[\[SWS\\_SM\\_00648\]](#page-37-0) StateMachine of type Controller start

<span id="page-117-0"></span>**E.2.2 Changed Specification Items in R23-11**

**Number Heading**

[\[SWS\\_SM\\_00612\]](#page-50-0)

[\[SWS\\_SM\\_00613\]](#page-50-1)

[\[SWS\\_SM\\_00202\]](#page-27-0) Reset Execution [\[SWS\\_SM\\_00203\]](#page-25-1) Start update session [\[SWS\\_SM\\_00205\]](#page-27-2) Stop update session [\[SWS\\_SM\\_00206\]](#page-28-0) prepare update [\[SWS\\_SM\\_00207\]](#page-28-1) prepare verify [\[SWS\\_SM\\_00208\]](#page-28-2) prepare rollback

[\[SWS\\_SM\\_00400\]](#page-30-1) Execution Management

[\[SWS\\_SM\\_00401\]](#page-31-0) Execution Management Results [\[SWS\\_SM\\_00600\]](#page-35-0) StateMachine service interface

running

already running

[\[SWS\\_SM\\_91017\]](#page-83-2) Definition of ServiceInterface UpdateRequest

[\[SWS\\_SM\\_91010\]](#page-94-2) Definition of Application Error Domain of functional cluster SM

5

118 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[SWS\_SM\_00641] Block RequestState method after PrepareRollback call [\[SWS\\_SM\\_00642\]](#page-70-0) Transition affected StateMachines to PrepareRollback state

[\[SWS\\_SM\\_00646\]](#page-76-0) Restoring the last known state after update session

[\[SWS\\_SM\\_00649\]](#page-64-2) Block RequestState method in VerifyUpdate state

[\[SWS\\_SM\\_91025\]](#page-91-3) Definition of ServiceInterface UpdateAllowedService

[\[SWS\\_SM\\_91026\]](#page-82-2) Definition of ImplementationDataType UpdateAllowedType

[\[SWS\\_SM\\_00647\]](#page-76-1) Enabling RequestState method after StopUpdateSession call

[\[SWS\\_SM\\_91024\]](#page-91-2) Definition of Port UpdateAllowedService provided by functional cluster SM

**Table E.7: Added Specification Items in R23-11**

**Number Heading**

[\[SWS\\_SM\\_00643\]](#page-70-1)

4

**Table E.8: Changed Specification Items in R23-11**

**Table E.9: Deleted Specification Items in R23-11**

ActionListItem "Function Group State" in ActionLists of StateMachine in the

Usage of ActionListItem "StartStateMachine" and "StopStateMachine"

5

119 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[\[SWS\\_SM\\_91022\]](#page-88-3) Definition of ServiceInterface StateMachineService

**Number Heading**

**Number Heading**

<span id="page-118-1"></span>**E.2.4 Added Constraints in R23-11**

Controller

Limitations of managed FunctionGroups

Upper multiplicity of UpdateRequest interface

Existence of StateMachine PrepareUpdate state

Existence of StateMachine VerifyUpdate state

**Number Heading**

[\[SWS\\_SM\\_-](#page-37-1) [CONSTR\\_-](#page-37-1) [00017\]](#page-37-1)

[\[SWS\\_SM\\_-](#page-38-0) [CONSTR\\_-](#page-38-0) [00018\]](#page-38-0)

[\[SWS\\_SM\\_-](#page-50-5) [CONSTR\\_-](#page-50-5) [00019\]](#page-50-5)

[\[SWS\\_SM\\_-](#page-60-1) [CONSTR\\_-](#page-60-1) [00020\]](#page-60-1)

[\[SWS\\_SM\\_-](#page-63-2) [CONSTR\\_-](#page-63-2) [00021\]](#page-63-2)

[\[SWS\\_SM\\_-](#page-66-1) [CONSTR\\_-](#page-66-1) [00022\]](#page-66-1)

[SWS\_SM\_91011] [SWS\_SM\_91012] [SWS\_SM\_91013] [SWS\_SM\_91014] [SWS\_SM\_91015] [\[SWS\\_SM\\_91020\]](#page-81-2)

<span id="page-118-0"></span>**E.2.3 Deleted Specification Items in R23-11**

4

**Table E.10: Added Constraints in R23-11**

<span id="page-119-2"></span>**E.3 Constraint and Specification Item Changes between**

[\[SWS\\_SM\\_00603\]](#page-42-1) StateMachine service interface RequestState - not allowed transition [\[SWS\\_SM\\_00604\]](#page-42-2) StateMachine service interface RequestState - invalid transition [\[SWS\\_SM\\_00605\]](#page-42-3) StateMachine service interface RequestState - recovery ongoing

ActionListItem "Start StateMachine" processing - StateMachine is already

5

120 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**AUTOSAR Release R21-11 and R22-11**

Existence of StateMachine PrepareRollback state

**Number Heading**

<span id="page-119-0"></span>**E.2.5 Changed Constraints in R23-11**

<span id="page-119-1"></span>**E.2.6 Deleted Constraints in R23-11**

<span id="page-119-3"></span>**E.3.1 Added Specification Items in R22-11**

[\[SWS\\_SM\\_00600\]](#page-35-0) StateMachine service interface

[\[SWS\\_SM\\_00607\]](#page-43-1) StateMachine transition execution [\[SWS\\_SM\\_00608\]](#page-46-0) ActionListItem - Function Group State

running

[\[SWS\\_SM\\_00609\]](#page-46-1) ActionList processing order [\[SWS\\_SM\\_00610\]](#page-46-2) processing SYNC ActionListItem

[\[SWS\\_SM\\_00611\]](#page-46-3) processing ActionListItem

[\[SWS\\_SM\\_00613\]](#page-50-1)

[\[SWS\\_SM\\_00601\]](#page-41-0) StateMachine error notification reaction

[\[SWS\\_SM\\_00602\]](#page-42-0) StateMachine ErrorRecoveryOngoing flag reset

[\[SWS\\_SM\\_00606\]](#page-43-0) Canceling ongoing state transition of StateMachine

[\[SWS\\_SM\\_00612\]](#page-50-0) ActionListItem "Start StateMachine" processing

[\[SWS\\_SM\\_00614\]](#page-52-0) ActionListItem "Stop StateMachine" processing

**Number Heading**

[\[SWS\\_SM\\_-](#page-69-0) [CONSTR\\_-](#page-69-0) [00023\]](#page-69-0)

none

none

4

**Table E.11: Added Specification Items in R22-11**

**Table E.12: Changed Specification Items in R22-11**

121 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

ActionListItem "Stop StateMachine" processing - StateMachine is not

**Number Heading**

**Number Heading**

running

<span id="page-120-0"></span>**E.3.2 Changed Specification Items in R22-11**

[\[SWS\\_SM\\_00400\]](#page-30-1) Execution Management

[\[SWS\\_SM\\_00616\]](#page-57-0) Notifier value during StateMachine State transition [\[SWS\\_SM\\_00617\]](#page-57-1) Notifier value after StateMachine State transition

[\[SWS\\_SM\\_00615\]](#page-52-1)

[\[SWS\\_SM\\_91021\]](#page-88-2) [\[SWS\\_SM\\_91022\]](#page-88-3) [\[SWS\\_SM\\_91023\]](#page-81-3)

[SWS\_SM\_91001] [SWS\_SM\_91002] [SWS\_SM\_91003] [SWS\_SM\_91004] [SWS\_SM\_91007] [SWS\_SM\_91008] [SWS\_SM\_91009] [\[SWS\\_SM\\_91010\]](#page-94-2) [SWS\_SM\_91011] [SWS\_SM\_91012] [SWS\_SM\_91013] [SWS\_SM\_91014] [SWS\_SM\_91015] [\[SWS\\_SM\\_91016\]](#page-83-3) [\[SWS\\_SM\\_91017\]](#page-83-2) [\[SWS\\_SM\\_91018\]](#page-80-3) [\[SWS\\_SM\\_91019\]](#page-80-4) [\[SWS\\_SM\\_91020\]](#page-81-2)

<span id="page-121-0"></span>**E.3.3 Deleted Specification Items in R22-11**

[SWS\_SM\_00103] Diagnostic Reset Last Cause

[SWS\_SM\_00104] Diagnostic Reset Last Cause Retrieval [SWS\_SM\_00105] Diagnostic Reset Last Cause Reset

[\[SWS\\_SM\\_CONSTR\\_00010\]](#page-35-2) ActionItems in initial StateMachine State

[\[SWS\\_SM\\_CONSTR\\_00014\]](#page-41-1) Handling of non-mapped ExecutionError [\[SWS\\_SM\\_CONSTR\\_00015\]](#page-48-0) Completeness of controlled Function Groups [\[SWS\\_SM\\_CONSTR\\_00016\]](#page-50-4) Completeness of controlled StateMachines

StateMachine

[SWS\_SM\_CONSTR\_00012] Stop running StateMachines in the final state of a StateMachine [\[SWS\\_SM\\_CONSTR\\_00013\]](#page-40-1) Function Group shall only be controlled by single StateMachine

**Table E.14: Added Constraints in R22-11**

122 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**Table E.13: Deleted Specification Items in R22-11**

Function Group States referenced in the final state of a

**Number Heading**

<span id="page-121-1"></span>**E.3.4 Added Constraints in R22-11**

**Number Heading**

<span id="page-121-2"></span>**E.3.5 Changed Constraints in R22-11**

<span id="page-121-3"></span>**E.3.6 Deleted Constraints in R22-11**

[\[SWS\\_SM\\_CONSTR\\_00011\]](#page-39-2)

none

none

<span id="page-122-0"></span>**E.4 Constraint and Specification Item Changes between**

**AUTOSAR Release R20-11 and R21-11**

<span id="page-122-1"></span>**E.4.1 Added Specification Items "in R21-11"**

[SWS\_SM\_00001] Available Function Group (states) [SWS\_SM\_00005] Function Group Calibration Support [SWS\_SM\_00006] Function Group Calibration Support

[SWS\_SM\_00020] InternalState Propagation [SWS\_SM\_00021] InternalState Influence [SWS\_SM\_00101] Diagnostic Reset

[SWS\_SM\_00103] Diagnostic Reset Last Cause

[SWS\_SM\_00106] Enabling of rapid shutdown [SWS\_SM\_00107] Disabling of rapid shutdown

[\[SWS\\_SM\\_00202\]](#page-27-0) Reset Execution [\[SWS\\_SM\\_00203\]](#page-25-1) Start update session [\[SWS\\_SM\\_00204\]](#page-27-1) Persist session status [\[SWS\\_SM\\_00205\]](#page-27-2) Stop update session [\[SWS\\_SM\\_00206\]](#page-28-0) prepare update [\[SWS\\_SM\\_00207\]](#page-28-1) prepare verify [\[SWS\\_SM\\_00208\]](#page-28-2) prepare rollback

[SWS\_SM\_00304] Network Afterrun

[SWS\_SM\_91001] [SWS\_SM\_91002] [SWS\_SM\_91003] [SWS\_SM\_91004] [SWS\_SM\_91007]

[\[SWS\\_SM\\_00400\]](#page-30-1) Execution Management

[\[SWS\\_SM\\_00401\]](#page-31-0) Execution Management Results

[SWS\_SM\_00104] Diagnostic Reset Last Cause Retrieval [SWS\_SM\_00105] Diagnostic Reset Last Cause Reset

[\[SWS\\_SM\\_00209\]](#page-26-1) Preventing multiple update sessions

[SWS\_SM\_00302] NetworkHandle to FunctionGroupState [SWS\_SM\_00303] FunctionGroupState to NetworkHandle

[SWS\_SM\_00500] Virtualized/hierarchical State Management

[SWS\_SM\_00501] Virtualized/hierarchical State Management internal State

5

123 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[SWS\_SM\_00300] NetworkHandle Configuration [SWS\_SM\_00301] NetworkHandle Registration

**Number Heading**

4

Existence of State Management

**Table E.15: Added Specification Items "in R21-11"**

124 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[\[SWS\\_SM\\_NA\]](#page-109-1) Not applicable requirements

<span id="page-123-0"></span>**E.4.2 Changed Specification Items "in R21-11"**

<span id="page-123-1"></span>**E.4.3 Deleted Specification Items "in R21-11"**

<span id="page-123-2"></span>**E.4.4 Added Constraints "in R21-11"**

<span id="page-123-3"></span>**E.4.5 Changed Constraints "in R21-11"**

**Number Heading**

[SWS\_SM\_91008] [SWS\_SM\_91009] [\[SWS\\_SM\\_91010\]](#page-94-2) [SWS\_SM\_91011] [SWS\_SM\_91012] [SWS\_SM\_91013] [SWS\_SM\_91014] [SWS\_SM\_91015] [\[SWS\\_SM\\_91016\]](#page-83-3) [\[SWS\\_SM\\_91017\]](#page-83-2) [\[SWS\\_SM\\_91018\]](#page-80-3) [\[SWS\\_SM\\_91019\]](#page-80-4) [\[SWS\\_SM\\_91020\]](#page-81-2)

[\[SWS\\_SM\\_-](#page-95-4) [CONSTR\\_00001\]](#page-95-4)

none

none

none

none

<span id="page-124-0"></span>**E.4.6 Deleted Constraints "in R21-11"**

<span id="page-124-2"></span>**E.5.1 Added Specification Items in R20-11**

[SWS\_SM\_00020] InternalState Propagation [SWS\_SM\_00021] InternalState Influence

[SWS\_SM\_00103] Diagnostic Reset Last Cause

[SWS\_SM\_00300] NetworkHandle Configuration [SWS\_SM\_00301] NetworkHandle Registration

[SWS\_SM\_00302] NetworkHandle to FunctionGroupState [SWS\_SM\_00303] FunctionGroupState to NetworkHandle

[SWS\_SM\_00101] Diagnostic Reset

[\[SWS\\_SM\\_00202\]](#page-27-0) Reset Execution [\[SWS\\_SM\\_00203\]](#page-25-1) Start update session [\[SWS\\_SM\\_00204\]](#page-27-1) Persist session status [\[SWS\\_SM\\_00205\]](#page-27-2) Stop update session [\[SWS\\_SM\\_00206\]](#page-28-0) prepare update [\[SWS\\_SM\\_00207\]](#page-28-1) prepare verify [\[SWS\\_SM\\_00208\]](#page-28-2) prepare rollback

[SWS\_SM\_00304] Network Afterrun

[\[SWS\\_SM\\_00400\]](#page-30-1) Execution Management

[\[SWS\\_SM\\_00401\]](#page-31-0) Execution Management Results

[SWS\_SM\_00402] Function Group State Change Results [SWS\_SM\_00500] Virtualized/hierarchical State Management

[SWS\_SM\_00501] Virtualized/hierarchical State Management internal State

5

125 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

[SWS\_SM\_00001] Available Function Group (states) [SWS\_SM\_00005] Function Group Calibration Support [SWS\_SM\_00006] Function Group Calibration Support

**Number Heading**

<span id="page-124-1"></span>**E.5 Constraint and Specification Item Changes between**

**AUTOSAR Release R19-11 and R20-11**

[SWS\_SM\_00100] Prevent Shutdown due to Diagnostic Session

[SWS\_SM\_00200] Prevent Shutdown during to Update Session

[SWS\_SM\_00104] Diagnostic Reset Last Cause Retrieval [SWS\_SM\_00105] Diagnostic Reset Last Cause Reset

[SWS\_SM\_00201] Supervision of Shutdown Prevention

none

4

**Table E.16: Added Specification Items in R20-11**

126 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-125-0"></span>**E.5.2 Changed Specification Items in R20-11**

<span id="page-125-1"></span>**E.5.3 Deleted Specification Items in R20-11**

<span id="page-125-2"></span>**E.5.4 Added Constraints in R20-11**

<span id="page-125-3"></span>**E.5.5 Changed Constraints in R20-11**

**Number Heading**

[SWS\_SM\_91001] [SWS\_SM\_91002] [SWS\_SM\_91003] [SWS\_SM\_91004] [SWS\_SM\_91007] [SWS\_SM\_91008] [SWS\_SM\_91009] [\[SWS\\_SM\\_91010\]](#page-94-2) [SWS\_SM\_91011] [SWS\_SM\_91012] [SWS\_SM\_91013] [SWS\_SM\_91014] [SWS\_SM\_91015] [\[SWS\\_SM\\_91016\]](#page-83-3) [\[SWS\\_SM\\_91017\]](#page-83-2) [\[SWS\\_SM\\_91018\]](#page-80-3) [\[SWS\\_SM\\_91019\]](#page-80-4) [\[SWS\\_SM\\_91020\]](#page-81-2)

none

none

none

none

<span id="page-126-0"></span>**E.5.6 Deleted Constraints in R20-11**

<span id="page-126-2"></span>**E.6.1 Added Specification Items in 19-11**

<span id="page-126-3"></span>**E.6.2 Changed Specification Items in 19-11**

<span id="page-126-4"></span>**E.6.3 Deleted Specification Items in 19-11**

<span id="page-126-5"></span>**E.6.4 Added Constraints in 19-11**

<span id="page-126-6"></span>**E.6.5 Changed Constraints in 19-11**

<span id="page-126-7"></span>**E.6.6 Deleted Constraints in 19-11**

[SWS\_SM\_00500] Virtualized/hierarchical State Management

[SWS\_SM\_00501] Virtualized/hierarchical State Management internal State

**Number Heading**

<span id="page-126-1"></span>**E.6 Constraint and Specification Item Changes between**

**Table E.17: Changed Specification Items in 19-11**

127 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**AUTOSAR Release R19-03 and R19-11**

none

none

none

none

none

none

<span id="page-127-0"></span>**E.7 Constraint and Specification Item Changes in AUTOSAR Re-**

**Table E.18: Added Specification Items in 19-03**

**lease R19-03**

**Number Heading**

**Number Heading**

[\[SWS\\_SM\\_00202\]](#page-27-0) Reset Execution

<span id="page-127-1"></span>**E.7.1 Added Specification Items in 19-03**

[SWS\_SM\_00020] InternalState Propagation [SWS\_SM\_00021] InternalState Influence

<span id="page-127-2"></span>**E.7.2 Changed Specification Items in 19-03**

[SWS\_SM\_00003] Function Group State Retrieval

[SWS\_SM\_00006] Function Group Calibration Support

[SWS\_SM\_00201] Supervision of Shutdown Prevention [SWS\_SM\_00302] NetworkHandle to FunctionGroupState

[SWS\_SM\_00402] Function Group State Change Results [SWS\_SM\_00500] Virtualized/hierarchical State Management

[\[SWS\\_SM\\_00401\]](#page-31-0) Execution Management Results

<span id="page-127-3"></span>**E.7.3 Deleted Specification Items in 19-03**

[SWS\_SM\_00011] Component (states) Handling [SWS\_SM\_00012] Component (states) Registration [SWS\_SM\_00013] Component (states) Configuration [SWS\_SM\_00014] Component (states) Enforcement

[SWS\_SM\_00010] Component (states)

**Number Heading**

[SWS\_SM\_00002] Function Group State Change Request

[SWS\_SM\_00004] Function Group State Change Request Result

[SWS\_SM\_00200] Prevent Shutdown during to Update Session

[SWS\_SM\_00501] Virtualized/hierarchical State Management internal State

**Table E.19: Changed Specification Items in 19-03**

5

128 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

4

**Table E.20: Deleted Specification Items in 19-03**

129 of 129 Document ID 908: AUTOSAR\_AP\_SWS\_StateManagement

**Number Heading**

<span id="page-128-0"></span>**E.7.4 Added Constraints in 19-03**

<span id="page-128-1"></span>**E.7.5 Changed Constraints in 19-03**

<span id="page-128-2"></span>**E.7.6 Deleted Constraints in 19-03**

none

none

none

[SWS\_SM\_00015] Component (states) Transitions [SWS\_SM\_00102] Component States for Reset