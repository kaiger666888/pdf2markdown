• Interface with ExecutionManagement

• RequestState and ReleaseRequest

• RequestState and ReleaseRequest

• State Managements internal states can now be influenced by "Trigger" and are distributed by "Notifier" fields

Document ID 908: AUTOSAR\_SWS\_StateManagement

• Changed Document Status from

changed to StateClient

kept deprecated

Final to published

• Removed components

are now deprecated

• Initial release

**Document Title** Specification of State

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

1 of 41

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 908

Management

**Document Change History**

— AUTOSAR CONFIDENTIAL —

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 41

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-12-0) 13

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[7.1 State Management Responsibilities](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 Machine State](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.1.1 Startup](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.1.2 Shutdown](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1.3 Restart](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.2 Function Group State](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.3 State Management Architecture](#page-19-0) . . . . . . . . . . . . . . . . 20 [7.2 State Management and Adaptive \(Platform\) Applications](#page-20-0) . . . . . . . . 21 [7.2.1 Interaction between the SM and Adaptive Applications](#page-20-1) . . . . 21 [7.2.2 Synchronization across multiple Adaptive Applications](#page-21-0) . . . . 22 [7.3 Interaction with Adaptive Diagnostics](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [7.4 Interaction with Update and Config Management](#page-24-0) . . . . . . . . . . . . 25 [7.5 Interaction with Network Management](#page-25-0) . . . . . . . . . . . . . . . . . . 26 [7.6 Interaction with Execution Management](#page-26-0) . . . . . . . . . . . . . . . . . 27 [7.7 State Management in a virtualized/hierarchical environment](#page-27-0) . . . . . . 28 [7.8 StateManagement lifecyle](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.8.1 Startup](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.8.2 Shutdown](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.8.3 Restart](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Platform dependencies](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.1 Operating System Interface](#page-9-2) . . . . . . . . . . . . . . . . . . . 10 [5.1.2 Execution Manager Interface](#page-9-3) . . . . . . . . . . . . . . . . . . 10 [5.1.3 Adaptive Diagnostics](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.4 Update And Config Management](#page-9-5) . . . . . . . . . . . . . . . . 10 [5.1.5 Network Management](#page-9-6) . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 Other dependencies](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[1.1 Interaction with AUTOSAR Runtime for Adaptive](#page-4-1) . . . . . . . . . . . . 5

**Table of Contents**

3 of 41

[8 API specification](#page-29-0) 30

[9 Service Interfaces](#page-30-0) 31

[A Interfunctional Cluster Interfaces](#page-38-2) 39

[B Not applicable requirements](#page-38-3) 39

[C History of Constraints and Specification Items](#page-38-4) 39

[to AUTOSAR Release 19-11](#page-38-5) . . . . . . . . . . . . . . . . . . . . . . . . 39 [C.1.1 Added Traceables in 19-11](#page-38-6) . . . . . . . . . . . . . . . . . . . 39 [C.1.2 Changed Traceables in 19-11](#page-39-0) . . . . . . . . . . . . . . . . . . 40 [C.1.3 Deleted Traceables in 19-11](#page-39-1) . . . . . . . . . . . . . . . . . . 40 [C.1.4 Added Constraints in 19-11](#page-39-2) . . . . . . . . . . . . . . . . . . . 40 [C.1.5 Changed Constraints in 19-11](#page-39-3) . . . . . . . . . . . . . . . . . 40 [C.1.6 Deleted Constraints in 19-11](#page-39-4) . . . . . . . . . . . . . . . . . . 40

[to AUTOSAR Release 19-03](#page-39-5) . . . . . . . . . . . . . . . . . . . . . . . . 40 [C.2.1 Added Traceables in 19-03](#page-39-6) . . . . . . . . . . . . . . . . . . . 40 [C.2.2 Changed Traceables in 19-03](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [C.2.3 Deleted Traceables in 19-03](#page-40-1) . . . . . . . . . . . . . . . . . . 41 [C.2.4 Added Constraints in 19-03](#page-40-2) . . . . . . . . . . . . . . . . . . . 41 [C.2.5 Changed Constraints in 19-03](#page-40-3) . . . . . . . . . . . . . . . . . 41 [C.2.6 Deleted Constraints in 19-03](#page-40-4) . . . . . . . . . . . . . . . . . . 41

[C.1 Constraint and Specification Item History of this document according](#page-38-5)

[C.2 Constraint and Specification Item History of this document according](#page-39-5)

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

4 of 41

[9.1 Type definitions](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [9.2 State Management Provided Interfaces](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [9.2.1 State Management TriggerIn](#page-31-1) . . . . . . . . . . . . . . . . . . 32 [9.2.2 State Management TriggerOut](#page-32-0) . . . . . . . . . . . . . . . . . 33 [9.2.3 State Management TriggerInOut](#page-33-0) . . . . . . . . . . . . . . . . 34 [9.2.4 FunctionGroupState](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [9.3 Application Errors](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.3.1 Application Error Domain](#page-36-1) . . . . . . . . . . . . . . . . . . . . 37 [9.3.2 Application Error Set](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . 37 [9.4 State Management Required Interfaces](#page-37-0) . . . . . . . . . . . . . . . . . 38 [9.4.1 Update and Config Management](#page-37-1) . . . . . . . . . . . . . . . . 38 [9.4.1.1 PackageManagement CurrentStatus](#page-37-2) . . . . . . . . . 38 [9.4.2 Network Management](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . 39 [9.4.2.1 NetworkManagement NetworkState](#page-38-1) . . . . . . . . . 39

<span id="page-4-0"></span>**1 Introduction and functional overview**

cluster within the [Adaptive Platform Services](#page-5-2).

[workHandle](#page-5-6)) of [Network Management](#page-5-7).

[Network Managements](#page-5-7) State.

configured to have write permissions).

[AUTOSAR Adaptive Platform](#page-5-3).

[Foundation](#page-5-13)

5 of 41

[Platform](#page-5-3) [Application](#page-5-4) or [Adaptive Application](#page-5-5).

This document is the software specification of the [State Management](#page-5-1) functional

[State Management](#page-5-1) is responsible for determination the state of any of its internal statemachines, based on information received from other [AUTOSAR Adaptive](#page-5-3)

[State Management](#page-5-1) controls State of (partial networks using provided fields ([Net-](#page-5-6)

[State Management](#page-5-1) interacts with the [Execution Management](#page-5-8) to request [Func](#page-5-9)[tion Groups](#page-5-9) and the [Machine State](#page-5-10) to enter specific states that are determined by project requirements. [Function Group States](#page-5-11) might additionally depend on

[State Management](#page-5-1) provides access to its internal state via ara::com services. A particular service implements one of standardized service interfaces. The service interfaces have fields for getting current state (field "Notifier" (see section [9.2.2\)](#page-32-0) ) and requesting new state (field "Trigger" (see section [9.2.1\)](#page-31-1)). [AUTOSAR Adaptive](#page-5-3) [Platform](#page-5-3) [Applications](#page-5-4) or [Adaptive Applications](#page-5-5) can use the fields for reacting on the system state changes or for influencing the system state(when they are

Chapter [7](#page-12-0) describes how [State Management](#page-5-1) concepts are realized within the

The set of programming interfaces to the [Adaptive Applications](#page-5-5) is called AUTOSAR Runtime for Adaptive (ARA). APIs accessed by [State Management](#page-5-1) using the interfunctional cluster API is described in Appendix [A](#page-38-2) which is not part of ARA.

The Adaptive AUTOSAR Services are provided via mechanisms provided by the [Communication Management](#page-5-12) functional cluster [\[1\]](#page-7-3) of the [Adaptive Platform](#page-5-13)

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-4-1"></span>**1.1 Interaction with AUTOSAR Runtime for Adaptive**

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Terms: Description:**

<span id="page-5-12"></span>Communication Management

<span id="page-5-18"></span>Update And Config Manage-

[\[1\]](#page-7-3)

ment [\[7\]](#page-7-9)

tracing purposes.

<span id="page-5-16"></span>6 of 41

**Term Description**

<span id="page-5-13"></span><span id="page-5-5"></span><span id="page-5-4"></span><span id="page-5-3"></span><span id="page-5-2"></span>Adaptive Application see [\[2\]](#page-7-4) AUTOSAR Glossary Application see [\[2\]](#page-7-4) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-7-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-7-4) AUTOSAR Glossary Adaptive Platform Services see [\[2\]](#page-7-4) AUTOSAR Glossary Manifest see [\[2\]](#page-7-4) AUTOSAR Glossary

The glossary below includes acronyms and abbreviations relevant to the [State Man-](#page-5-1)

<span id="page-5-1"></span>State Management The element defining modes of operation for [AUTOSAR Adap-](#page-5-3)

<span id="page-5-8"></span>Execution Management [\[3\]](#page-7-5) A [Functional Cluster](#page-6-0) within the [Adaptive Platform](#page-5-13)

<span id="page-5-19"></span>Platform Health Management [\[4\]](#page-7-6) A [Functional Cluster](#page-6-0) within the [Adaptive Platform](#page-5-13)

<span id="page-5-7"></span>Network Management [\[5\]](#page-7-7) A [Functional Cluster](#page-6-0) within the [Adaptive Platform](#page-5-2)

<span id="page-5-17"></span>Adaptive Diagnostics [\[6\]](#page-7-8) A [Functional Cluster](#page-6-0) within the [Adaptive Platform](#page-5-2)

<span id="page-5-6"></span>Network Handle Network Handles are provided by [Network Management](#page-5-7). A

<span id="page-5-14"></span>Process A process is a loaded instance of an [Executable](#page-6-1) to be executed

<span id="page-5-9"></span>Function Group A [Function Group](#page-5-9) is a set of coherent [Processes](#page-5-14), which

<span id="page-5-11"></span>Function Group State The element of [State Management](#page-5-1) that characterizes the cur-

<span id="page-5-10"></span>[Machine Manifest](#page-5-15) [\[8\]](#page-7-10). Machine State The state of [Function Group](#page-5-9) "MachineState" with some

<span id="page-5-20"></span>Execution Manifest [Manifest](#page-5-16) file to configure execution of an [Adaptive Appli-](#page-5-5)

**Table 2.1: Acronyms and Abbreviations**

The following technical terms used throughout this document are defined in the official [\[2\]](#page-7-4) AUTOSAR Glossary or [\[8\]](#page-7-10) TPS Manifest Specification – they are repeated here for

— AUTOSAR CONFIDENTIAL —

are active on the platform at any given time.

[tive Platform](#page-5-3). It allows flexible definition of functions which

A [Functional Cluster](#page-6-0) within the [Adaptive Platform](#page-5-13)

A [Functional Cluster](#page-6-0) within the [Adaptive Platform](#page-5-2)

need to be controlled consistently. Depending on the state of the [Function Group](#page-5-9), [Processes](#page-5-14) are started or terminated.

rent status of a set of (functionally coherent) user-level [Appli](#page-5-4)[cations](#page-5-4). The set of [Function Groups](#page-5-9) and their [Function](#page-5-11) [Group States](#page-5-11) is machine specific and are configured in the

Document ID 908: AUTOSAR\_SWS\_StateManagement

[Services](#page-5-2). Part of [Communication Management](#page-5-12).

handle represents a set of (partial) networks.

predefined states (Startup/Shutdown/Restart).

[agement](#page-5-1) module that are not included in the AUTOSAR glossary[\[2\]](#page-7-4).

[Foundation](#page-5-13)

[Foundation](#page-5-13)

[Foundation](#page-5-13)

[Services](#page-5-2)

[Services](#page-5-2)

on a [Machine](#page-6-2).

<span id="page-5-15"></span>[cation](#page-5-5). Machine Manifest [Manifest](#page-5-16) file to configure a [Machine](#page-6-2).

<span id="page-6-2"></span><span id="page-6-1"></span><span id="page-6-0"></span>Executable see [\[2\]](#page-7-4) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-7-4) AUTOSAR Glossary Machine see [\[2\]](#page-7-4) AUTOSAR Glossary Service see [\[2\]](#page-7-4) AUTOSAR Glossary Service Interface see [\[2\]](#page-7-4) AUTOSAR Glossary Service Discovery see [\[2\]](#page-7-4) AUTOSAR Glossary

7 of 41

**Table 2.2: Glossary-defined Technical Terms**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-7-8"></span>[6] Specification of Diagnostics

<span id="page-7-10"></span>[8] Specification of Manifest

AUTOSAR\_SWS\_General

<span id="page-7-2"></span>**3.2 Related specification**

[State Management](#page-5-1).

8 of 41

<span id="page-7-12"></span>[10] Requirements of State Management AUTOSAR\_RS\_StateManagement

AUTOSAR\_SWS\_Diagnostics

<span id="page-7-3"></span>[1] Specification of Communication Management

<span id="page-7-5"></span>[3] Specification of Execution Management

<span id="page-7-7"></span>[5] Specification for Network Management AUTOSAR\_SWS\_NetworkManagement

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-7-11"></span>[9] General Specification of Adaptive Platform

cation for implementation of [State Management](#page-5-1).

AUTOSAR\_SWS\_ExecutionManagement

AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-7-9"></span>[7] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigManagement

AUTOSAR\_SWS\_CommunicationManagement

[ment](#page-5-1) are:

<span id="page-7-4"></span>[2] Glossary

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-6"></span>[4] Specification of Platform Health Management for Adaptive Platform

AUTOSAR provides a General Specification [\[9,](#page-7-11) SWS General], which is also valid for

The specification SWS General shall be considered as additional and required specifi-

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

The main documents that serve as input for the specification of the [State Manage-](#page-5-1)

<span id="page-8-0"></span>**4 Constraints and assumptions**

cussed with [Adaptive Diagnostics](#page-5-17).

<span id="page-8-2"></span>**4.2 Applicability to car domains**

This section lists known limitations of [State Management](#page-5-1) and their relation to this release of the [AUTOSAR Adaptive Platform](#page-5-3) with the intent to provide an indication how [State Management](#page-5-1) within the context of the [AUTOSAR Adaptive Platform](#page-5-3)

The following functionality is mentioned within this document but is not (fully) specified

• Section [7.2](#page-20-0) This document will show the basic principles of the intended functionality of [State Management](#page-5-1). To enable [State Management](#page-5-1) to be portable, in future versions of this document standardized fields and values shall be intro-

• Section [7.3](#page-23-0) Communication Control for Diagnostic reasons this is not yet dis-

• Section [7.3](#page-23-0) RequestRestart for Diagnostic reasons this is discussed with [Adap-](#page-5-17)

If a superior [State Management](#page-5-1) instance to the one from the ECU is available in a hierarchical car context, the [State Management](#page-5-1) of the ECU shall also evaluate events generated by the superior instance of [State Management](#page-5-1). Section [7.7](#page-27-0) will

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[tive Diagnostics](#page-5-17), but some interface details are not yet finalized.

<span id="page-8-1"></span>**4.1 Limitations**

in this release:

duced.

give further details.

9 of 41

will evolve in future releases.

<span id="page-9-0"></span>**5 Dependencies to other modules**

dencies are abstracted by the [Execution Management](#page-5-8).

[State Management](#page-5-1) has no direct interface to the Operating System. All OS depen-

[State Management](#page-5-1) is dependent on [Execution Management](#page-5-8) to start and stop processes - as part of defined [Function Groups](#page-5-9) or [Machine States](#page-5-10). [State](#page-5-1) [Management](#page-5-1) therefore uses the API referenced in Appendix [A](#page-38-2) and defined in [\[3\]](#page-7-5). [State Management](#page-5-1) additionally uses the StateClient funtionality of [Execution](#page-5-8) [Management](#page-5-8) to inform [Execution Management](#page-5-8) about [State Managements](#page-5-1) Pro-

[State Management](#page-5-1) is dependent on the [Adaptive Diagnostics](#page-5-17) [\[6\]](#page-7-8) functional cluster. [Adaptive Diagnostics](#page-5-17) provides information about an ongoing diagnostics session. This information is evaluated by [State Management](#page-5-1) to prevent shutdown

[State Management](#page-5-1) is dependent on the [Update and Config Management](#page-5-18) [\[7\]](#page-7-9) functional cluster. [Update and Config Management](#page-5-18) provides information about an ongoing update session. This information is evaluated by [State Management](#page-5-1) to

[State Management](#page-5-1) is dependent on the [Network Management](#page-5-7) [\[5\]](#page-7-7) functional cluster. [Network Management](#page-5-7) provides multiple NetworkHandle fields which represents a set of (partial) networks. [State Management](#page-5-1) evaluates the NetworkCurrentState field to set [Function Groups](#page-5-9) to the corresponding [Function Group State](#page-5-11) and set the NetworkRequestedState field in dependency of [Function Groups](#page-5-9) and their [Function Group State](#page-5-11) . Additionally [State Management](#page-5-1) shall prevent network

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-9-1"></span>**5.1 Platform dependencies**

<span id="page-9-2"></span>**5.1.1 Operating System Interface**

<span id="page-9-3"></span>**5.1.2 Execution Manager Interface**

<span id="page-9-4"></span>**5.1.3 Adaptive Diagnostics**

<span id="page-9-6"></span>**5.1.5 Network Management**

10 of 41

of the system during an active diagnostics session.

prevent shutdown of the system during an active update session.

from shutting down during an active update or diagnostic session.

<span id="page-9-5"></span>**5.1.4 Update And Config Management**

cess State.

<span id="page-10-0"></span>**5.2 Other dependencies**

11 of 41

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

Currently, there are no other library dependencies.

[\[SWS\\_SM\\_00001\]](#page-17-3) [\[SWS\\_SM\\_00002\]](#page-18-0) [\[SWS\\_SM\\_00003\]](#page-18-1) [\[SWS\\_SM\\_00004\]](#page-18-2) [\[SWS\\_SM\\_00005\]](#page-19-1) [\[SWS\\_SM\\_00006\]](#page-19-2) [\[SWS\\_SM\\_00400\]](#page-27-1) [\[SWS\\_SM\\_00401\]](#page-27-2)

[\[SWS\\_SM\\_00002\]](#page-18-0) [\[SWS\\_SM\\_00003\]](#page-18-1) [\[SWS\\_SM\\_00020\]](#page-22-0) [\[SWS\\_SM\\_00021\]](#page-22-1)

[\[SWS\\_SM\\_00020\]](#page-22-0) [\[SWS\\_SM\\_00021\]](#page-22-1)

[\[SWS\\_SM\\_00100\]](#page-23-1) [\[SWS\\_SM\\_00101\]](#page-23-2) [\[SWS\\_SM\\_00103\]](#page-23-3) [\[SWS\\_SM\\_00104\]](#page-24-1) [\[SWS\\_SM\\_00105\]](#page-24-2) [\[SWS\\_SM\\_00200\]](#page-24-3) [\[SWS\\_SM\\_00201\]](#page-24-4) [\[SWS\\_SM\\_00202\]](#page-24-5)

[\[SWS\\_SM\\_00103\]](#page-23-3) [\[SWS\\_SM\\_00104\]](#page-24-1)

[\[SWS\\_SM\\_00500\]](#page-27-4) [\[SWS\\_SM\\_00501\]](#page-28-4)

[\[SWS\\_SM\\_00005\]](#page-19-1) [\[SWS\\_SM\\_00006\]](#page-19-2)

[\[SWS\\_SM\\_00300\]](#page-25-1) [\[SWS\\_SM\\_00301\]](#page-26-1) [\[SWS\\_SM\\_00303\]](#page-26-2) [\[SWS\\_SM\\_00304\]](#page-26-3)

[\[SWS\\_SM\\_00402\]](#page-27-3)

[\[SWS\\_SM\\_00105\]](#page-24-2)

[\[SWS\\_SM\\_00302\]](#page-26-4)

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-1"></span>**[RS\_SM\_00001]** [State Management](#page-5-1) shall

<span id="page-11-2"></span>**[RS\_SM\_00004]** [State Management](#page-5-1) shall

<span id="page-11-5"></span>**[RS\_SM\_00100]** [State Management](#page-5-1) shall

<span id="page-11-6"></span>**[RS\_SM\_00101]** [State Management](#page-5-1) shall

<span id="page-11-9"></span>**[RS\_SM\_00200]** [State Management](#page-5-1) shall

<span id="page-11-3"></span>**[RS\_SM\_00300]** [State Management](#page-5-1) shall

<span id="page-11-7"></span>**[RS\_SM\_00400]** [State Management](#page-5-1) shall

<span id="page-11-8"></span>**[RS\_SM\_00401]** [State Management](#page-5-1) shall

12 of 41

<span id="page-11-4"></span>**[RS\_SM\_00005]** [State Management](#page-5-1) internal states.

support ECU reset

on calibration data.

control [Applications](#page-5-4) depending on dynamic communication paths .

dynamically.

The following tables reference the requirements specified in [\[10\]](#page-7-12) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

coordinate and control multiple sets of [Applications](#page-5-4).

provide standardized interfaces.

support diagnostic reset cause

provide an interface between [State Management](#page-5-1) instances.

support variant handling based

establish communication paths

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

<span id="page-12-0"></span>**7 Functional specification**

specific timeout.

[State Management](#page-5-1).

ing the start of [Applications](#page-5-4).

interacts with.

13 of 41

faces of [Execution Management](#page-5-8).

value of [Network Management](#page-5-7)s NetworkHandle fields.

Please note that the semantics in the following chapter is not yet fully specified.

[State Management](#page-5-1) is a functional cluster contained in the [Adaptive Platform](#page-5-2) [Services](#page-5-2). [State Management](#page-5-1) is responsible for all aspects of Operational [State](#page-5-1) [Management](#page-5-1) including handling of incoming events, prioritization of these events/requests setting the corresponding internal States. Incoming events are issued when [AUTOSAR Adaptive Platform](#page-5-3) or [Adaptive Applications](#page-5-5) which are configured to have write access permissions change the value of "Trigger" fields provided by [State Management](#page-5-1). [State Management](#page-5-1) may consist of one or more state machines, which might be more or less loosely coupled depending on project needs.

Additionally the [State Management](#page-5-1) takes care of not shutting down the system as long as any diagnostic or update session is active as part of [State Managements](#page-5-1) internal State. [State Management](#page-5-1) supervises the shutdown prevention with a project-

In dependency of the current internal States, [State Management](#page-5-1) might decide to request [Function Groups](#page-5-9) or [Machine State](#page-5-10) to enter specific state by using inter-

[State Management](#page-5-1) is responsible for en- and disabling (partial) networks by means of [Network Management](#page-5-7). [Network Management](#page-5-7) provides ara::com fields (NetworkHandle) where each of the fields represents a set of (partial) networks. [State](#page-5-1) [Management](#page-5-1) can influence these fields in dependency of [Function Groups](#page-5-9) states and - vice versa - can set [Function Groups](#page-5-9) to a defined state depending on the

[Adaptive Applications](#page-5-5) and [AUTOSAR Adaptive Platform](#page-5-3) Applications can register to the events of the "Notifier" fields provided by [State Management](#page-5-1). They can change their internal behavior based on the value provided in the fields. [Adaptive](#page-5-5) [Applications](#page-5-5) and [AUTOSAR Adaptive Platform](#page-5-3) Applications can influence the internal States of [State Management](#page-5-1) by writing to the "Trigger" fields provided by

This chapter describes the functional behavior of [State Management](#page-5-1) and the relation to other [AUTOSAR Adaptive Platform](#page-5-3) [Applications](#page-5-4) [State Management](#page-5-1)

• Section [7.1](#page-14-0) covers the core [State Management](#page-5-1) run-time responsibilities includ-

• Section [7.2](#page-20-0) describes how [Adaptive Applications](#page-5-5) and [AUTOSAR Adap](#page-5-3)[tive Platform](#page-5-3) Applications could be influenced in their behavior based on provided "Notifier" fields of [State Management](#page-5-1) and how they can influence the

• Section [7.3](#page-23-0) covers several topics related to [Adaptive Diagnostics](#page-5-17) including

Document ID 908: AUTOSAR\_SWS\_StateManagement

— AUTOSAR CONFIDENTIAL —

internal states of [State Management](#page-5-1) by using provided "Trigger" fields.

shutdown prevention and executing of different reset types

• Section [7.4](#page-24-0) describes how [Update and Config Management](#page-5-18) interacts with

• Section [7.5](#page-25-0) documents support provided by [Network Management](#page-5-7) to de- /activate (partial) networks in dependency of [Function Group States](#page-5-11) and

• Section [7.6](#page-26-0) describes how [Execution Management](#page-5-8) is used to change [Func-](#page-5-11)

• Section [7.7](#page-27-0) provides an introduction to how [State Management](#page-5-1) will work within

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[State Management](#page-5-1)

[tion Group State](#page-5-11) or [Machine State](#page-5-10).

a virtualized/hierarchical environment.

vice versa.

14 of 41

<span id="page-14-0"></span>**7.1 State Management Responsibilities**

tity and Access Management).

[Adaptive Platform](#page-5-3) Applicationss:

and to issue resets of the system.

logic based on project-specific requirements.

back Functionality.

requirements).

requirements).

States.

Management.

15 of 41

[Management](#page-5-19).

sitions by requesting them from [Execution Management](#page-5-8).

[State Management](#page-5-1) is the functional cluster which is responsible for determining the current internal States, and for initiating [Function Group](#page-5-9) and [Machine State](#page-5-10) tran-

[State Management](#page-5-1) is the central point where any operation event is received that might have an influence to the internal States of [State Management](#page-5-1). The [State](#page-5-1)

• Event type (defined in project specific implementation based on project specific

• Event priority (defined in project specific implementation based on project specific

• Application identifier (Application identifier is not supported in this release. It is under discussion with FT-SEC if such an identifier could be provided by Iden-

If an [State Managements](#page-5-1) internal State change is triggered then [Execution Man](#page-5-8)[agement](#page-5-8) may be requested to set [Function Groups](#page-5-9) or [Machine State](#page-5-10) into new

The state change request for [Function Groups](#page-5-9) can be issued by several [AUTOSAR](#page-5-3)

• [Platform Health Management](#page-5-19) to trigger error recovery, e.g. to activate fall-

• [Adaptive Diagnostics](#page-5-17), to switch the system into different diagnostic states

• [Update and Config Management](#page-5-18) to switch the system into states where

• [Network Management](#page-5-7) to coordinate required functionality and network state. This is no active request by [Network Management](#page-5-7). [Network Management](#page-5-7) provides several sets of NetworkHandle fields, where [State Management](#page-5-1) registers to and reacts on changes of these fields issued by [Network Management](#page-5-7).

The final decision if any effect is performed is taken by [State Managements](#page-5-1) internal

[Adaptive Applications](#page-5-5) may provide their own property or event via an ara com interface, where the [State Management](#page-5-1) is subscribing to, to trigger [State Manage](#page-5-1)[ment](#page-5-1) internal events. Since [State Management](#page-5-1) functionality is critical, access from other [Adaptive Applications](#page-5-5) must be secured, e.g. by Identity and Access

• [State Management](#page-5-1) shall be monitored and supervised by [Platform Health](#page-5-19)

Document ID 908: AUTOSAR\_SWS\_StateManagement

— AUTOSAR CONFIDENTIAL —

software or configuration can be updated and updates can be verified.

[Management](#page-5-1) is responsible to evaluate these events and decide based on

• [State Management](#page-5-1) provides ara::com fields as interface to provide information

A [Machine State](#page-5-10) is a specific type of [Function Group State](#page-5-11) (see [7.1.2\)](#page-17-2). [Ma](#page-5-10)[chine States](#page-5-10) and all other [Function Group States](#page-5-11) are determined and requested by the [State Management](#page-5-1) functional cluster, see [7.1.3.](#page-19-0) The set of active States is significantly influenced by vehicle-wide events and modes which are evalu-

The [Function Group States](#page-5-11), including the [Machine State](#page-5-10), define the current set of running [Processes](#page-5-14). Each [Application](#page-5-4) can declare in its [Execution Man](#page-5-20)[ifests](#page-5-20) in which [Function Group States](#page-5-11) its [Processes](#page-5-14) have to be running.

The start-up sequence from initial state Startup to the point where [State Manage](#page-5-1)[ment](#page-5-1), SM, requests the initial running machine state Driving is illustrated in Figure

<span id="page-15-1"></span>**Figure 7.1: Start-up Sequence – from Startup to initial running state Driving**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[State Management](#page-5-1) is responsible for handling the following states:

about its current internal States

• Function Group State see [7.1.2](#page-17-2)

ated into [State Managements](#page-5-1) internal States.

[7.1](#page-15-1) as an example Driving State is no mandatory State.

• Machine State see [7.1.1](#page-15-0)

<span id="page-15-0"></span>**7.1.1 Machine State**

16 of 41

An arbitrary state change sequence to machine state StateXYZ is illustrated in Figure [7.2.](#page-16-1) Here, on receipt of the state change request, [Execution Management](#page-5-8) terminates running [Processes](#page-5-14) and then starts [Processes](#page-5-14) active in the new state before

<span id="page-16-1"></span>**Figure 7.2: State Change Sequence – Transition to machine state StateXYZ**

[Execution Management](#page-5-8) will be controlled by [State Management](#page-5-1) and therefore it should not execute any [Function Group State](#page-5-11) changes on its own. This creates some expectations towards system configuration. The configuration shall be done in this way that [State Management](#page-5-1) will run in every [Machine State](#page-5-10) (this includes Startup, Shutdown and Restart). Above expectation is needed in order to ensure that there is always a software entity that can introduce changes in the current state of the [Machine](#page-6-2). If (for example) system integrator doesn't configure [State Manage](#page-5-1)[ment](#page-5-1) to be started in Startup [Machine State](#page-5-10), then [Machine](#page-6-2) will never be able transit to any other state and will be stuck forever in it. This also applies to any other

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[Machine State](#page-5-10) state that doesn't have [State Management](#page-5-1) configured.

confirming the state change to [State Management](#page-5-1).

<span id="page-16-0"></span>**7.1.1.1 Startup**

17 of 41

As mentioned in [7.1.1.1](#page-16-0) AUTOSAR assumes that [State Management](#page-5-1) will be configured to run in Shutdown. State transition is not a trivial system change and it can fail for a number of reasons. When ever this happens you may want [State Management](#page-5-1) to be still alive, so you can report an error and wait for further instructions. Please note that the very purpose of this state is to shutdown [Machine](#page-6-2) (this includes [State](#page-5-1) [Management](#page-5-1)) in a clean manner. Unfortunately this means that at some point [State](#page-5-1) [Management](#page-5-1) will no longer be available and it will not be able to report errors anymore.

As mentioned in [7.1.1.1](#page-16-0) AUTOSAR assumes that [State Management](#page-5-1) will be config-

If more than one group of functionally coherent [Applications](#page-5-4) is installed on the same machine, the [Machine State](#page-5-10) mechanism is not flexible enough to control these functional clusters individually, in particular if they have to be started and terminated with interleaving lifecycles. Many different [Machine States](#page-5-10) would be required in this

To support this use case, additional [Function Groups](#page-5-9) and [Function Group](#page-5-11) [States](#page-5-11) can be configured. Other use cases where starting and terminating individual groups of [Processes](#page-5-14) might be necessary including diagnostic and error recovery.

In general, [Machine States](#page-5-10) are used to control machine lifecycle (startup/shutdown/restart) and [Processes](#page-5-14) of platform level [Applications](#page-5-4) while other [Function](#page-5-11) [Group States](#page-5-11) individually control [Processes](#page-5-14) which belong to groups of functionally

**[SWS\_SM\_00001]**{DRAFT} **Available Function Group (states)** d[State Manage](#page-5-1)[ment](#page-5-1) shall obtain available [Function Groups](#page-5-9) and their potential states from the [Machine Manifest](#page-5-15) to set-up the [Function Group](#page-5-9) specific state management.c

[Processes](#page-5-14) reference in their [Execution Manifest](#page-5-20) the states in which they want to be executed. A state can be any [Function Group State](#page-5-11), including a [Machine](#page-5-10) [State](#page-5-10). For details see [\[8\]](#page-7-10), especially "Mode-dependent Startup Configuration" chapter

The arbitrary state change sequence as shown in Figure [7.2](#page-16-1) applies to state changes of any [Function Group](#page-5-9) - just replace "MachineState" by the name of the [Function](#page-5-9) [Group](#page-5-9). On receipt of the state change request, [Execution Management](#page-5-8) terminates

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

ured to run in Restart. The reasons for doing so are the same as for [7.1.1.2.](#page-17-0)

case to cover all possible combinations of active functional clusters.

Those errors will be handled in a implementation specific way.

<span id="page-17-0"></span>**7.1.1.2 Shutdown**

<span id="page-17-1"></span>**7.1.1.3 Restart**

<span id="page-17-2"></span>**7.1.2 Function Group State**

<span id="page-17-3"></span>coherent user level [Applications](#page-5-4).

and "Function Groups" chapter.

*[\(RS\\_SM\\_00001\)](#page-11-1)*

18 of 41

not longer needed [Processes](#page-5-14) and then starts [Processes](#page-5-14) active in the new [Func](#page-5-11)[tion Group State](#page-5-11) before confirming the state change to [State Management](#page-5-1).

Please note that the following requirement is obsolete and will be removed in 19-11

**[SWS\_SM\_00002]**{DRAFT} **Function Group State Change Request** d[State Man](#page-5-1)[agement](#page-5-1) shall implement functionality to enable [Adaptive Applications](#page-5-5) and [AUTOSAR Adaptive Platform](#page-5-3) [Applications](#page-5-4) to change the [Function Group](#page-5-11)

It might be that [State Management](#page-5-1) declines the request to change a [Function](#page-5-9) [Groups](#page-5-9) state, based on [State Management](#page-5-1) internal State or another [Adaptive](#page-5-5) [Application](#page-5-5) or [AUTOSAR Adaptive Platform](#page-5-3) [Application](#page-5-4) with higher priority that has the ownership of a [Function Group](#page-5-9). As per current specification several [Adaptive Applications](#page-5-5) or [AUTOSAR Adaptive Platform](#page-5-3) [Application](#page-5-4) use the service interface of [State Management](#page-5-1) e.g. [Update and Config Man](#page-5-18)[agement](#page-5-18) and a superior Function Group Manager. To ensure that the decision to set [Function Groups](#page-5-9) into a dedicated [Function Group State](#page-5-11) of a "more important" application is not "undermined" by a "less important" application, the application with a higher priority (project specific) get the ownership of the requested [Function](#page-5-9)

From the point of view of [Execution Management](#page-5-8), [Function Groups](#page-5-9) are independent entities that doesn't influence each other. However from the point of view of [State Management](#page-5-1) this may not always be the true. Let's consider a simple use case of [Machine](#page-6-2) shutdown. From the point of view of [Execution Management](#page-5-8) [State Management](#page-5-1) (at some point in time) will request a [Machine State](#page-5-10) transition to Shutdown state. One of the [Processes](#page-5-14) configured to run in that particular state, will initiate OS / HW shutdown and the [Machine](#page-6-2) will power off. However from the point of view of [State Management](#page-5-1) you will need to asses, if it's valid to request a [Machine State](#page-5-10) transition to Shutdown state. Even if the assessment was positive and the [Machine](#page-6-2) can be powered off, project specific requirements may mandate to switch all available [Function Groups](#page-5-9) to Off state before we start power off sequence. For this reason we are considering existence of dependencies between [Function Groups](#page-5-9). This kind of information will tell [State Management](#page-5-1) if a single request from [Adaptive Application](#page-5-5), shall be translated to several [Function](#page-5-9) [Group](#page-5-9) state transitions and if those transitions can be requested in parallel, or a specific order should be applied. Please note that currently those dependencies are implementation specific and configurable by integrator (i.e. all [Function Groups](#page-5-9) are

**[SWS\_SM\_00003]**{DRAFT} **Function Group State Retrieval** d[State Management](#page-5-1) shall implement functionality to enable [Adaptive Applications](#page-5-5) and [AUTOSAR](#page-5-3) [Adaptive Platform](#page-5-3) [Applications](#page-5-4) to retrieve the [Function Group State](#page-5-11) of [Function Groups](#page-5-9) and State of [Machine State](#page-5-10)c*[\(RS\\_SM\\_00001,](#page-11-1) [RS\\_SM\\_-](#page-11-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[State](#page-5-11) of [Function Groups](#page-5-9)c*[\(RS\\_SM\\_00001,](#page-11-1) [RS\\_SM\\_00004\)](#page-11-2)*

[Groups](#page-5-9) as long as it does not release the request.

<span id="page-18-1"></span>independent unless integrator change this).

<span id="page-18-2"></span>*[00004\)](#page-11-2)*

19 of 41

<span id="page-18-0"></span>release of this document!

**[SWS\_SM\_00004]**{DRAFT} **Function Group State Change Request Result** d[State](#page-5-1) [Management](#page-5-1) shall return an appropriate result to the [Adaptive Applications](#page-5-5) and [AUTOSAR Adaptive Platform](#page-5-3) [Applications](#page-5-4) which has requested a [Function](#page-5-11)

The system might contain calibration data for variant handling. This might include that some of the [Function Groups](#page-5-9) configured in the [Machine Manifest](#page-5-15) are not intended to be executed on this system. therefore [State Management](#page-5-1) has to evaluate calibration data to gather information about [Function Groups](#page-5-9) not configured for the

**[SWS\_SM\_00005]**{DRAFT} **Function Group Calibration Support** d[State Man](#page-5-1)[agement](#page-5-1) shall receive information about deactivated [Function Groups](#page-5-9) from cali-

<span id="page-19-2"></span>**[SWS\_SM\_00006]**{DRAFT} **Function Group Calibration Support** d[State Man](#page-5-1)[agement](#page-5-1) shall decline the request of [Adaptive Applications](#page-5-5) and [AUTOSAR](#page-5-3) [Adaptive Platform](#page-5-3) [Applications](#page-5-4) to change the [Function Group State](#page-5-11) of a [Function Group](#page-5-9) which is not configured to run in this variant.c*[\(RS\\_SM\\_00001,](#page-11-1)*

[State Management](#page-5-1) is the functional cluster which is responsible for determining the current set of active [Function Group States](#page-5-11), including the [Machine State](#page-5-10), and for initiating State transitions by requesting them from [Execution Management](#page-5-8). [Execution Management](#page-5-8) performs the State transitions and controls the actual set

[State Management](#page-5-1) is the central point where new [Function Group States](#page-5-11) can be requested and where the requests are arbitrated, including coordination of contradicting requests from different sources. Additional data and events might need to be

[State Management](#page-5-1) functionality is highly project specific, and AUTOSAR decided against specifying functionality like the Classic Platforms BswM for the Adaptive Platform. It is planned to only specify set of basic service interfaces, and to encapsulate the actual arbitration logic into project specific code (e.g. a library), which can be plugged into the [State Management](#page-5-1) framework and has standardized interfaces between framework and arbitration logic, so the code can be reused on different plat-

The arbitration logic code might be individually developed or (partly) generated, based

An overview of the interaction of [State Management](#page-5-1), [AUTOSAR Adaptive Plat-](#page-5-3)

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[form](#page-5-3) [Applications](#page-5-4) and [Adaptive Applications](#page-5-5) is shown in Figure [7.3.](#page-20-2)

The storage and reception of calibration data is implementation specific.

[Group State](#page-5-11) change.c*[\(RS\\_SM\\_00001\)](#page-11-1)*

bration data.c*[\(RS\\_SM\\_00001,](#page-11-1) [RS\\_SM\\_00300\)](#page-11-3)*

<span id="page-19-0"></span>**7.1.3 State Management Architecture**

on standardized configuration parameters.

of running [Processes](#page-5-14), depending on the current States.

<span id="page-19-1"></span>system variant

*[RS\\_SM\\_00300\)](#page-11-3)*

considered for arbitration.

forms.

20 of 41

<span id="page-20-2"></span>**Figure 7.3: State Management Architecture**

To fulfill the needs of a resource optimized system it is necessary to control [Processes](#page-5-14) in a more fine-grained way than it is possible by [Execution Management](#page-5-8). When the internal behavior of a [Process](#page-5-14) should be changed by [Execution Management](#page-5-8) it is needed to unload [Process](#page-5-14) from memory (including high latency due to persisting) and reload the Executable from filesystem to memory. This behavior is resource consuming

Therefor [State Management](#page-5-1) provides a service interface with a "Notifier" (see section [9.2.2\)](#page-32-0) field, where each [Adaptive Application](#page-5-5) can subscribe to, thus it is informed whenever a [State Managements](#page-5-1) internal State changes. When an [Adap](#page-5-5)[tive Application](#page-5-5) recognizes the change it can carry out the appropriate action.

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-20-0"></span>**7.2 State Management and Adaptive (Platform) Applications**

<span id="page-20-1"></span>**7.2.1 Interaction between the SM and Adaptive Applications**

with respect to (flash-)memory bandwidth, CPU load and execution time.

21 of 41

In the opposite way each [Adaptive Application](#page-5-5) can influence the behavior of StateManagement by writing to the "Trigger" fields provided by [State Manage](#page-5-1)[ment](#page-5-1). Therefore the [Adaptive Application](#page-5-5) has to by configured in a way that

[State Management](#page-5-1) provides a third service interface, where both fields are available: "Trigger" and "Notifier"'. This combined field is provided with the intention that whenever the "Trigger" field changes the "Notifier" field changes as well after [State](#page-5-1)

An overview of the interaction of [State Management](#page-5-1) and [Adaptive Applica-](#page-5-5)

<span id="page-21-1"></span>**Figure 7.4: Non-Synchronized Application State handling**

Some scenarios in [AUTOSAR Adaptive Platform](#page-5-3) might require a more sophisticated handling, where a change in [State Managements](#page-5-1) internal state could only be finally carried out, when related [Processes](#page-5-14) have entered a dedicated 'State', which is

One important use-case is the 'late-wakeup', where a new wakeup reason is found during a running shutdown. With the current approach the shutdown can't be interrupted and all [Processes](#page-5-14) have to be unloaded and newly loaded. This is one Example for having 'overall' system states. To enable [Adaptive Applications](#page-5-5) to react on this system states they have to register to the corresponding "Notifier" fields of State Man-

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-21-0"></span>**7.2.2 Synchronization across multiple Adaptive Applications**

triggered by [State Management](#page-5-1).

agement.

22 of 41

[Management](#page-5-1) has carried out its operation issued by the "Trigger" change.

write access to [State Managements](#page-5-1) fields is granted.

[tions](#page-5-5) for a non-synchonized behavior is shown in Figure [7.4.](#page-21-1)

An [Adaptive Application](#page-5-5) shall provide means to [State Management](#page-5-1) to be able

Therefore [Adaptive Applications](#page-5-5) which require a synchronized behavior shall offer a service following the TriggerOut("Notifier") Interface pattern of [State Man](#page-5-1)[agement](#page-5-1) when they are spawned and shall stop offering this service when they are unloaded, thus [State Management](#page-5-1) can find its peers dynamically by calling 'Find-

An overview of the interaction of [State Management](#page-5-1) and [Adaptive Applica-](#page-5-5)

<span id="page-22-2"></span>**Figure 7.5: Synchronized Application State handling**

Implementing the service into [Adaptive Applications](#page-5-5) is optional and only recom-

<span id="page-22-0"></span>**[SWS\_SM\_00020]**{DRAFT} **InternalState Propagation** d[State Management](#page-5-1) shall have multiple instances of a "Notifier" field which reflect [State Managements](#page-5-1) internal states thus Application can get [State Managements](#page-5-1) states.c*[\(RS\\_SM\\_00004,](#page-11-2) [RS\\_-](#page-11-4)*

**[SWS\_SM\_00021]**{DRAFT} **InternalState Influence** d[State Management](#page-5-1) shall have multiple instances of a "Trigger" field which affect [State Managements](#page-5-1) internal states thus Application can influence [State Managements](#page-5-1) states.c*[\(RS\\_SM\\_00004,](#page-11-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

mended when a synchronized behavior is required.

to check if an [Adaptive Application](#page-5-5) has carried out its actions (in time).

[tions](#page-5-5) for a synchronized behavior is shown in Figure [7.5.](#page-22-2)

Service'.

<span id="page-22-1"></span>*[SM\\_00005\)](#page-11-4)*

*[RS\\_SM\\_00005\)](#page-11-4)*

23 of 41

<span id="page-23-0"></span>**7.3 Interaction with Adaptive Diagnostics**

tion of the reset types (defined in ISO 14229-1)

ceive information about active diagnostic sessionc*[\(RS\\_SM\\_00100\)](#page-11-5)*

<span id="page-23-1"></span>vent system from shutting down.

• hardReset

• softReset

change!

[Management](#page-5-8).

24 of 41

• keyOffOnReset

[tive Platform](#page-5-3) [Applications](#page-5-4).

specific reset typec*[\(RS\\_SM\\_00100\)](#page-11-5)*

done by the project specific code.

and start the provided [Function Groups](#page-5-9).

[Adaptive Diagnostics](#page-5-17) is responsible for diagnosing, configuring and resetting [Function Groups](#page-5-9). During any diagnostic session is executed it is necessary to pre-

**[SWS\_SM\_00100]**{DRAFT} **Prevent Shutdown due to Diagnostic Session** d[State](#page-5-1) [Management](#page-5-1) shall not shutdown the system during an active diagnostic session. Therefore [State Management](#page-5-1) has to register to [Adaptive Diagnostics](#page-5-17) to re-

From [Adaptive Diagnostics](#page-5-17) point of view several different reset types have to be carried out to fulfill functionality of [Adaptive Diagnostics](#page-5-17). Because the interpreta-

is done differently by each OEM, parts of the reset functionality have to be delegated by [State Management](#page-5-1) to [Adaptive Applications](#page-5-5) and [AUTOSAR Adap-](#page-5-3)

A 'keyOffOnReset' may be translated by [State Managements](#page-5-1) internal logic to stop

Please note that this behavior is currently under discussion and therefore subject of

<span id="page-23-2"></span>**[SWS\_SM\_00101]**{DRAFT} **Diagnostic Reset** d[State Management](#page-5-1) shall implement means to receive reset requests for [Function Groups](#page-5-9) from [Adaptive Di](#page-5-17)[agnostics](#page-5-17). [State Management](#page-5-1) shall carry out the project specific actions for the

The [Function Group](#page-5-9) [Machine State](#page-5-10) has to be handled in a different way when executing reset requests from [Adaptive Diagnostics](#page-5-17): A 'hardReset' could be interpreted e.g. that an [Adaptive Application](#page-5-5) has to be launched (by requesting e.g. [Function Group](#page-5-9) 'reset' from [Execution Management](#page-5-8)) which carries out the OS or hardware specific reset. A 'softReset' could be interpreted by shutting down all [Function Groups](#page-5-9) and requesting a [Machine State](#page-5-10) 'restart' from [Execution](#page-5-8)

But this functionality is project-specific. So therefore the correct mapping has to be

[State Management](#page-5-1) is the central point in the system, where a reset for the [Machine](#page-6-2) could be requested. So [State Management](#page-5-1) has to keep track of reset causes and

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-23-3"></span>has to reset the persistent reset cause when it is newly spawned.

**[SWS\_SM\_00103]**{DRAFT} **Diagnostic Reset Last Cause** d[State Management](#page-5-1) shall provide functionality to persist reset type before [Machine](#page-6-2) reset is carried.c*[\(RS\\_-](#page-11-5)*

**[SWS\_SM\_00104]**{DRAFT} **Diagnostic Reset Last Cause Retrieval** d[State Man](#page-5-1)[agement](#page-5-1) shall read out the last persisted reset cause when [State Management](#page-5-1) is spawned. This reset cause has to be provided via its service interfacec*[\(RS\\_SM\\_-](#page-11-5)*

**[SWS\_SM\_00105]**{DRAFT} **Diagnostic Reset Last Cause Reset** d[State Manage](#page-5-1)[ment](#page-5-1) shall reset the last persisted reset cause immediately after [State Management](#page-5-1)

[Update and Config Management](#page-5-18) is responsible for updating [Function](#page-5-9) [Groups](#page-5-9), [Manifests](#page-5-16) (execution or machine manifest) or the whole [AUTOSAR](#page-5-3) [Adaptive Platform](#page-5-3). During any update is executed it is necessary to prevent

**[SWS\_SM\_00200]**{DRAFT} **Prevent Shutdown during to Update Session** d[State](#page-5-1) [Management](#page-5-1) shall not shutdown the system during an active update session. Therefore [State Management](#page-5-1) has to register to [Update and Config Management](#page-5-18) to

<span id="page-24-4"></span>**[SWS\_SM\_00201]**{DRAFT} **Supervision of Shutdown Prevention** dWhen [State](#page-5-1) [Management](#page-5-1) shall not shutdown the system during an active update session [State](#page-5-1) [Management](#page-5-1) shall supervise the duration of the update session with a project-specific

To enable [Update and Config Management](#page-5-18) to fulfill its functionality an update and a verify state should be available in the [Manifests](#page-5-16) for each [Function Group](#page-5-9) and for [Machine State](#page-5-10). [Update and Config Management](#page-5-18) has to request the corre-

**[SWS\_SM\_00202]**{DRAFT} **Reset Execution** d[State Management](#page-5-1) shall implement means to issue a [Machine](#page-6-2) reset when [Machine State](#page-5-10) changes from [Function](#page-5-11)

In case of an update of an [Adaptive Applications](#page-5-5) which does not imply an ECU/ machine reset (i.e. soft reset), [Execution Management](#page-5-8) needs to be triggered to reparse the [Manifests](#page-5-16) (execution or machine manifest) of this [Adaptive Appli](#page-5-5)[cation](#page-5-5) prior to restarting it (in order to start it with the right (i.e updated) configuration). Otherwise [Execution Management](#page-5-8) would only reparse the processed [Manifests](#page-5-16) during the next ECU/machine reset (which is too late). For that purpose, an additional interface is needed between [Update and Config Management](#page-5-18) [Execution](#page-5-8) [Management](#page-5-8) which has to be used before the update session is no longer active.

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

has read out the current value.c*[\(RS\\_SM\\_00100,](#page-11-5) [RS\\_SM\\_00101\)](#page-11-6)*

<span id="page-24-0"></span>**7.4 Interaction with Update and Config Management**

receive information about active update sessionc*[\(RS\\_SM\\_00100\)](#page-11-5)*

timeout, thus the system does not run forever.c*[\(RS\\_SM\\_00100\)](#page-11-5)*

<span id="page-24-5"></span>sponding [Function Group State](#page-5-11) from [State Management](#page-5-1).

[Group State](#page-5-11) 'update' to 'verify'.c*[\(RS\\_SM\\_00100\)](#page-11-5)*

<span id="page-24-1"></span>*[SM\\_00100,](#page-11-5) [RS\\_SM\\_00101\)](#page-11-6)*

<span id="page-24-2"></span>*[00100,](#page-11-5) [RS\\_SM\\_00101\)](#page-11-6)*

<span id="page-24-3"></span>system from shutting down.

25 of 41

<span id="page-25-0"></span>**7.5 Interaction with Network Management**

[Network Management](#page-5-7) via a service interface.

[Adaptive Applications](#page-5-5) is shown in Figure [7.7.](#page-27-5)

represents a set of (partial) networks.

to a [Function Group State](#page-5-11).

To be portable between different ECUs the [Adaptive Applications](#page-5-5) should not have the need to know which networks are needed to fulfill its functionality, because on different ECUs the networks could be configured differently. To control the availability of networks for several [Adaptive Applications](#page-5-5) [State Management](#page-5-1) interacts with

[Network Management](#page-5-7) provides multiple instances of NetworkHandles, where each

The NetworkHandles are defined in the [Machine Manifest](#page-5-15) and are there assigned

An overview of the interaction of [State Management](#page-5-1), [Network Management](#page-5-7) and

**Figure 7.6: Switching Network State by "Trigger"**

<span id="page-25-1"></span>**[SWS\_SM\_00300]**{DRAFT} **NetworkHandle Configuration** d[State Management](#page-5-1) shall receive information about NetworkHandles and their associated [Function](#page-5-11)

Whenever (partial) networks are activated or deactivated from outside request and this set of (partial) networks is represented by a NetworkHandle in [Machine Manifest](#page-5-15) [Network Management](#page-5-7) will change the value of the corresponding NetworkHandle. [State Management](#page-5-1) is notified about the change, because it has registered to all availabe NetworkHandle fields. When [State Management](#page-5-1) recognizes a change in

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[Group States](#page-5-11) from [Machine Manifest](#page-5-15).c*[\(RS\\_SM\\_00400\)](#page-11-7)*

26 of 41

a fields value it sets the corresponding [Function Group](#page-5-9) in the [Function Group](#page-5-11)

<span id="page-26-1"></span>**[SWS\_SM\_00301]**{DRAFT} **NetworkHandle Registration** d[State Management](#page-5-1) shall register for all NetworkHandles provided by [Network Managements](#page-5-7) which are

<span id="page-26-4"></span>**[SWS\_SM\_00302]**{DRAFT} **NetworkHandle to FunctionGroupState** d[State Man](#page-5-1)[agement](#page-5-1) shall set [Function Groups](#page-5-9) to the corresponding [Function Group](#page-5-11) [State](#page-5-11) which is configured in the [Machine Manifest](#page-5-15) for the NetworkHandle when it

Vice versa [State Managements](#page-5-1) shall change the value of the NetworkHandle when a [Function Group](#page-5-9) has to change its [Function Group State](#page-5-11) and an association between this [Function Group State](#page-5-11) and the Network handle is available in [Machine Manifest](#page-5-15). [Network Management](#page-5-7) will recognize this change and will

**[SWS\_SM\_00303]**{DRAFT} **FunctionGroupState to NetworkHandle** d[State Man](#page-5-1)[agement](#page-5-1) shall change the value of NetworkHandle when [Function Groups](#page-5-9) changes its [Function Group State](#page-5-11) and a NetworkHandle is associated to this

It might be needed that a [Function Group](#page-5-9) stays longer in its [Function Group](#page-5-11) [State](#page-5-11) when the causing (partial) network set has been switched off or a (partial) network is longer available than the causing [Function Group](#page-5-9) has been switched to [Function Group State](#page-5-11) 'Off'. This is called 'afterrun'. The corresponding timeout-

<span id="page-26-3"></span>**[SWS\_SM\_00304]**{DRAFT} **Network Afterrun** d[State Management](#page-5-1) shall support means to support 'afterrun' to switch off related [Function Groups](#page-5-9) or (partial) networks. The timeout value for this 'afterrun' has to be read from e.g. [Machine Mani-](#page-5-15)

[Execution Management](#page-5-8) is used to execute the [Function Group State](#page-5-11) changes. The decision to change the State of [Machine State](#page-5-10) or the [Function](#page-5-11) [Group State](#page-5-11) of [Function Groups](#page-5-9) might come from inside of [State Manage](#page-5-1)[ment](#page-5-1) based on [State Managements](#page-5-1) States (or other project specific requirements) or might be requested at [State Management](#page-5-1) from an external [Adaptive Appli-](#page-5-5)

An overview of the interaction of [State Management](#page-5-1), [Execution Management](#page-5-8)

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-26-2"></span>change the state of the (partial) networks accordingly to the NetworkHandle.

[Function Group State](#page-5-11) in the [Machine Manifest](#page-5-15).c*[\(RS\\_SM\\_00400\)](#page-11-7)*

[State](#page-5-11) where the NetworkHandle is configured for in the [Machine Manifest](#page-5-15).

available from [Machine Manifest](#page-5-15).c*[\(RS\\_SM\\_00400\)](#page-11-7)*

value has to be configured in [Machine Manifest](#page-5-15)

<span id="page-26-0"></span>**7.6 Interaction with Execution Management**

and [Adaptive Applications](#page-5-5) is shown in Figure [7.7.](#page-27-5)

[fest](#page-5-15).c*[\(RS\\_SM\\_00400\)](#page-11-7)*

[cation](#page-5-5).

27 of 41

recognizes a change in NetworkHandle value.c*[\(RS\\_SM\\_00401\)](#page-11-8)*

<span id="page-27-5"></span>**Figure 7.7: Switching FunctionGroup State by "Trigger"**

<span id="page-27-1"></span>**[SWS\_SM\_00400]**{DRAFT} **Execution Management** d[State Management](#page-5-1) shall use API of [Execution Management](#page-5-8) to change the State of [Machine State](#page-5-10) or

[Execution Management](#page-5-8) might not be able to carry out the requested [Function](#page-5-11) [Group State](#page-5-11) change due to several reasons (e.g. corrupted binary). [Execution](#page-5-8)

<span id="page-27-2"></span>**[SWS\_SM\_00401]**{DRAFT} **Execution Management Results** d[State Manage](#page-5-1)[ment](#page-5-1) shall evaluate the results of request to [Execution Management](#page-5-8). Based on the results [State Management](#page-5-1) may do project-specific actionsc*[\(RS\\_SM\\_00001\)](#page-11-1)*

<span id="page-27-3"></span>**[SWS\_SM\_00402]**{DRAFT} **Function Group State Change Results** d[State Man](#page-5-1)[agement](#page-5-1) shall provide [Function Group States](#page-5-11) based on the results of [Func](#page-5-11)[tion Group State](#page-5-11) change requests to [Execution Management](#page-5-8) via its service

<span id="page-27-0"></span>**7.7 State Management in a virtualized/hierarchical environment**

On an ECU several machines might run in a virtualized environment. Each of the virtual machines might contain an AUTOSAR Adaptive platform. So therefore each of the virtual machines contain [State Management](#page-5-1). To have coordinated control over the several virtual machines there has to be virtual machine which supervises the whole ECU state. This is not only valid for a virtualized environment, but for a hierarchical

**[SWS\_SM\_00500]**{DRAFT} **Virtualized/hierarchical State Management** d[State](#page-5-1) [Management](#page-5-1) shall be able to register to the "Trigger" fields of a supervising [State](#page-5-1)

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[Function Group State](#page-5-11) of [Function Groups](#page-5-9).c*[\(RS\\_SM\\_00001\)](#page-11-1)*

[Management](#page-5-8) returns the result of the request.

interfacec*[\(RS\\_SM\\_00001\)](#page-11-1)*

<span id="page-27-4"></span>environment, too.

28 of 41

[Management](#page-5-1) instance to receive information about the whole ECU state.c*[\(RS\\_SM\\_-](#page-11-9)*

<span id="page-28-4"></span>**[SWS\_SM\_00501]**{DRAFT} **Virtualized/hierarchical State Management internal State** d[State Management](#page-5-1) shall implement means to calculate its internal States based on information from a supervising [State Management](#page-5-1) instance.c*[\(RS\\_SM\\_-](#page-11-9)*

State management lifecycle fully depends on machine state. Details can be found in

State management lifecycle fully depends on machine state. Details can be found in

State management lifecycle fully depends on machine state. Details can be found in

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

*[00200\)](#page-11-9)*

*[00200\)](#page-11-9)*

[7.1.1.1](#page-16-0)

[7.1.1.2](#page-17-0)

[7.1.1.3](#page-17-1)

29 of 41

<span id="page-28-1"></span>**7.8.1 Startup**

<span id="page-28-2"></span>**7.8.2 Shutdown**

<span id="page-28-3"></span>**7.8.3 Restart**

<span id="page-28-0"></span>**7.8 StateManagement lifecyle**

<span id="page-29-0"></span>**8 API specification**

in Chapter [9](#page-30-0) Service Interfaces.

30 of 41

[State Management](#page-5-1) does not provide any API. All functional interfaces will be found

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-30-0"></span>**9 Service Interfaces**

*Kind* STRING *Derived from* -

*Name* FunctionGroupStates

*Description* Default FunctionGroup states *Range / Symbol Limit Description*

kOff 'kOff' FunctionGroup is in Off state. kRunning 'kRunning' FunctionGroup is in running state. kUpdate 'kUpdate' FunctionGroup is in update state. kVerify 'kVerify' FunctionGroup is in verify state.

<span id="page-30-2"></span>**Table 9.1: Implementation Data Type - FunctionGroupStates**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-30-1"></span>**9.1 Type definitions**

31 of 41

<span id="page-31-0"></span>**9.2 State Management Provided Interfaces**

*Kind* ProvidedPort *Interface* [TriggerIn](#page-31-2)

*Description* Value to be evaluated by State Management in a projectspecific way.

*Description* To be used by Adaptive (Platform) Applications to tigger State Management to change its internal state.

**Table 9.2: Port - TriggerIn\_{State}**

<span id="page-31-2"></span>**Table 9.3: Service Interfaces - TriggerIn**

**Table 9.4: Service Interface TriggerIn - Field: Trigger**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-31-1"></span>**9.2.1 State Management TriggerIn**

*Name* TriggerIn\_{State}

*Name* TriggerIn\_{StateGroup}

*Type* project\_specific

Port

*Variation*

Fields

32 of 41

Service Interface

*NameSpace* ara::sm

*Name* Trigger

*HasGetter* false *HasNotifier* false *HasSetter* true

<span id="page-32-0"></span>**9.2.2 State Management TriggerOut**

internal state.

*Name* TriggerOut\_{StateGroup}

*Type* project\_specific

changes within StateManagement

*Kind* ProvidedPort *Interface* [TriggerOut](#page-32-1)

*Description* To be used by Adaptive (Platform) Applications to be informed when State Management has changed its

**Table 9.5: Port - TriggerOut\_{State}**

<span id="page-32-1"></span>**Table 9.6: Service Interfaces - TriggerOut**

*Description* To be set by State Management in a projectspecific way to inform Adaptive (Platform) Applications about

**Table 9.7: Service Interface TriggerOut - Field: Notifier**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

*Name* TriggerOut\_{State}

Port

*Variation*

Fields

33 of 41

Service Interface

*NameSpace* ara::sm

*Name* Notifier

*HasGetter* true *HasNotifier* true *HasSetter* false

<span id="page-33-0"></span>**9.2.3 State Management TriggerInOut**

*Kind* ProvidedPort *Interface* [TriggerInOut](#page-33-1)

and to get information when it is carried out.

*Description* Value to be evaluated by State Management in a projectspecific way.

changes within StateManagement

*Description* To be used by Adaptive (Platform) Applications to tigger State Management to change its internal state

**Table 9.8: Port - TriggerInOut\_{State}**

<span id="page-33-1"></span>**Table 9.9: Service Interfaces - TriggerInOut**

**Table 9.10: Service Interface TriggerInOut - Field: Trigger**

*Description* To be set by State Management in a projectspecific way to inform Adaptive (Platform) Applications about

**Table 9.11: Service Interface TriggerInOut - Field: Notifier**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

*Name* TriggerInOut\_{State}

*Name* TriggerInOut\_{StateGroup}

Port

*Variation*

Fields

Service Interface

*NameSpace* ara::sm

*Name* Trigger

*HasGetter* false *HasNotifier* false *HasSetter* true

*Name* Notifier

*HasGetter* true *HasNotifier* true *HasSetter* false

34 of 41

*Type* project\_specific

*Type* project\_specific

The FunctionGroupState interface is obsolete. In current release of this document this

<span id="page-34-1"></span>**Table 9.12: Port - State\_{FunctionGroup}**

**Table 9.13: Service Interfaces - FunctionGroupState**

**Table 9.14: Service Interface FunctionGroupState - Field: FunctionGroupState**

*Description* Requests a new Function Group State or Machine State and gathers the ownership for this Function

5

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

*Description* Function Group State or Machine State to be set.

*Description* Contains the current status of the Function Group {Function Group}.

FunctionGroupState\_or\_MachineState

*Type* [FunctionGroupStates](#page-30-2)

interface is still available due to compatibility reasons for PHM, UCM and DIAG

*Kind* ProvidedPort *Interface* [FunctionGroupState](#page-34-1)

<span id="page-34-0"></span>**9.2.4 FunctionGroupState**

*Name* State\_{FunctionGroup}

*Name* FunctionGroupState

*Name* FunctionGroupState

*Type* [FunctionGroupStates](#page-30-2)

*Description* Provides handling of FunctionGroupStates.

Port

*Variation*

Fields

Methods

*Parameter*

35 of 41

Service Interface

*NameSpace* ara::sm

*HasGetter* true *HasNotifier* true *HasSetter* false

*Name* RequestState

Group.

*Variation*

*Direction* IN

4

**Table 9.15: Service Interface FunctionGroupState - Method: RequestState**

**Table 9.16: Service Interface FunctionGroupState - Method: ReleaseRequest**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

State change service interface

State change service interface

*Description* Releases the current ownership of a Function Group or Machine State.

The potential errors values returned using State Managements Function Group

The potential errors values returned using State Managements Function Group

*Application Error Set*

*Application Error Set*

36 of 41

[Function-](#page-36-3)[GroupSta](#page-36-3)[teErrorSet](#page-36-3)

[Function-](#page-36-3)[GroupSta](#page-36-3)[teErrorSet](#page-36-3)

*Name* ReleaseRequest

<span id="page-36-0"></span>**9.3 Application Errors**

<span id="page-36-1"></span>**9.3.1 Application Error Domain**

<span id="page-36-2"></span>**9.3.2 Application Error Set**

37 of 41

*Error Set Name* FunctionGroupStateErrorSet

*Reference* [kInvalid](#page-36-4), [kFailed](#page-36-5), [kDelay](#page-36-6)

<span id="page-36-3"></span>service interface

*Name Code Description*

This chapter lists all application errors of [State Management](#page-5-1) Port

kSuccess 0 FunctionGroup State change request was executed successfully kInvalid 1 FunctionGroup State change request was invalid e,g, unknown state. kFailed 2 FunctionGroup State change request failed due to other reason. kDelay 3 FunctionGroup State change request was delayed due to

> <span id="page-36-6"></span><span id="page-36-5"></span><span id="page-36-4"></span>ownership. **Table 9.17: Application Errors of FunctionGroupStateErrors**

*Description* The potential errors values returned using State Managements Function Group State change

**Table 9.18: Application Errors of Set FunctionGroupStateErrorSet**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-37-0"></span>**9.4 State Management Required Interfaces**

*Kind* RequiredPort *Interface* PackageManagement

**Table 9.19: Port - PackageManagement**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-37-1"></span>**9.4.1 Update and Config Management**

*Name* PackageManagement

Port

*Description Variation*

38 of 41

<span id="page-37-2"></span>**9.4.1.1 PackageManagement CurrentStatus**

**FOR** NetworkHandle **:**

<span id="page-38-0"></span>**9.4.2 Network Management**

*Name* NetworkState\_{NetworkHandle}

Management!

Port

*Variation*

<span id="page-38-1"></span>**9.4.2.1 NetworkManagement NetworkState**

*Kind* RequiredPort *Interface* NetworkState

MODEL**.**filterType**(**"NetworkHandle"**);**

<span id="page-38-2"></span>**A Interfunctional Cluster Interfaces**

No IFC-Interfaces are provided by [State Management](#page-5-1).

<span id="page-38-3"></span>**B Not applicable requirements**

<span id="page-38-6"></span>**C.1.1 Added Traceables in 19-11**

none

39 of 41

*Description* Provides information about network status per NetworkHandle. Intended to be only used by State

**Table 9.20: Port - NetworkState\_{NetworkHandle}**

<span id="page-38-4"></span>**C History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release 19-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-38-5"></span>**C.1 Constraint and Specification Item History of this document**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-39-0"></span>**C.1.2 Changed Traceables in 19-11**

<span id="page-39-1"></span>**C.1.3 Deleted Traceables in 19-11**

<span id="page-39-2"></span>**C.1.4 Added Constraints in 19-11**

<span id="page-39-3"></span>**C.1.5 Changed Constraints in 19-11**

<span id="page-39-4"></span>**C.1.6 Deleted Constraints in 19-11**

<span id="page-39-6"></span>**C.2.1 Added Traceables in 19-03**

[\[SWS\\_SM\\_00202\]](#page-24-5) Reset Execution

[\[SWS\\_SM\\_00020\]](#page-22-0) InternalState Propagation [\[SWS\\_SM\\_00021\]](#page-22-1) InternalState Influence

**Number Heading**

none

none

none

none

40 of 41

[\[SWS\\_SM\\_00500\]](#page-27-4) Virtualized/hierarchical State Management

[\[SWS\\_SM\\_00501\]](#page-28-4) Virtualized/hierarchical State Management internal State

**Table C.1: Changed Traceables in 19-11**

<span id="page-39-5"></span>**C.2 Constraint and Specification Item History of this document**

**Table C.2: Added Traceables in 19-03**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

**according to AUTOSAR Release 19-03**

**Number Heading**

<span id="page-40-0"></span>**C.2.2 Changed Traceables in 19-03**

[\[SWS\\_SM\\_00002\]](#page-18-0) Function Group State Change Request

[\[SWS\\_SM\\_00004\]](#page-18-2) Function Group State Change Request Result

[\[SWS\\_SM\\_00200\]](#page-24-3) Prevent Shutdown during to Update Session

[\[SWS\\_SM\\_00501\]](#page-28-4) Virtualized/hierarchical State Management internal State

**Table C.3: Changed Traceables in 19-03**

**Table C.4: Deleted Traceables in 19-03**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[\[SWS\\_SM\\_00003\]](#page-18-1) Function Group State Retrieval

[\[SWS\\_SM\\_00006\]](#page-19-2) Function Group Calibration Support

[\[SWS\\_SM\\_00201\]](#page-24-4) Supervision of Shutdown Prevention [\[SWS\\_SM\\_00302\]](#page-26-4) NetworkHandle to FunctionGroupState

[\[SWS\\_SM\\_00402\]](#page-27-3) Function Group State Change Results [\[SWS\\_SM\\_00500\]](#page-27-4) Virtualized/hierarchical State Management

[\[SWS\\_SM\\_00401\]](#page-27-2) Execution Management Results

<span id="page-40-1"></span>**C.2.3 Deleted Traceables in 19-03**

[SWS\_SM\_00010] Component (states)

<span id="page-40-2"></span>**C.2.4 Added Constraints in 19-03**

<span id="page-40-3"></span>**C.2.5 Changed Constraints in 19-03**

<span id="page-40-4"></span>**C.2.6 Deleted Constraints in 19-03**

none

none

none

41 of 41

[SWS\_SM\_00011] Component (states) Handling [SWS\_SM\_00012] Component (states) Registration [SWS\_SM\_00013] Component (states) Configuration [SWS\_SM\_00014] Component (states) Enforcement [SWS\_SM\_00015] Component (states) Transitions [SWS\_SM\_00102] Component States for Reset

**Number Heading**

**Number Heading**