• Updated method name in Interface towards Update And Configuration

• Added new error codes in Interface towards Update And Configuration

• Fixed error handling in Interface towards Update And Configuration

• Removed timeout supervision for

LastResetCause in Interface towards

• Added references from chapter 7 to

• Removed items regarding

Diagnostic Management

Management

Management

Management

update session

chapter 9

1 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

**Document Title** Specification of State

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 908

Management

**Document Change History**

• Interface towards Update And

• Interface towards Diagnostic Management updated

on Communication Groups • Interface towards Platform Health

Management updated

Communication Groups

changed to StateClient

interface removed

kept deprecated

Final to published

• Removed components

are now deprecated

• Initial release

2 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

Configuration Management updated

• Introduced Diagnostic Reset based

• Error reactions for supervised entity failures moved to State Management • Introduced PowerModes based on

• RequestState and ReleaseRequest

• Interface with ExecutionManagement

• RequestState and ReleaseRequest

• RequestState and ReleaseRequest

• State Managements internal states can now be influenced by "Trigger" and are distributed by "Notifier" fields

• Changed Document Status from

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Further applicable specification](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other Functional Clusters](#page-11-0) 12

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-16-0) 17

[7.1 State Management Responsibilities](#page-18-0) . . . . . . . . . . . . . . . . . . . . 19 [7.1.1 Machine State](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.1.1 Startup](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.1.2 Shutdown](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.1.3 Restart](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.2 Function Group State](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.3 State Management Architecture](#page-23-0) . . . . . . . . . . . . . . . . 24 [7.2 State Management and Adaptive \(Platform\) Applications](#page-24-0) . . . . . . . . 25 [7.2.1 Interaction between the SM and Adaptive Applications](#page-24-1) . . . . 25 [7.2.2 Synchronization across multiple Adaptive Applications](#page-26-0) . . . . 27 [7.2.2.1 PowerModes for Adaptive \(Platform\) Applications](#page-28-0) . . 29 [7.2.2.2 Diagnostic Reset for Adaptive \(Platform\) Applications](#page-29-0) 30

[7.3 Interaction with Platform Health Management](#page-30-0) . . . . . . . . . . . . . . 31 [7.4 Interaction with Diagnostic Management](#page-30-1) . . . . . . . . . . . . . . . . . 31 [7.5 Interaction with Update and Configuration Management](#page-32-0) . . . . . . . . 33 [7.6 Interaction with Network Management](#page-34-0) . . . . . . . . . . . . . . . . . . 35 [7.7 Interaction with Execution Management](#page-36-0) . . . . . . . . . . . . . . . . . 37 [7.8 State Management in a virtualized/hierarchical environment](#page-37-0) . . . . . . 38 [7.9 StateManagement lifecyle](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.9.1 Startup](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

4 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10

[4.1 Known limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 Platform dependencies](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Operating System Interface](#page-11-2) . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Execution Manager Interface](#page-11-3) . . . . . . . . . . . . . . . . . . 12 [5.1.3 Platform Health Management](#page-11-4) . . . . . . . . . . . . . . . . . . 12 [5.1.4 Diagnostic Management](#page-11-5) . . . . . . . . . . . . . . . . . . . . 12 [5.1.5 Update And Configuration Management](#page-11-6) . . . . . . . . . . . . 12 [5.1.6 Network Management](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Other dependencies](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[1.1 Interaction with AUTOSAR Runtime for Adaptive](#page-6-1) . . . . . . . . . . . . 7

**Table of Contents**

[7.9.2 Shutdown](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.9.3 Restart](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.10 Configuration](#page-38-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

[8 API specification](#page-39-0) 40

[9 Service Interfaces](#page-40-0) 41

[9.1 Type definitions](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [9.1.1 PowerMode types](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . 41 [9.1.2 DiagnosticReset types](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . 41

[9.1.3 Data types for Update And Configuration Managemet inter-](#page-41-0)

[9.2 Provided Service Interfaces](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.2.1 State Management TriggerIn](#page-42-1) . . . . . . . . . . . . . . . . . . 43 [9.2.2 State Management TriggerOut](#page-43-0) . . . . . . . . . . . . . . . . . 44 [9.2.3 State Management TriggerInOut](#page-44-0) . . . . . . . . . . . . . . . . 45 [9.2.4 UpdateRequest](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.2.5 Application interaction](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [9.2.5.1 PowerMode](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . 48 [9.2.5.2 DiagnosticReset](#page-47-2) . . . . . . . . . . . . . . . . . . . . 48

[9.3 Required Service Interfaces](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50 [9.3.1 Network Management](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . 50 [9.3.1.1 NetworkManagement NetworkState](#page-49-2) . . . . . . . . . 50

[9.4 Application Errors](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [9.4.1 StateManagement Error Domain](#page-50-1) . . . . . . . . . . . . . . . . 51

[A Interfunctional Cluster Interfaces](#page-50-2) 51

[B Not applicable requirements](#page-50-3) 51

[C History of Constraints and Specification Items](#page-50-4) 51

[to AUTOSAR Release R21-11](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . 52 [C.1.1 Added Traceables in R21-11](#page-51-1) . . . . . . . . . . . . . . . . . . 52 [C.1.2 Changed Traceables in R21-11](#page-52-0) . . . . . . . . . . . . . . . . . 53 [C.1.3 Deleted Traceables in R21-11](#page-52-1) . . . . . . . . . . . . . . . . . 53 [C.1.4 Added Constraints in R21-11](#page-52-2) . . . . . . . . . . . . . . . . . . 53 [C.1.5 Changed Constraints in R21-11](#page-52-3) . . . . . . . . . . . . . . . . 53 [C.1.6 Deleted Constraints in R21-11](#page-52-4) . . . . . . . . . . . . . . . . . 53

[to AUTOSAR Release R20-11](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [C.2.1 Added Traceables in R20-11](#page-53-1) . . . . . . . . . . . . . . . . . . 54 [C.2.2 Changed Traceables in R20-11](#page-54-0) . . . . . . . . . . . . . . . . . 55 [C.2.3 Deleted Traceables in R20-11](#page-54-1) . . . . . . . . . . . . . . . . . 55 [C.2.4 Added Constraints in R20-11](#page-54-2) . . . . . . . . . . . . . . . . . . 55 [C.2.5 Changed Constraints in R20-11](#page-54-3) . . . . . . . . . . . . . . . . 55 [C.2.6 Deleted Constraints in R20-11](#page-54-4) . . . . . . . . . . . . . . . . . 55

[C.1 Constraint and Specification Item History of this document according](#page-51-0)

[C.2 Constraint and Specification Item History of this document according](#page-53-0)

5 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[action](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42

[C.3 Constraint and Specification Item History of this document according](#page-55-0)

[C.4 Constraint and Specification Item History of this document according](#page-56-0)

6 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[to AUTOSAR Release R19-11](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . 56 [C.3.1 Added Traceables in 19-11](#page-55-1) . . . . . . . . . . . . . . . . . . . 56 [C.3.2 Changed Traceables in 19-11](#page-55-2) . . . . . . . . . . . . . . . . . . 56 [C.3.3 Deleted Traceables in 19-11](#page-55-3) . . . . . . . . . . . . . . . . . . 56 [C.3.4 Added Constraints in 19-11](#page-55-4) . . . . . . . . . . . . . . . . . . . 56 [C.3.5 Changed Constraints in 19-11](#page-55-5) . . . . . . . . . . . . . . . . . 56 [C.3.6 Deleted Constraints in 19-11](#page-55-6) . . . . . . . . . . . . . . . . . . 56

[to AUTOSAR Release R19-03](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . 57 [C.4.1 Added Traceables in 19-03](#page-56-1) . . . . . . . . . . . . . . . . . . . 57 [C.4.2 Changed Traceables in 19-03](#page-56-2) . . . . . . . . . . . . . . . . . . 57 [C.4.3 Deleted Traceables in 19-03](#page-56-3) . . . . . . . . . . . . . . . . . . 57 [C.4.4 Added Constraints in 19-03](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [C.4.5 Changed Constraints in 19-03](#page-57-1) . . . . . . . . . . . . . . . . . 58 [C.4.6 Deleted Constraints in 19-03](#page-57-2) . . . . . . . . . . . . . . . . . . 58

<span id="page-6-0"></span>**1 Introduction and functional overview**

cluster within the [Adaptive Platform Services](#page-8-0).

[workHandle](#page-7-2)) of [Network Management](#page-7-3).

[Network Managements](#page-7-3) State.

configured to have write permissions).

[AUTOSAR Adaptive Platform](#page-8-1).

[Foundation](#page-8-4)

[Platform](#page-8-1) [Application](#page-8-2) or [Adaptive Application](#page-8-3).

This document is the software specification of the [State Management](#page-7-1) functional

[State Management](#page-7-1) is responsible for determination the state of any of its internal statemachines, based on information received from other [AUTOSAR Adaptive](#page-8-1)

[State Management](#page-7-1) controls state of (partial networks using provided fields ([Net-](#page-7-2)

[State Management](#page-7-1) interacts with the [Execution Management](#page-7-4) to request [Func](#page-7-5)[tion Groups](#page-7-5) and the [Machine State](#page-7-6) to enter specific states that are determined by project requirements. [Function Group States](#page-7-7) might additionally depend on

[State Management](#page-7-1) provides access to its internal state via ara::com services. A particular service implements one of standardized service interfaces. The service interfaces have fields for getting current state (field "Notifier" (see section [9.2.2\)](#page-43-0) ) and requesting new state (field "Trigger" (see section [9.2.1\)](#page-42-1)). [AUTOSAR Adaptive](#page-8-1) [Platform](#page-8-1) [Applications](#page-8-2) or [Adaptive Applications](#page-8-3) can use the fields for reacting on the system state changes or for influencing the system state(when they are

Chapter [7](#page-16-0) describes how [State Management](#page-7-1) concepts are realized within the

The set of programming interfaces to the [Adaptive Applications](#page-8-3) is called AUTOSAR Runtime for Adaptive (ARA). APIs accessed by [State Management](#page-7-1) using the interfunctional cluster API is described in Appendix [A](#page-50-2) which is not part of ARA.

The Adaptive AUTOSAR Services are provided via mechanisms provided by the [Communication Management](#page-7-8) functional cluster [\[1\]](#page-9-2) of the [Adaptive Platform](#page-8-4)

7 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-6-1"></span>**1.1 Interaction with AUTOSAR Runtime for Adaptive**

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Terms: Description:**

<span id="page-7-8"></span>Communication Management

<span id="page-7-13"></span>Update And Configuration Man-

[\[1\]](#page-9-2)

agement [\[7\]](#page-9-8)

The glossary below includes acronyms and abbreviations relevant to the [State Man-](#page-7-1)

<span id="page-7-1"></span>State Management The element defining modes of operation for [AUTOSAR Adap-](#page-8-1)

<span id="page-7-4"></span>Execution Management [\[3\]](#page-9-4) The element of the [AUTOSAR Adaptive Platform](#page-8-1) responsi-

<span id="page-7-12"></span>Platform Health Management [\[4\]](#page-9-5) A [Functional Cluster](#page-8-5) within the [Adaptive Platform](#page-8-4)

<span id="page-7-3"></span>Network Management [\[5\]](#page-9-6) A [Functional Cluster](#page-8-5) within the [Adaptive Platform](#page-8-0)

<span id="page-7-11"></span>Diagnostic Management [\[6\]](#page-9-7) A [Functional Cluster](#page-8-5) within the [Adaptive Platform](#page-8-0)

<span id="page-7-2"></span>Network Handle Network Handles are provided by [Network Management](#page-7-3). A

<span id="page-7-5"></span>Function Group A [Function Group](#page-7-5) is a set of coherent [Modelled Pro-](#page-7-10)

<span id="page-7-7"></span>Function Group State The element of [State Management](#page-7-1) that characterizes the cur-

<span id="page-7-6"></span>[Machine Manifest](#page-8-8) [\[8\]](#page-9-9). Machine State The state of [Function Group](#page-7-5) "MachineFG" with some pre-

[cation](#page-8-3).

<span id="page-7-14"></span>Execution Manifest [Manifest](#page-8-9) file to configure execution of an [Adaptive Appli-](#page-8-3)

8 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-7-9"></span>process A [process](#page-7-9) refers to the OS concept of a running process.

<span id="page-7-10"></span>[Modelled Process](#page-7-10). Modelled Process A [Modelled Process](#page-7-10) is an instance of an [Executable](#page-8-6) to

are active on the platform at any given time.

[tive Platform](#page-8-1) and [Adaptive Applications](#page-8-3).

[Services](#page-8-0). Part of [Communication Management](#page-7-8).

handle represents a set of (partial) networks.

to refer to the OS concept of a running process.

[Modelled Processes](#page-7-10)) are started or terminated.

control [processes](#page-7-9) of user level [Applications](#page-8-2).

defined states (Startup/Shutdown/Restart).

[Group State](#page-7-7) (but at exactly one [Function Group](#page-7-5)).

[tive Platform](#page-8-1). It allows flexible definition of functions which

ble for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-8-1)

A [Functional Cluster](#page-8-5) within the [Adaptive Platform](#page-8-4)

A [Functional Cluster](#page-8-5) within the [Adaptive Platform](#page-8-0)

**Attention:** [process](#page-7-9) is **not equal** to [Modelled Process](#page-7-10) (see below). Hence each [Modelled Process](#page-7-10) has at some time a related (OS) process but a process may not always have a related

be executed on a [Machine](#page-8-7) and has a 1:1 association with the ARXML/Meta-Model element [Modelled Process](#page-7-10). This document also uses the term process (without the "modelled" prefix)

[cesses](#page-7-10) which need to be controlled consistently. Depending on the state of the [Function Group](#page-7-5), [processes](#page-7-9) (related to the

[Modelled Processes](#page-7-10) can belong to more than one [Function](#page-7-7)

"MachineFG" is a [Function Group](#page-7-5) with a predefined name, which is mainly used to control [Machine](#page-8-7) lifecycle and [pro](#page-7-9)[cesses](#page-7-9) of platform level [Applications](#page-8-2). Other [Function](#page-7-5) [Groups](#page-7-5) are sort of general purpose tools used (for example) to

rent status of a set of (functionally coherent) user-level [Appli](#page-8-2)[cations](#page-8-2). The set of [Function Groups](#page-7-5) and their [Function](#page-7-7) [Group States](#page-7-7) is machine specific and are configured in the

[agement](#page-7-1) module that are not included in the AUTOSAR glossary[\[2\]](#page-9-3).

[Foundation](#page-8-4)

[Foundation](#page-8-4)

[Services](#page-8-0)

[Services](#page-8-0)

[ifest](#page-8-8) holds all configuration information which cannot be as-

signed to a specific [Executable](#page-8-6) or [process](#page-7-9).

<span id="page-8-8"></span>Machine Manifest [Manifest](#page-8-9) file to configure a [Machine](#page-8-7). The [Machine Man-](#page-8-8)

**Table 2.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[2\]](#page-9-3) AUTOSAR Glossary or [\[8\]](#page-9-9) TPS Manifest Specification – they are repeated here for

**Table 2.2: Glossary-defined Technical Terms**

9 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

tracing purposes.

**Term Description**

<span id="page-8-12"></span><span id="page-8-11"></span><span id="page-8-10"></span><span id="page-8-6"></span><span id="page-8-5"></span>Identity and Access Manage-

<span id="page-8-9"></span><span id="page-8-4"></span><span id="page-8-3"></span><span id="page-8-2"></span><span id="page-8-1"></span><span id="page-8-0"></span>Adaptive Application see [\[2\]](#page-9-3) AUTOSAR Glossary Application see [\[2\]](#page-9-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-9-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-9-3) AUTOSAR Glossary Adaptive Platform Services see [\[2\]](#page-9-3) AUTOSAR Glossary Manifest see [\[2\]](#page-9-3) AUTOSAR Glossary Executable see [\[2\]](#page-9-3) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-9-3) AUTOSAR Glossary Software Cluster see [\[2\]](#page-9-3) AUTOSAR Glossary Diagnostic Address see [\[2\]](#page-9-3) AUTOSAR Glossary

<span id="page-8-7"></span>ment see [\[2\]](#page-9-3) AUTOSAR Glossary Machine see [\[2\]](#page-9-3) AUTOSAR Glossary Service see [\[2\]](#page-9-3) AUTOSAR Glossary Service Interface see [\[2\]](#page-9-3) AUTOSAR Glossary Service Discovery see [\[2\]](#page-9-3) AUTOSAR Glossary

<span id="page-9-0"></span>**3 Further applicable specification**

<span id="page-9-2"></span>[1] Specification of Communication Management

<span id="page-9-4"></span>[3] Specification of Execution Management

<span id="page-9-6"></span>[5] Specification of Network Management

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-9-5"></span>[4] Specification of Platform Health Management AUTOSAR\_SWS\_PlatformHealthManagement

AUTOSAR\_SWS\_NetworkManagement

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-9-10"></span>[9] Requirements of State Management AUTOSAR\_RS\_StateManagement

<span id="page-9-8"></span>[7] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigurationManagement

AUTOSAR\_TR\_Glossary

<span id="page-9-7"></span>[6] Specification of Diagnostics

<span id="page-9-9"></span>[8] Specification of Manifest

AUTOSAR\_SWS\_Diagnostics

AUTOSAR\_SWS\_CommunicationManagement

[ment](#page-7-1) are:

<span id="page-9-3"></span>[2] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

The main documents that serve as input for the specification of the [State Manage-](#page-7-1)

10 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-10-0"></span>**4 Constraints and assumptions**

cussed with [Diagnostic Management](#page-7-11).

<span id="page-10-2"></span>**4.2 Applicability to car domains**

This section lists known limitations of [State Management](#page-7-1) and their relation to this release of the [AUTOSAR Adaptive Platform](#page-8-1) with the intent to provide an indication how [State Management](#page-7-1) within the context of the [AUTOSAR Adaptive Platform](#page-8-1)

The following functionality is mentioned within this document but is not (fully) specified

• Section [7.2](#page-24-0) This document will show the basic principles of the intended functionality of [State Management](#page-7-1). To enable [State Management](#page-7-1) to be portable, in future versions of this document standardized fields and values shall be intro-

• Section [7.4](#page-30-1) Communication Control for Diagnostic reasons this is not yet dis-

If a superior [State Management](#page-7-1) instance to the one from the ECU is available in a hierarchical car context, the [State Management](#page-7-1) of the ECU shall also evaluate events generated by the superior instance of [State Management](#page-7-1). Section [7.8](#page-37-0) will

11 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-10-1"></span>**4.1 Known limitations**

will evolve in future releases.

in this release:

duced.

give further details.

<span id="page-11-0"></span>**5 Dependencies to other Functional Clusters**

dencies are abstracted by the [Execution Management](#page-7-4).

[State Management](#page-7-1) has no direct interface to the Operating System. All OS depen-

[State Management](#page-7-1) is dependent on [Execution Management](#page-7-4) to start and stop processes - as part of defined [Function Groups](#page-7-5) or [Machine States](#page-7-6). [State](#page-7-1) [Management](#page-7-1) therefore uses the API referenced in Appendix [A](#page-50-2) and defined in [\[3\]](#page-9-4). [State Management](#page-7-1) additionally uses the StateClient functionality of [Execution](#page-7-4) [Management](#page-7-4) to inform [Execution Management](#page-7-4) about [State Managements](#page-7-1) Pro-

[State Management](#page-7-1) is dependent on the [Platform Health Management](#page-7-12) [\[4\]](#page-9-5) functional cluster. [Platform Health Management](#page-7-12) supervises configured entities and informs [State Management](#page-7-1) when any of these entities fails. [State Manage](#page-7-1)[ment](#page-7-1) implements the actions needed to recover from such failed supervisions in a

[State Management](#page-7-1) is dependent on the [Diagnostic Management](#page-7-11) [\[6\]](#page-9-7) functional cluster. [Diagnostic Management](#page-7-11) request different reset types for a [Diagnostic](#page-8-10) [Address](#page-8-10) at [State Management](#page-7-1). [State Management](#page-7-1) implements the actions in a project specific way and prevents the system from shutting down during an active

[State Management](#page-7-1) is dependent on the [Update and Configuration Manage](#page-7-13)[ment](#page-7-13) [\[7\]](#page-9-8) functional cluster. [Update and Configuration Management](#page-7-13) coordinates the update sequence with [State Management](#page-7-1) to set a set of [Function](#page-7-5)

12 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-11-1"></span>**5.1 Platform dependencies**

<span id="page-11-2"></span>**5.1.1 Operating System Interface**

<span id="page-11-3"></span>**5.1.2 Execution Manager Interface**

<span id="page-11-4"></span>**5.1.3 Platform Health Management**

<span id="page-11-5"></span>**5.1.4 Diagnostic Management**

<span id="page-11-6"></span>**5.1.5 Update And Configuration Management**

[Groups](#page-7-5)(affected by the update) to dedicated states.

cess State.

project specific way.

diagnostics session.

[State Management](#page-7-1) is dependent on the [Network Management](#page-7-3) [\[5\]](#page-9-6) functional cluster. [Network Management](#page-7-3) provides multiple NetworkHandle fields which represents a set of (partial) networks. [State Management](#page-7-1) evaluates the NetworkCurrentState field to set [Function Groups](#page-7-5) to the corresponding [Function Group State](#page-7-7) and set the NetworkRequestedState field in dependency of [Function Groups](#page-7-5) and their [Function Group State](#page-7-7) . Additionally [State Management](#page-7-1) shall prevent network

13 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

from shutting down during an active update or diagnostic session.

<span id="page-12-0"></span>**5.1.6 Network Management**

<span id="page-12-1"></span>**5.2 Other dependencies**

Currently, there are no other library dependencies.

[\[SWS\\_SM\\_91008\]](#page-43-1) [\[SWS\\_SM\\_91009\]](#page-44-1) [\[SWS\\_SM\\_91015\]](#page-47-3) [\[SWS\\_SM\\_91017\]](#page-45-1)

[\[SWS\\_SM\\_91010\]](#page-50-6) [\[SWS\\_SM\\_91012\]](#page-40-4) [\[SWS\\_SM\\_91014\]](#page-41-1) [\[SWS\\_SM\\_91017\]](#page-45-1)

[\[SWS\\_SM\\_91013\]](#page-40-6) [\[SWS\\_SM\\_91014\]](#page-41-1) [\[SWS\\_SM\\_91018\]](#page-41-2) [\[SWS\\_SM\\_91019\]](#page-41-3)

[\[SWS\\_SM\\_91010\]](#page-50-6) [\[SWS\\_SM\\_91012\]](#page-40-4)

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-20"></span>**[RS\_AP\_00114]** C++ interface shall be

<span id="page-13-3"></span>**[RS\_AP\_00119]** Return values / application errors.

<span id="page-13-4"></span>**[RS\_AP\_00125]** Enumerator and constant names.

<span id="page-13-14"></span>**[RS\_AP\_00129]** Public types defined by

<span id="page-13-8"></span>**[RS\_AP\_00132]** noexcept behavior of API

<span id="page-13-9"></span>**[RS\_AP\_00134]** noexcept behavior of class

<span id="page-13-17"></span>**[RS\_AP\_00137]** Connecting run-time interface with model.

<span id="page-13-24"></span>**[RS\_AP\_00138]** Return type of asynchronous

<span id="page-13-25"></span>**[RS\_AP\_00139]** Return type of synchronous

<span id="page-13-2"></span>**[RS\_AP\_00142]** Handling of unsuccessful

<span id="page-13-13"></span>**[RS\_AP\_00143]** Use 32-bit integral types by default.

<span id="page-13-11"></span>**[RS\_AP\_00144]** Availability of a named

<span id="page-13-18"></span>**[RS\_AP\_00140]** Usage of "final specifier" in ara types.

functions

<span id="page-13-10"></span>**[RS\_AP\_00133]** noexcept behavior of move and

destructors

function calls.

function calls.

operations.

constructor.

The following tables reference the requirements specified in [\[9\]](#page-9-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

<span id="page-13-5"></span>**[RS\_AP\_00115]** Public namespaces. [\[SWS\\_SM\\_91004\]](#page-49-3) [\[SWS\\_SM\\_91007\]](#page-42-2)

<span id="page-13-7"></span><span id="page-13-1"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_SM\\_91015\]](#page-47-3) [\[SWS\\_SM\\_91017\]](#page-45-1) **[RS\_AP\_00122]** Type names. [\[SWS\\_SM\\_91011\]](#page-40-5) [\[SWS\\_SM\\_91012\]](#page-40-4)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_91020\]](#page-47-4)

[\[SWS\\_SM\\_91014\]](#page-41-1)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_91010\]](#page-50-6) [\[SWS\\_SM\\_91012\]](#page-40-4) [\[SWS\\_SM\\_91014\]](#page-41-1) [\[SWS\\_SM\\_91017\]](#page-45-1)

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

compatible with C++14.

<span id="page-13-21"></span>**[RS\_AP\_00116]** Header file name. [\[SWS\\_SM\\_NA\]](#page-50-5)

<span id="page-13-6"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_SM\\_91017\]](#page-45-1)

<span id="page-13-22"></span>**[RS\_AP\_00124]** Variable names. [\[SWS\\_SM\\_NA\]](#page-50-5)

<span id="page-13-19"></span><span id="page-13-12"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_SM\\_NA\]](#page-50-5) **[RS\_AP\_00128]** Error reporting. [\[SWS\\_SM\\_NA\]](#page-50-5)

functional clusters shall be

<span id="page-13-16"></span><span id="page-13-15"></span>**[RS\_AP\_00135]** Avoidance of shared ownership. [\[SWS\\_SM\\_NA\]](#page-50-5) **[RS\_AP\_00136]** Usage of string types. [\[SWS\\_SM\\_NA\]](#page-50-5)

<span id="page-13-23"></span>**[RS\_AP\_00141]** Usage of out parameters. [\[SWS\\_SM\\_NA\]](#page-50-5)

14 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

implementation without dynamic

designed to allow

memory allocation.

swap operations

[\[SWS\\_SM\\_91001\]](#page-42-3) [\[SWS\\_SM\\_91002\]](#page-43-2) [\[SWS\\_SM\\_91003\]](#page-44-2) [\[SWS\\_SM\\_91004\]](#page-49-3) [\[SWS\\_SM\\_91007\]](#page-42-2) [\[SWS\\_SM\\_91008\]](#page-43-1) [\[SWS\\_SM\\_91009\]](#page-44-1) [\[SWS\\_SM\\_91010\]](#page-50-6) [\[SWS\\_SM\\_91011\]](#page-40-5) [\[SWS\\_SM\\_91012\]](#page-40-4) [\[SWS\\_SM\\_91014\]](#page-41-1) [\[SWS\\_SM\\_91015\]](#page-47-3) [\[SWS\\_SM\\_91016\]](#page-45-2) [\[SWS\\_SM\\_91017\]](#page-45-1) [\[SWS\\_SM\\_91018\]](#page-41-2) [\[SWS\\_SM\\_91019\]](#page-41-3)

[\[SWS\\_SM\\_00001\]](#page-22-2) [\[SWS\\_SM\\_00005\]](#page-23-1) [\[SWS\\_SM\\_00006\]](#page-23-2) [\[SWS\\_SM\\_00400\]](#page-37-1) [\[SWS\\_SM\\_00401\]](#page-37-2) [\[SWS\\_SM\\_91011\]](#page-40-5) [\[SWS\\_SM\\_91012\]](#page-40-4) [\[SWS\\_SM\\_91013\]](#page-40-6) [\[SWS\\_SM\\_91014\]](#page-41-1) [\[SWS\\_SM\\_91015\]](#page-47-3) [\[SWS\\_SM\\_91016\]](#page-45-2) [\[SWS\\_SM\\_91017\]](#page-45-1)

[\[SWS\\_SM\\_00020\]](#page-25-0) [\[SWS\\_SM\\_00021\]](#page-25-1) [\[SWS\\_SM\\_00202\]](#page-33-0) [\[SWS\\_SM\\_00204\]](#page-33-1) [\[SWS\\_SM\\_00205\]](#page-33-2) [\[SWS\\_SM\\_00206\]](#page-33-3) [\[SWS\\_SM\\_00207\]](#page-34-1) [\[SWS\\_SM\\_00208\]](#page-34-2) [\[SWS\\_SM\\_00209\]](#page-32-1) [\[SWS\\_SM\\_91001\]](#page-42-3) [\[SWS\\_SM\\_91002\]](#page-43-2) [\[SWS\\_SM\\_91003\]](#page-44-2) [\[SWS\\_SM\\_91004\]](#page-49-3) [\[SWS\\_SM\\_91007\]](#page-42-2) [\[SWS\\_SM\\_91008\]](#page-43-1) [\[SWS\\_SM\\_91009\]](#page-44-1) [\[SWS\\_SM\\_91010\]](#page-50-6) [\[SWS\\_SM\\_91011\]](#page-40-5) [\[SWS\\_SM\\_91012\]](#page-40-4) [\[SWS\\_SM\\_91013\]](#page-40-6) [\[SWS\\_SM\\_91014\]](#page-41-1) [\[SWS\\_SM\\_91015\]](#page-47-3) [\[SWS\\_SM\\_91016\]](#page-45-2) [\[SWS\\_SM\\_91017\]](#page-45-1) [\[SWS\\_SM\\_91018\]](#page-41-2) [\[SWS\\_SM\\_91019\]](#page-41-3)

[\[SWS\\_SM\\_00020\]](#page-25-0) [\[SWS\\_SM\\_00021\]](#page-25-1) [\[SWS\\_SM\\_91001\]](#page-42-3) [\[SWS\\_SM\\_91002\]](#page-43-2) [\[SWS\\_SM\\_91003\]](#page-44-2) [\[SWS\\_SM\\_91007\]](#page-42-2) [\[SWS\\_SM\\_91008\]](#page-43-1) [\[SWS\\_SM\\_91009\]](#page-44-1)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_91020\]](#page-47-4)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_NA\]](#page-50-5)

[\[SWS\\_SM\\_91020\]](#page-47-4)

[\[SWS\\_SM\\_91020\]](#page-47-4)

[\[SWS\\_SM\\_CONSTR\\_00001\]](#page-38-5)

**Requirement Description Satisfied by**

requires interaction by the ARA

InstanceSpecifer shall not be copyable, but at most movable.

allowed in virtual functions.

<span id="page-14-12"></span><span id="page-14-6"></span>**[RS\_AP\_00151]** C++ Core Guidelines. [\[SWS\\_SM\\_NA\]](#page-50-5) **[RS\_AP\_00152]** Faults inside constructor. [\[SWS\\_SM\\_NA\]](#page-50-5)

<span id="page-14-13"></span>**[RS\_AP\_00154]** Internal namespaces. [\[SWS\\_SM\\_NA\]](#page-50-5)

coordinate and control multiple sets of [Applications](#page-8-2).

provide standardized interfaces.

15 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

restrict "this" to lvalues

initialization functions.

intended to be used by AUTOSAR applications and other Functional Clusters.

<span id="page-14-4"></span>**[RS\_AP\_00149]** Guidance on error handling. [\[SWS\\_SM\\_91010\]](#page-50-6)

<span id="page-14-7"></span>**[RS\_AP\_00145]** Availability of special member functions.

<span id="page-14-8"></span>**[RS\_AP\_00146]** Classes whose construction

<span id="page-14-10"></span>**[RS\_AP\_00148]** Default arguments are not

framework.

<span id="page-14-9"></span>**[RS\_AP\_00147]** Classes which are created by an

<span id="page-14-3"></span>**[RS\_AP\_00150]** Provide only interfaces that are

<span id="page-14-5"></span>**[RS\_AP\_00153]** Assignment operators should

<span id="page-14-11"></span>**[RS\_AP\_00155]** Avoidance of cluster-specific

<span id="page-14-0"></span>**[RS\_SM\_00001]** [State Management](#page-7-1) shall

<span id="page-14-1"></span>**[RS\_SM\_00004]** [State Management](#page-7-1) shall

<span id="page-14-2"></span>**[RS\_SM\_00005]** [State Management](#page-7-1) internal states.

[\[SWS\\_SM\\_00101\]](#page-31-0) [\[SWS\\_SM\\_00103\]](#page-31-1) [\[SWS\\_SM\\_00104\]](#page-31-2) [\[SWS\\_SM\\_00105\]](#page-31-3) [\[SWS\\_SM\\_00106\]](#page-32-2) [\[SWS\\_SM\\_00107\]](#page-32-3) [\[SWS\\_SM\\_00203\]](#page-32-4) [\[SWS\\_SM\\_91013\]](#page-40-6) [\[SWS\\_SM\\_91014\]](#page-41-1) [\[SWS\\_SM\\_91015\]](#page-47-3)

[\[SWS\\_SM\\_00103\]](#page-31-1) [\[SWS\\_SM\\_00104\]](#page-31-2)

[\[SWS\\_SM\\_00500\]](#page-37-3) [\[SWS\\_SM\\_00501\]](#page-37-4)

[\[SWS\\_SM\\_00005\]](#page-23-1) [\[SWS\\_SM\\_00006\]](#page-23-2)

[\[SWS\\_SM\\_00300\]](#page-35-0) [\[SWS\\_SM\\_00301\]](#page-35-1) [\[SWS\\_SM\\_00303\]](#page-36-1) [\[SWS\\_SM\\_00304\]](#page-36-2)

[\[SWS\\_SM\\_00105\]](#page-31-3)

[\[SWS\\_SM\\_91004\]](#page-49-3)

[\[SWS\\_SM\\_00302\]](#page-36-3)

**Requirement Description Satisfied by**

support diagnostic reset cause

provide an interface between [State Management](#page-7-1) instances.

support variant handling based

establish communication paths

16 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

support ECU reset

on calibration data.

control [Applications](#page-8-2) depending on dynamic communication paths .

dynamically.

<span id="page-15-1"></span>**[RS\_SM\_00100]** [State Management](#page-7-1) shall

<span id="page-15-2"></span>**[RS\_SM\_00101]** [State Management](#page-7-1) shall

<span id="page-15-5"></span>**[RS\_SM\_00200]** [State Management](#page-7-1) shall

<span id="page-15-0"></span>**[RS\_SM\_00300]** [State Management](#page-7-1) shall

<span id="page-15-3"></span>**[RS\_SM\_00400]** [State Management](#page-7-1) shall

<span id="page-15-4"></span>**[RS\_SM\_00401]** [State Management](#page-7-1) shall

<span id="page-16-0"></span>**7 Functional specification**

specific timeout.

interacts with.

faces of [Execution Management](#page-7-4).

fields provided by [State Management](#page-7-1).

ing the start of [Applications](#page-8-2).

ing execution of different reset types

value of [Network Management](#page-7-3)s NetworkHandle fields.

Please note that the semantics in the following chapter is not yet fully specified.

[State Management](#page-7-1) is a functional cluster contained in the [Adaptive Platform](#page-8-0) [Services](#page-8-0). [State Management](#page-7-1) is responsible for all aspects of Operational [State](#page-7-1) [Management](#page-7-1) including handling of incoming events, prioritization of these events/requests setting the corresponding internal States. Incoming events are issued when [AUTOSAR Adaptive Platform](#page-8-1) or [Adaptive Applications](#page-8-3) which are configured to have write access permissions change the value of "Trigger" fields provided by [State Management](#page-7-1). [State Management](#page-7-1) may consist of one or more state machines, which might be more or less loosely coupled depending on project needs.

Additionally the [State Management](#page-7-1) takes care of not shutting down the system as long as any diagnostic or update session is active as part of [State Managements](#page-7-1) internal State. [State Management](#page-7-1) supervises the shutdown prevention with a project-

In dependency of the current internal States, [State Management](#page-7-1) might decide to request [Function Groups](#page-7-5) or [Machine State](#page-7-6) to enter specific state by using inter-

[State Management](#page-7-1) is responsible for en- and disabling (partial) networks by means of [Network Management](#page-7-3). [Network Management](#page-7-3) provides ara::com fields (NetworkHandle) where each of the fields represents a set of (partial) networks. [State](#page-7-1) [Management](#page-7-1) can influence these fields in dependency of [Function Groups](#page-7-5) states and - vice versa - can set [Function Groups](#page-7-5) to a defined state depending on the

[Adaptive Applications](#page-8-3) and [AUTOSAR Adaptive Platform](#page-8-1) [Applications](#page-8-2) can register to the events of the "Notifier" fields provided by [State Management](#page-7-1). They can change their internal behavior based on the value provided in the fields. [Adaptive Applications](#page-8-3) and [AUTOSAR Adaptive Platform](#page-8-1) [Applications](#page-8-2) can influence the internal States of [State Management](#page-7-1) by writing to the "Trigger"

This chapter describes the functional behavior of [State Management](#page-7-1) and the relation to other [AUTOSAR Adaptive Platform](#page-8-1) [Applications](#page-8-2) [State Management](#page-7-1)

• Section [7.1](#page-18-0) covers the core [State Management](#page-7-1) run-time responsibilities includ-

• Section [7.2](#page-24-0) describes how [Adaptive Applications](#page-8-3) and [AUTOSAR Adap](#page-8-1)[tive Platform](#page-8-1) Applications could be influenced in their behavior based on provided "Notifier" fields of [State Management](#page-7-1) and how they can influence the

• Section [7.4](#page-30-1) covers several topics related to [Diagnostic Management](#page-7-11) includ-

17 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

internal states of [State Management](#page-7-1) by using provided "Trigger" fields.

• Section [7.5](#page-32-0) describes how [Update and Configuration Management](#page-7-13) inter-

• Section [7.6](#page-34-0) documents support provided by [Network Management](#page-7-3) to de- /activate (partial) networks in dependency of [Function Group States](#page-7-7) and

• Section [7.7](#page-36-0) describes how [Execution Management](#page-7-4) is used to change [Func-](#page-7-7)

• Section [7.8](#page-37-0) provides an introduction to how [State Management](#page-7-1) will work within

18 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

acts with [State Management](#page-7-1)

[tion Group State](#page-7-7) or [Machine State](#page-7-6).

a virtualized/hierarchical environment.

vice versa.

<span id="page-18-0"></span>**7.1 State Management Responsibilities**

[tity and Access Management](#page-8-11)).

[Adaptive Platform](#page-8-1) [Applications](#page-8-2):

and to issue resets of the system.

logic based on project-specific requirements.

requirements).

requirements).

[Function Group State](#page-7-7).

back Functionality.

[Management](#page-8-11).

[Management](#page-7-12).

sitions by requesting them from [Execution Management](#page-7-4).

[State Management](#page-7-1) is the functional cluster which is responsible for determining the current internal States, and for initiating [Function Group](#page-7-5) and [Machine State](#page-7-6) tran-

[State Management](#page-7-1) is the central point where any operation event is received that might have an influence to the internal States of [State Management](#page-7-1). The [State](#page-7-1)

• Event type (defined in project specific implementation based on project specific

• Event priority (defined in project specific implementation based on project specific

• Application identifier (Application identifier is not supported in this release. It is under discussion with FT-SEC if such an identifier could be provided by [Iden-](#page-8-11)

If an [State Managements](#page-7-1) internal State change is triggered then [Execution Man](#page-7-4)[agement](#page-7-4) may be requested to set [Function Groups](#page-7-5) or [Machine State](#page-7-6) into new

The state change request for [Function Groups](#page-7-5) can be issued by several [AUTOSAR](#page-8-1)

• [Platform Health Management](#page-7-12) to trigger error recovery, e.g. to activate fall-

• [Diagnostic Management](#page-7-11), to switch the system into different diagnostic states

• [Update and Configuration Management](#page-7-13) to switch the system into states where software or configuration can be updated and updates can be verified.

• [Network Management](#page-7-3) to coordinate required functionality and network state. This is no active request by [Network Management](#page-7-3). [Network Management](#page-7-3) provides several sets of NetworkHandle fields, where [State Management](#page-7-1) registers to and reacts on changes of these fields issued by [Network Management](#page-7-3).

The final decision if any effect is performed is taken by [State Managements](#page-7-1) internal

[Adaptive Applications](#page-8-3) may provide their own property or event via an ara com interface, where the [State Management](#page-7-1) is subscribing to, to trigger [State Manage](#page-7-1)[ment](#page-7-1) internal events. Since [State Management](#page-7-1) functionality is critical, access from other [Adaptive Applications](#page-8-3) must be secured, e.g. by [Identity and Access](#page-8-11)

• [State Management](#page-7-1) shall be monitored and supervised by [Platform Health](#page-7-12)

19 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[Management](#page-7-1) is responsible to evaluate these events and decide based on

• [State Management](#page-7-1) provides ara::com fields as interface to provide information

A [Machine State](#page-7-6) is a specific type of [Function Group State](#page-7-7) (see [7.1.2\)](#page-22-1). [Ma](#page-7-6)[chine States](#page-7-6) and all other [Function Group States](#page-7-7) are determined and requested by the [State Management](#page-7-1) functional cluster, see [7.1.3.](#page-23-0) The set of active States is significantly influenced by vehicle-wide events and modes which are evalu-

The [Function Group States](#page-7-7), including the [Machine State](#page-7-6), define the current set of running [Modelled Processes](#page-7-10). Each [Application](#page-8-2) can declare in its [Execution Manifests](#page-7-14) in which [Function Group States](#page-7-7) its [Modelled Pro-](#page-7-10)

The start-up sequence from initial state Startup to the point where [State Manage](#page-7-1)[ment](#page-7-1), SM, requests the initial running machine state Driving is illustrated in Figure [7.1](#page-20-0) as an example Driving [Function Group State](#page-7-7) is no mandatory [Function](#page-7-7)

20 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[State Management](#page-7-1) is responsible for handling the following states:

about its current internal States

• Function Group State see [7.1.2](#page-22-1)

ated into [State Managements](#page-7-1) internal States.

• Machine State see [7.1.1](#page-19-0)

<span id="page-19-0"></span>**7.1.1 Machine State**

[cesses](#page-7-10) have to be running.

[Group State](#page-7-7).

<span id="page-20-0"></span>**Figure 7.1: Start-up Sequence – from Startup to initial running state Driving**

An arbitrary state change sequence to machine state StateXYZ is illustrated in Figure [7.2.](#page-21-2) Here, on receipt of the state change request, [Execution Management](#page-7-4) terminates running [Modelled Processes](#page-7-10) and then starts [Modelled Processes](#page-7-10) active

21 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

in the new state before confirming the state change to [State Management](#page-7-1).

<span id="page-21-2"></span>**Figure 7.2: State Change Sequence – Transition to machine state StateXYZ**

[Execution Management](#page-7-4) will be controlled by [State Management](#page-7-1) and therefore it should not execute any [Function Group State](#page-7-7) changes on its own. This creates some expectations towards system configuration. The configuration shall be done in this way that [State Management](#page-7-1) will run in every [Machine State](#page-7-6) (this includes Startup, Shutdown and Restart). Above expectation is needed in order to ensure that there is always a software entity that can introduce changes in the current state of the [Machine](#page-8-7). If (for example) system integrator doesn't configure [State Manage](#page-7-1)[ment](#page-7-1) to be started in Startup [Machine State](#page-7-6), then [Machine](#page-8-7) will never be able transit to any other state and will be stuck forever in it. This also applies to any other

As mentioned in [7.1.1.1](#page-21-0) AUTOSAR assumes that [State Management](#page-7-1) will be configured to run in Shutdown. State transition is not a trivial system change and it can fail for a number of reasons. When ever this happens you may want [State Management](#page-7-1) to be still alive, so you can report an error and wait for further instructions. Please note that the very purpose of this state is to shutdown [Machine](#page-8-7) (this includes [State](#page-7-1) [Management](#page-7-1)) in a clean manner. Unfortunately this means that at some point [State](#page-7-1)

22 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[Machine State](#page-7-6) state that doesn't have [State Management](#page-7-1) configured.

<span id="page-21-0"></span>**7.1.1.1 Startup**

<span id="page-21-1"></span>**7.1.1.2 Shutdown**

[Management](#page-7-1) will no longer be available and it will not be able to report errors anymore.

As mentioned in [7.1.1.1](#page-21-0) AUTOSAR assumes that [State Management](#page-7-1) will be config-

If more than one group of functionally coherent [Applications](#page-8-2) is installed on the same machine, the [Machine State](#page-7-6) mechanism is not flexible enough to control these functional clusters individually, in particular if they have to be started and terminated with interleaving lifecycles. Many different [Machine States](#page-7-6) would be required in this

To support this use case, additional [Function Groups](#page-7-5) and [Function Group](#page-7-7) [States](#page-7-7) can be configured. Other use cases where starting and terminating individual groups of [Modelled Processes](#page-7-10) might be necessary including diagnostic and error

In general, [Machine States](#page-7-6) are used to control machine lifecycle (startup/shutdown/restart) and [Modelled Processes](#page-7-10) of platform level [Applications](#page-8-2) while other [Function Group States](#page-7-7) individually control [Modelled Processes](#page-7-10) which

<span id="page-22-2"></span>**[SWS\_SM\_00001]**{DRAFT} **Available Function Group (states)** d[State Manage](#page-7-1)[ment](#page-7-1) shall obtain available [Function Groups](#page-7-5) and their potential states from the [Machine Manifest](#page-8-8) to set-up the [Function Group](#page-7-5) specific state management.c

[Modelled Processes](#page-7-10) reference in their [Execution Manifest](#page-7-14) the states in which they want to be executed. A state can be any [Function Group State](#page-7-7), including a [Machine State](#page-7-6). For details see [\[8\]](#page-9-9), especially "Mode-dependent Startup Configura-

The arbitrary state change sequence as shown in Figure [7.2](#page-21-2) applies to state changes of any [Function Group](#page-7-5) - just replace "MachineState" by the name of the [Function](#page-7-5) [Group](#page-7-5). On receipt of the state change request, [Execution Management](#page-7-4) terminates not longer needed [Modelled Processes](#page-7-10) and then starts [Modelled Processes](#page-7-10) active in the new [Function Group State](#page-7-7) before confirming the state change to

From the point of view of [Execution Management](#page-7-4), [Function Groups](#page-7-5) are independent entities that doesn't influence each other. However from the point of view of [State Management](#page-7-1) this may not always be the true. Let's consider a simple use

23 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

ured to run in Restart. The reasons for doing so are the same as for [7.1.1.2.](#page-21-1)

case to cover all possible combinations of active functional clusters.

belong to groups of functionally coherent user level [Applications](#page-8-2).

Those errors will be handled in a implementation specific way.

<span id="page-22-0"></span>**7.1.1.3 Restart**

recovery.

*[\(RS\\_SM\\_00001\)](#page-14-0)*

[State Management](#page-7-1).

tion" chapter and "Function Groups" chapter.

<span id="page-22-1"></span>**7.1.2 Function Group State**

case of [Machine](#page-8-7) shutdown. From the point of view of [Execution Management](#page-7-4) [State Management](#page-7-1) (at some point in time) will request a [Machine State](#page-7-6) transition to Shutdown state. One of the [Modelled Processes](#page-7-10) configured to run in that particular state, will initiate OS / HW shutdown and the [Machine](#page-8-7) will power off. However from the point of view of [State Management](#page-7-1) you will need to asses, if it's valid to request a [Machine State](#page-7-6) transition to Shutdown state. Even if the assessment was positive and the [Machine](#page-8-7) can be powered off, project specific requirements may mandate to switch all available [Function Groups](#page-7-5) to Off state before we start power off sequence. For this reason we are considering existence of dependencies between [Function Groups](#page-7-5). Please note that currently those dependencies are implementation specific and configurable by integrator (i.e. all [Function Groups](#page-7-5) are

The system might contain calibration data for variant handling. This might include that some of the [Function Groups](#page-7-5) configured in the [Machine Manifest](#page-8-8) are not intended to be executed on this system. therefore [State Management](#page-7-1) has to evaluate calibration data to gather information about [Function Groups](#page-7-5) not configured for the

<span id="page-23-1"></span>**[SWS\_SM\_00005]**{DRAFT} **Function Group Calibration Support** d[State Man](#page-7-1)[agement](#page-7-1) shall receive information about deactivated [Function Groups](#page-7-5) from cali-

<span id="page-23-2"></span>**[SWS\_SM\_00006]**{DRAFT} **Function Group Calibration Support** d[State Man](#page-7-1)[agement](#page-7-1) shall decline the request of [Adaptive Applications](#page-8-3) and [AUTOSAR](#page-8-1) [Adaptive Platform](#page-8-1) [Applications](#page-8-2) to change the [Function Group State](#page-7-7) of a [Function Group](#page-7-5) which is not configured to run in this variant.c*[\(RS\\_SM\\_00001,](#page-14-0)*

[State Management](#page-7-1) is the functional cluster which is responsible for determining the current set of active [Function Group States](#page-7-7), including the [Machine State](#page-7-6), and for initiating State transitions by requesting them from [Execution Management](#page-7-4). [Execution Management](#page-7-4) performs the State transitions and controls the actual set

[State Management](#page-7-1) is the central point where new [Function Group States](#page-7-7) can be requested and where the requests are arbitrated, including coordination of contradicting requests from different sources. Additional data and events might need to be

[State Management](#page-7-1) functionality is highly project specific, and AUTOSAR decided against specifying functionality like the Classic Platforms BswM for the Adaptive Platform. It is planned to only specify set of basic service interfaces, and to encapsulate the actual arbitration logic into project specific code (e.g. a library), which can

24 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

The storage and reception of calibration data is implementation specific.

of running [Modelled Processes](#page-7-10), depending on the current States.

independent unless integrator change this).

bration data.c*[\(RS\\_SM\\_00001,](#page-14-0) [RS\\_SM\\_00300\)](#page-15-0)*

<span id="page-23-0"></span>**7.1.3 State Management Architecture**

system variant

*[RS\\_SM\\_00300\)](#page-15-0)*

considered for arbitration.

be plugged into the [State Management](#page-7-1) framework and has standardized interfaces between framework and arbitration logic, so the code can be reused on different plat-

The arbitration logic code might be individually developed or (partly) generated, based

An overview of the interaction of [State Management](#page-7-1), [AUTOSAR Adaptive Plat-](#page-8-1)

<span id="page-24-2"></span>**Figure 7.3: State Management Architecture**

Some [Adaptive Applications](#page-8-3), including [AUTOSAR Adaptive Platform](#page-8-1) [Ap](#page-8-2)[plications](#page-8-2), might have the need to interact with [State Management](#page-7-1). Therefor [State Management](#page-7-1) provides a service interface [TriggerOut](#page-43-3) with a [Notifier](#page-43-4)

25 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-24-0"></span>**7.2 State Management and Adaptive (Platform) Applications**

<span id="page-24-1"></span>**7.2.1 Interaction between the SM and Adaptive Applications**

[form](#page-8-1) [Applications](#page-8-2) and [Adaptive Applications](#page-8-3) is shown in Figure [7.3.](#page-24-2)

forms.

on standardized configuration parameters.

(see section [9.2.2\)](#page-43-0) field, where each [Adaptive Application](#page-8-3) can subscribe to, thus it is informed whenever a [State Managements](#page-7-1) internal State changes. When an [Adaptive Application](#page-8-3) recognizes the change it can carry out the appropriate ac-

In the opposite way each [Adaptive Application](#page-8-3) can influence the behavior of [State Management](#page-7-1) by writing to the [Trigger](#page-42-4) fields provided (as part of the service interface [TriggerIn](#page-42-5)) by [State Management](#page-7-1). Therefore the [Adaptive Applica](#page-8-3)[tion](#page-8-3) has to by configured in a way that write access to [State Managements](#page-7-1) fields

[State Management](#page-7-1) provides a third service interface([TriggerInOut](#page-44-3)), where both fields are available: [Trigger](#page-44-4) and [Notifier](#page-44-5). This combined field is provided with the intention that whenever the [Trigger](#page-44-4) field changes the [Notifier](#page-44-5) field changes as well after [State Management](#page-7-1) has carried out its operation issued by the [Trigger](#page-44-4)

<span id="page-25-0"></span>**[SWS\_SM\_00020] InternalState Propagation** d[State Management](#page-7-1) shall support implementation of multiple instances of [TriggerOut](#page-43-3) with a [Notifier](#page-43-4) field which reflect [State Managements](#page-7-1) internal states thus Application can get [State Man-](#page-7-1)

<span id="page-25-1"></span>**[SWS\_SM\_00021] InternalState Influence** d[State Management](#page-7-1) shall support implementation of multiple instances of [TriggerIn](#page-42-5) with a [Trigger](#page-42-4) field which affect [State Managements](#page-7-1) internal states thus Application can influence [State Manage-](#page-7-1)

Please note that the types (and therefore the content) of the provided fields are project-

An overview of the interaction of [State Management](#page-7-1) and [Adaptive Applica-](#page-8-3)

26 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[agements](#page-7-1) states.c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00005\)](#page-14-2)*

[ments](#page-7-1) states.c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00005\)](#page-14-2)*

[tions](#page-8-3) for a non-synchronized behavior is shown in Figure [7.4.](#page-26-1)

tion.

is granted.

change.

specific.

<span id="page-26-1"></span>**Figure 7.4: Non-Synchronized Application State handling**

Some scenarios in [AUTOSAR Adaptive Platform](#page-8-1) might require a more sophisticated handling, where a change in [State Managements](#page-7-1) internal state could only be finally carried out, when related [Modelled Processes](#page-7-10) have entered a dedicated

These triggers will be probably dedicated to a different set of Processes, depending on the functionality to be achieved. [State Management](#page-7-1) sees currently two different

• addressing all running [Modelled Processes](#page-7-10) in a machine for PowerModes

To have the possibility and flexibility to address different groups of [Modelled Pro](#page-7-10)[cesses](#page-7-10) a new communication pattern called CommunicationGroups (see SWS-

This pattern defines a kind of compound service with a proxy and a skeleton for the

27 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

• addressing running [Modelled Processes](#page-7-10) for diagnostic reset reasons.

<span id="page-26-0"></span>**7.2.2 Synchronization across multiple Adaptive Applications**

'State', which is triggered by [State Management](#page-7-1).

CommunicationManagement [\[1\]](#page-9-2)) was introduced.

• broadcast a message to all clients in the group

• send a message to a dedicated client in the group

server as well as for the clients.

With this approach a server can:

use-cases:

• can get a list of all clients in the group

• receive messages from the server

see SWS-CommunicationManagement)

• all clients answered the request

• all clients sent the expected answer

• send a reply to the server

Conclusively a client can

• receive the replies from all clients in the group

dently if the request could be fulfilled by the client or not.

send a message to all the clients in a group and can check if

[tions](#page-8-3) for a synchronized behavior is shown in Figure [7.5.](#page-28-1)

Please note that it is essential, that a client replies to each server request, indepen-

To have a unique understanding of the messages and replies these will be defined as a template and the tooling will generate corresponding proxies and skeletons.(for details

So now [State Management](#page-7-1) as a server of (multiple) CommunicationGroups can

If any of the clients did not answer or did not reply with the expected answer [State](#page-7-1) [Management](#page-7-1) can retry to achieve the requested state by addressing the misbehaving client directly. When the client still does not answer(or does not answer with expected reply) [State Management](#page-7-1) can do further project-specific actions. Due to the asynchronous nature of CommunicationGroups it is necessary that [State Management](#page-7-1) supervises the reception of the answers from all clients with a project-specific timeout.

An overview of the interaction of [State Management](#page-7-1) and [Adaptive Applica-](#page-8-3)

28 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-28-1"></span>**Figure 7.5: PowerModes as example of Synchronized Application State handling**

The PowerModes are intended to influence the internal behavior of all Processes in the system. Currently, there are three modes supported, but there might be more modes

• "On" : A [Modelled Process](#page-7-10) that receives this [PowerMode](#page-47-5) behaves normally as it has been spawned by ExecutionManagement. It is used to "undo" the other [PowerMode](#page-47-5) requests. [Modelled Processes](#page-7-10) that are just spawned should be-

• "Suspend" : This [PowerMode](#page-47-5) is intended to be used as a signal to the [Modelled](#page-7-10) [Processes](#page-7-10) that the system is suspended( e.g. to RAM or to disc). The implementation of the necessary actions(e.g. setting drivers to a proprietary mode, ...) will be project-specific and might depend on the environment(e.g. used OS).

• "Off" : A [Modelled Process](#page-7-10) that receives this [PowerMode](#page-47-5) behaves like it re-

This [PowerMode](#page-47-5) is used to realize the so called "late-wakeup", where a new wakeup reason is found during a proceeding shutdown(e.g. short-time low voltage). When the new wakeup reason is found an "On" request will be sent to the [Modelled Pro](#page-7-10)[cesses](#page-7-10), thus they can immediately continue with their "normal" work without the need to be spawned again(e.g. from the filesystem). A [Modelled Process](#page-7-10) which has just received the "Off" [PowerMode](#page-47-5) (and carried out the necessary actions) and receives a

29 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

ceives a SIGTERM from [Execution Management](#page-7-4), beside exiting.

<span id="page-28-0"></span>**7.2.2.1 PowerModes for Adaptive (Platform) Applications**

have like an "On" is requested as [PowerMode](#page-47-5).

introduced in future releases of this document.

The modes are defined as follows:

SIGTERM from [Execution Management](#page-7-4) afterward, can perform its shutdown much faster because it has already done all the necessary steps to be prepared for exiting.

[Modelled Processes](#page-7-10) that support the PowerModes are expected to behave like they would have received an "On" request when they are entering "Running" state when being spawned by [Execution Management](#page-7-4) to keep compatibility with [Modelled](#page-7-10)

**Figure 7.6: PowerModes for Adaptive (Platform) Applications**

Please note that [Modelled Processes](#page-7-10) that support either "Off" or "Suspend" or both

The service interface for the [PowerMode](#page-47-5), the defined messages and replies can be

The Diagnostic Reset Service is provided for Diagnostic Reset functionality of [Di](#page-7-11)[agnostic Management](#page-7-11). The rationale behind this is to change the behavior of [Modelled Processes](#page-7-10) without the need to terminate and restart them. This service is intended to influence [Modelled Processes](#page-7-10) that are addressed by [Diagnostic](#page-8-10) [Address](#page-8-10). If all [Modelled Processes](#page-7-10) or only a subset is affected depends on the system design. Therefore it is recommended to limit access to the service by IAM.

The reaction of the Adaptive (Platform) Applications to the request itself is project-

Details for the complete interaction of [Diagnostic Management](#page-7-11) and [State Man-](#page-7-1)

The service interface for the Diagnostic Reset, the defined messages, and replies can

30 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[agement](#page-7-1) can be found in [7.4](#page-30-1) Interaction with [Diagnostic Management](#page-7-11).

be found in [9.2.5.2](#page-47-2) Service Interface and [9.1.2](#page-40-3) Type definition.

[Processes](#page-7-10) which do not support the PowerModes.

of these PowerModes support the "On" [PowerMode](#page-47-5), too.

found in [9.2.5.1](#page-47-1) Service Interface and [9.1.1](#page-40-2) Type definition.

specific.

<span id="page-29-0"></span>**7.2.2.2 Diagnostic Reset for Adaptive (Platform) Applications**

Please note that this interface just provides means to the developer of [State Man-](#page-7-1)

[Platform Health Management](#page-7-12) is responsible for monitoring supervised entities via local supervision(s) and checking the status of health channels. Failures in local super- vision(s) will be accumulated in a global supervision. The scope of a global supervision is a single [Function Group](#page-7-5) (or a part of it). For details see SWS-PlatformHealthManagement[\[4\]](#page-9-5). As soon as a global supervision enters the stopped state or a health channel contains information that is relevant for [State Management](#page-7-1), [Platform Health Management](#page-7-12) will notify [State Management](#page-7-1) via C++ API provided by Platform Health Manager. C++ interface is provided as a class with virtual

When [State Management](#page-7-1) receives notification from [Platform Health Manage](#page-7-12)[ment](#page-7-12) it can evaluate the information from the notification and initiate the project-specific actions to recover from the failure(e.g. request [Execution Management](#page-7-4) to switch a [Function Group](#page-7-5) to another [Function Group State](#page-7-7), request [Execution Man-](#page-7-4)

Note: [Platform Health Management](#page-7-12) monitors the return of the RecoverHandler() with a configurable timeout. If after a configurable amount of retries the [State Man](#page-7-1)[agement](#page-7-1) will still not regularly return from the RecoveryHandler() [Platform Health](#page-7-12) [Management](#page-7-12) will do its own countermeasures by wrongly triggering or stop triggering

[Diagnostic Management](#page-7-11) is responsible for diagnosing, configuring and resetting [Diagnostic Addresses](#page-8-10). The relation between a [Diagnostic Addresses](#page-8-10) and a Software Cluster is project specific. The interface between [Diagnostic Manage](#page-7-11)[ment](#page-7-11) and [State Management](#page-7-1) is provided by [Diagnostic Management](#page-7-11) as C++ API. The interface is provided as a class with virtual functions, which have to be imple-

[Diagnostic Management](#page-7-11) provides the ara::diag::EcuResetRequest interface to forward ECU Reset service requests to [State Management](#page-7-1). [State Management](#page-7-1) processes the request and executes the reset of the [Diagnostic Address](#page-8-10) related en-

From [Diagnostic Management](#page-7-11) point of view several different reset types have to be carried out to fulfill functionality of [Diagnostic Management](#page-7-11). Because the inter-

31 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[agement](#page-7-1) to realize the project-specific needs for Diagnostic Reset use cases.

<span id="page-30-0"></span>**7.3 Interaction with Platform Health Management**

functions, which have to be implemented by [State Management](#page-7-1).

<span id="page-30-1"></span>**7.4 Interaction with Diagnostic Management**

pretation of the reset types (defined in ISO 14229-1)

[agement](#page-7-4) for a restart of the Machine, ...).

the serviced watchdog.

mented by [State Management](#page-7-1).

tity.

• hardReset

is done differently by each OEM, parts of the reset functionality have to be delegated by [State Management](#page-7-1) to [Adaptive Applications](#page-8-3) and AUTOSAR Adaptive Plat-

A "keyOffOnReset" may be translated by [State Managements](#page-7-1) internal logic to stop and start the [Function Group](#page-7-5) which relate to the requested [Diagnostic Ad-](#page-8-10)

A "softReset" may be translated by [State Managements](#page-7-1) internal logic to request [Modelled Processes](#page-7-10) (within the [Function Groups](#page-7-5) which relate to the requested [Diagnostic Address](#page-8-10)) to perform internal functionality without the need to terminate and start them again. Therefor [State Management](#page-7-1) provides a service interface in the scope of a CommunicationGroup. All [Modelled Processes](#page-7-10) which should support this feature have to use the ara::com methods and fields generated from the

<span id="page-31-0"></span>**[SWS\_SM\_00101]**{DRAFT} **Diagnostic Reset** d[State Management](#page-7-1) shall implement means to receive reset requests for [Diagnostic Addresses](#page-8-10) from [Diagnos](#page-7-11)[tic Management](#page-7-11). [State Management](#page-7-1) shall carry out the project specific actions

This functionality is project specific. So therefore the correct mapping has to be done

[State Management](#page-7-1) is the central point in the system, where a reset for the [Machine](#page-8-7) could be requested. So [State Management](#page-7-1) has to keep track of reset causes and

<span id="page-31-1"></span>**[SWS\_SM\_00103]**{DRAFT} **Diagnostic Reset Last Cause** d[State Management](#page-7-1) shall provide functionality to persist reset type before [Machine](#page-8-7) reset is carried out.c

<span id="page-31-2"></span>**[SWS\_SM\_00104]**{DRAFT} **Diagnostic Reset Last Cause Retrieval** d[State Man](#page-7-1)[agement](#page-7-1) shall read out the last persisted reset cause when [State Management](#page-7-1) is spawned. This reset cause has to be provided via C++ interface towards [Diagnostic](#page-7-11)

<span id="page-31-3"></span>**[SWS\_SM\_00105]**{DRAFT} **Diagnostic Reset Last Cause Reset** d[State Manage](#page-7-1)[ment](#page-7-1) shall reset the last persisted reset cause immediately after [State Management](#page-7-1)

When [State Management](#page-7-1) does not see any reason(project specific) to keep the machine alive any longer it will normally not shutdown the machine immediately, but will keep it alive for a configurable amount of time. Under some conditions it is needed that this waitingtime is reduced as much as possible (e.g. end of line diagnostics). This has

32 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

message and reply message definition provided in [9.1.2](#page-40-3)

has to reset the persistent reset cause when it is newly spawned.

has read out the current value.c*[\(RS\\_SM\\_00100,](#page-15-1) [RS\\_SM\\_00101\)](#page-15-2)*

for the specific reset type.c*[\(RS\\_SM\\_00100\)](#page-15-1)*

by the project specific code.

*[\(RS\\_SM\\_00100,](#page-15-1) [RS\\_SM\\_00101\)](#page-15-2)*

[Management](#page-7-11).c*[\(RS\\_SM\\_00100,](#page-15-1) [RS\\_SM\\_00101\)](#page-15-2)*

to be supported by [State Management](#page-7-1) too.

• keyOffOnReset

• softReset

form Applications.

[dresses](#page-8-10).

• customReset

<span id="page-32-2"></span>**[SWS\_SM\_00106]**{DRAFT} **Enabling of rapid shutdown** d[State Management](#page-7-1) shall implement means to reduce the waitingtime to shutdown the machine as much

There might be reasons that [Diagnostic Management](#page-7-11) needs to withdraw a previously enabled rapid shutdown. This usecase has to be supported by [State Manage-](#page-7-1)

<span id="page-32-3"></span>**[SWS\_SM\_00107]**{DRAFT} **Disabling of rapid shutdown** d[State Management](#page-7-1) shall implement means to set the waitingtime to shutdown the machine to the con-

[Update and Configuration Management](#page-7-13) is responsible for installing, removing or updating [Software Clusters](#page-8-12) as smallest updatable entity. To enable [Update](#page-7-13) [and Configuration Management](#page-7-13) to fulfill its functionality [State Management](#page-7-1) offers a service interface (see [9.2.4\)](#page-45-0) to be used by [Update and Configuration](#page-7-13)

Please note that system integrator has to limit usage of this interface to [Update and](#page-7-13) [Configuration Management](#page-7-13) by configuring [Identity and Access Manage-](#page-8-11)

In a first step [Update and Configuration Management](#page-7-13) will ask [State Man](#page-7-1)[agement](#page-7-1) if it is allowed to perform an update. The decision will depend on current state of the machine (or whole vehicle) and has to be done in a project specific way.

<span id="page-32-4"></span>**[SWS\_SM\_00203]**{DRAFT} **Start update session** d[State Management](#page-7-1) shall provide the service interface [UpdateRequest](#page-45-3) to [Update and Configuration Man](#page-7-13)[agement](#page-7-13) with the method call [RequestUpdateSession](#page-45-4) to check if an update can be

As soon as [State Management](#page-7-1) allows updating, it is necessary that [State Man](#page-7-1)[agement](#page-7-1) denies any further request for a new update session. To assure a higher consistency in the [AUTOSAR Adaptive Platform](#page-8-1), multiple update sessions at a

<span id="page-32-1"></span>**[SWS\_SM\_00209]**{DRAFT} **Preventing multiple update sessions** d[RequestUp](#page-45-4)[dateSession](#page-45-4) shall return [kNotAllowedMultipleUpdateSessions](#page-50-7) in case the method [RequestUpdateSession](#page-45-4) is called during an already active Update Sessionc

As soon as [State Management](#page-7-1) allows updating, it is necessary that [State Man-](#page-7-1)

However AUTOSAR fully recognizes that there could be valid reasons to restart/shutdown machine even during an active update session (e.g. low voltage, high temperature,...). For that reasons AUTOSAR does not prevent [State Management](#page-7-1) from

33 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-32-0"></span>**7.5 Interaction with Update and Configuration Management**

as possiblec*[\(RS\\_SM\\_00100\)](#page-15-1)*

figured valuec*[\(RS\\_SM\\_00100\)](#page-15-1)*

performed.c*[\(RS\\_SM\\_00100\)](#page-15-1)*

time shall be not allowed.

[agement](#page-7-1) prevents system from shutting down.

*[\(RS\\_SM\\_00004\)](#page-14-1)*

[ment](#page-7-1) too.

[Management](#page-7-13).

[ment](#page-8-11).

restarting/shutting down machine, but advises that such a decision should be carefully evaluated before being executed. Please note that AUTOSAR also recognizes that projects could have an arbitrary timeout restriction on the duration of the update session. This could be done for practical reasons and is allowed from the perspective of

Additionally [State Management](#page-7-1) has to persist the information about an ongoing update session, thus, after a machine restart (independently if restart was expected or not), [Update and Configuration Management](#page-7-13) can continue to update. To continue the update in a consistent way it will be needed that only a few [Function](#page-7-5) [Groups](#page-7-5) will be set to a meaningful [Function Group State](#page-7-7) (project specific). At least [Update and Configuration Management](#page-7-13) has to be in a running state.

<span id="page-33-1"></span>**[SWS\_SM\_00204]**{DRAFT} **Persist session status** d[State Management](#page-7-1) shall persist information about ongoing update session, thus it can be read out after any kind of

In some cases it is needed that [Update and Configuration Management](#page-7-13) issues a reset of the [Machine](#page-8-7) (expected reset), e.g. when [Functional Clusters](#page-8-5) like [State Management](#page-7-1), [Platform Health Management](#page-7-12) or [Execution Manage](#page-7-4)[ment](#page-7-4) are affected by the update. This has to be supported by [State Management](#page-7-1). At least this might be simply implemented by requesting [Machine State](#page-7-6) restart from

<span id="page-33-0"></span>**[SWS\_SM\_00202]**{DRAFT} **Reset Execution** d[State Management](#page-7-1) shall implement the service interface [UpdateRequest](#page-45-3) to [Update and Configuration Manage](#page-7-13)[ment](#page-7-13) with the method call [ResetMachine](#page-45-5) to request a [Machine](#page-8-7) reset.c*[\(RS\\_SM\\_-](#page-14-1)*

[Update and Configuration Management](#page-7-13) has to inform [State Management](#page-7-1) when no more operations for the update have to be done, thus [State Management](#page-7-1) can clear now the information about an ongoing update and can continue its regular job. Please note, that all [State Management](#page-7-1) activities after the [StopUpdateSession](#page-45-6) is requested are fully project specific, like setting the impacted [Function Groups](#page-7-5) into

<span id="page-33-2"></span>**[SWS\_SM\_00205]**{DRAFT} **Stop update session** d[State Management](#page-7-1) shall provide the service interface [UpdateRequest](#page-45-3) to [Update and Configuration Man](#page-7-13)[agement](#page-7-13) with the method call [StopUpdateSession](#page-45-6) thus it can inform [State Man-](#page-7-1)

During the update there will be up to three different steps, depending if a [Software](#page-8-12) [Cluster](#page-8-12) is installed, removed or updated. If and when the steps are done depends additionally on the success or fail of the previous steps. To support [Update and Con](#page-7-13)[figuration Management](#page-7-13) to request these steps [State Management](#page-7-1) provides

<span id="page-33-3"></span>**[SWS\_SM\_00206]**{DRAFT} **prepare update** d[State Management](#page-7-1) shall provide the service interface [UpdateRequest](#page-45-3) to [Update and Configuration Management](#page-7-13)

34 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

the AUTOSAR.

[Machine](#page-8-7) reset.c*[\(RS\\_SM\\_00004\)](#page-14-1)*

[Execution Management](#page-7-4).

a meaningful [Function Group State](#page-7-7).

[agement](#page-7-1) that the update session is finished.c*[\(RS\\_SM\\_00004\)](#page-14-1)*

three different methods as part of the service interface [UpdateRequest](#page-45-3).

*[00004\)](#page-14-1)*

with the method call [PrepareUpdate](#page-46-0) thus it can request [State Management](#page-7-1) to perform a preparation of the given [Function Groups](#page-7-5) to be updated.c*[\(RS\\_SM\\_00004\)](#page-14-1)*

<span id="page-34-1"></span>**[SWS\_SM\_00207]**{DRAFT} **prepare verify** d[State Management](#page-7-1) shall provide the service interface [UpdateRequest](#page-45-3) to [Update and Configuration Management](#page-7-13) with the method call [VerifyUpdate](#page-46-1) thus it can request [State Management](#page-7-1) to per-

<span id="page-34-2"></span>**[SWS\_SM\_00208]**{DRAFT} **prepare rollback** d[State Management](#page-7-1) shall provide the service interface [UpdateRequest](#page-45-3) to [Update and Configuration Manage](#page-7-13)[ment](#page-7-13) with the method call [PrepareRollback](#page-46-2) thus it can request [State Manage](#page-7-1)[ment](#page-7-1) to perform a preparation of the given [Function Groups](#page-7-5) to be rolled back.c

For updating a [Software Cluster](#page-8-12) [Update and Configuration Management](#page-7-13) will call the method [PrepareUpdate](#page-46-0) (as part of the service interface [Up](#page-45-3)[dateRequest](#page-45-3)) in a first step. [State Management](#page-7-1) will at least set all the [Function](#page-7-5) [Groups](#page-7-5), given as parameter, to Off state. In next step [Update and Configura](#page-7-13)[tion Management](#page-7-13) will perform the real update (e.g. exchange executable, change manifests,...). As following step [Update and Configuration Management](#page-7-13) uses the [VerifyUpdate](#page-46-1) to request [State Management](#page-7-1) to perform a verification of the update. Therefore [State Management](#page-7-1) will at least set all the [Function Groups](#page-7-5), given as parameter, to Verify state. These request will be reported to [Update and](#page-7-13) [Configuration Management](#page-7-13) as failed when any of the [Function Groups](#page-7-5) could not be set to the requested [Function Group State](#page-7-7). A failure will also be reported when one of these functions is called, before [State Management](#page-7-1) granted the right

When any of these steps fails, [Update and Configuration Management](#page-7-13) can decide to revert previous changes. Therefore [Update and Configuration Manage](#page-7-13)[ment](#page-7-13) uses [PrepareRollback](#page-46-2) function, where [State Management](#page-7-1) will at least set

When a [Software Cluster](#page-8-12) is removed by [Update and Configuration Man](#page-7-13)[agement](#page-7-13), [VerifyUpdate](#page-46-1) will never be called by [Update and Configuration](#page-7-13) [Management](#page-7-13). Contrary to that [PrepareUpdate](#page-46-0) will never be called, when a new

For more detail about the update process see sequence diagrams and descriptions in

To be portable between different ECUs the [Adaptive Applications](#page-8-3) should not have the need to know which networks are needed to fulfill its functionality, because on different ECUs the networks could be configured differently. To control the availability of

35 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

all the [Function Groups](#page-7-5), given as parameter, to Off state.

[Software Cluster](#page-8-12) is installed into the [Machine](#page-8-7).

<span id="page-34-0"></span>**7.6 Interaction with Network Management**

form a verification of the given [Function Groups](#page-7-5).c*[\(RS\\_SM\\_00004\)](#page-14-1)*

*[\(RS\\_SM\\_00004\)](#page-14-1)*

to update.

[\[7\]](#page-9-8).

networks for several [Adaptive Applications](#page-8-3) [State Management](#page-7-1) interacts with

[Network Management](#page-7-3) provides multiple instances of NetworkHandles, where each

The NetworkHandles are defined in the [Machine Manifest](#page-8-8) and are there assigned

An overview of the interaction of [State Management](#page-7-1), [Network Management](#page-7-3) and

**Figure 7.7: Switching Network State by "Trigger"**

<span id="page-35-0"></span>**[SWS\_SM\_00300]**{DRAFT} **NetworkHandle Configuration** d[State Management](#page-7-1) shall receive information about NetworkHandles and their associated [Function](#page-7-7)

Whenever (partial) networks are activated or deactivated from outside request and this set of (partial) networks is represented by a NetworkHandle in [Machine Manifest](#page-8-8) [Network Management](#page-7-3) will change the value of the corresponding NetworkHandle. [State Management](#page-7-1) is notified about the change, because it has registered to all availabe NetworkHandle fields. When [State Management](#page-7-1) recognizes a change in a fields value it sets the corresponding [Function Group](#page-7-5) in the [Function Group](#page-7-7)

[State](#page-7-7) where the NetworkHandle is configured for in the [Machine Manifest](#page-8-8).

<span id="page-35-1"></span>**[SWS\_SM\_00301]**{DRAFT} **NetworkHandle Registration** d[State Management](#page-7-1) shall register for all NetworkHandles provided by [Network Managements](#page-7-3) which are

36 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[Group States](#page-7-7) from [Machine Manifest](#page-8-8).c*[\(RS\\_SM\\_00400\)](#page-15-3)*

available from [Machine Manifest](#page-8-8).c*[\(RS\\_SM\\_00400\)](#page-15-3)*

[Network Management](#page-7-3) via a service interface.

[Adaptive Applications](#page-8-3) is shown in Figure [7.8.](#page-37-5)

represents a set of (partial) networks.

to a [Function Group State](#page-7-7).

<span id="page-36-3"></span>**[SWS\_SM\_00302]**{DRAFT} **NetworkHandle to FunctionGroupState** d[State Man](#page-7-1)[agement](#page-7-1) shall set [Function Groups](#page-7-5) to the corresponding [Function Group](#page-7-7) [State](#page-7-7) which is configured in the [Machine Manifest](#page-8-8) for the NetworkHandle when it

Vice versa [State Managements](#page-7-1) shall change the value of the NetworkHandle when a [Function Group](#page-7-5) has to change its [Function Group State](#page-7-7) and an association between this [Function Group State](#page-7-7) and the Network handle is available in [Machine Manifest](#page-8-8). [Network Management](#page-7-3) will recognize this change and will

<span id="page-36-1"></span>**[SWS\_SM\_00303]**{DRAFT} **FunctionGroupState to NetworkHandle** d[State Man](#page-7-1)[agement](#page-7-1) shall change the value of NetworkHandle when [Function Groups](#page-7-5) changes its [Function Group State](#page-7-7) and a NetworkHandle is associated to this

It might be needed that a [Function Group](#page-7-5) stays longer in its [Function Group](#page-7-7) [State](#page-7-7) when the causing (partial) network set has been switched off or a (partial) network is longer available than the causing [Function Group](#page-7-5) has been switched to [Function Group State](#page-7-7) 'Off'. This is called 'afterrun'. The corresponding timeout-

<span id="page-36-2"></span>**[SWS\_SM\_00304]**{DRAFT} **Network Afterrun** d[State Management](#page-7-1) shall support means to support 'afterrun' to switch off related [Function Groups](#page-7-5) or (partial) networks. The timeout value for this 'afterrun' has to be read from e.g. [Machine Mani-](#page-8-8)

[Execution Management](#page-7-4) is used to execute the [Function Group State](#page-7-7) changes. The decision to change the state of [Machine State](#page-7-6) or the [Function](#page-7-7) [Group State](#page-7-7) of [Function Groups](#page-7-5) might come from inside of [State Manage](#page-7-1)[ment](#page-7-1) based on [State Managements](#page-7-1) States (or other project specific requirements) or might be requested at [State Management](#page-7-1) from an external [Adaptive Appli-](#page-8-3)

An overview of the interaction of [State Management](#page-7-1), [Execution Management](#page-7-4)

37 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

change the state of the (partial) networks accordingly to the NetworkHandle.

[Function Group State](#page-7-7) in the [Machine Manifest](#page-8-8).c*[\(RS\\_SM\\_00400\)](#page-15-3)*

value has to be configured in [Machine Manifest](#page-8-8)

<span id="page-36-0"></span>**7.7 Interaction with Execution Management**

and [Adaptive Applications](#page-8-3) is shown in Figure [7.8.](#page-37-5)

[fest](#page-8-8).c*[\(RS\\_SM\\_00400\)](#page-15-3)*

[cation](#page-8-3).

recognizes a change in NetworkHandle value.c*[\(RS\\_SM\\_00401\)](#page-15-4)*

<span id="page-37-5"></span>**Figure 7.8: Switching FunctionGroup State by "Trigger"**

<span id="page-37-1"></span>**[SWS\_SM\_00400]**{DRAFT} **Execution Management** d[State Management](#page-7-1) shall use API of [Execution Management](#page-7-4) to change the state of [Machine State](#page-7-6) or

[Execution Management](#page-7-4) might not be able to carry out the requested [Function](#page-7-7) [Group State](#page-7-7) change due to several reasons (e.g. corrupted binary). [Execution](#page-7-4)

<span id="page-37-2"></span>**[SWS\_SM\_00401]**{DRAFT} **Execution Management Results** d[State Manage](#page-7-1)[ment](#page-7-1) shall evaluate the results of request to [Execution Management](#page-7-4). Based on the results [State Management](#page-7-1) may do project-specific actionsc*[\(RS\\_SM\\_00001\)](#page-14-0)*

<span id="page-37-0"></span>**7.8 State Management in a virtualized/hierarchical environment**

On an ECU several machines might run in a virtualized environment. Each of the virtual machines might contain an AUTOSAR Adaptive platform. So therefore each of the virtual machines contain [State Management](#page-7-1). To have coordinated control over the several virtual machines there has to be virtual machine which supervises the whole ECU state. This is not only valid for a virtualized environment, but for a hierarchical

<span id="page-37-3"></span>**[SWS\_SM\_00500]**{DRAFT} **Virtualized/hierarchical State Management** d[State](#page-7-1) [Management](#page-7-1) shall be able to register to the "Trigger" fields of a supervising [State](#page-7-1) [Management](#page-7-1) instance to receive information about the whole ECU state.c*[\(RS\\_SM\\_-](#page-15-5)*

<span id="page-37-4"></span>**[SWS\_SM\_00501]**{DRAFT} **Virtualized/hierarchical State Management internal State** d[State Management](#page-7-1) shall implement means to calculate its internal States

38 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[Function Group State](#page-7-7) of [Function Groups](#page-7-5).c*[\(RS\\_SM\\_00001\)](#page-14-0)*

[Management](#page-7-4) returns the result of the request.

environment, too.

*[00200\)](#page-15-5)*

based on information from a supervising [State Management](#page-7-1) instance.c*[\(RS\\_SM\\_-](#page-15-5)*

State management lifecycle fully depends on machine state. Details can be found in

State management lifecycle fully depends on machine state. Details can be found in

State management lifecycle fully depends on machine state. Details can be found in

State Management should be configured to run in every Machine State (this includes Startup, Shutdown and Restart) other than Off. This expectation is needed to ensure that there is always a software entity that can introduce changes in the current state of the Machine. If (for example) the system integrator does not configure State Management to be started in Startup Machine State, then Machine will never be able transit to

<span id="page-38-5"></span>**[SWS\_SM\_CONSTR\_00001]**{DRAFT} **Existence of State Management** dAt least one [Modelled Process](#page-7-10) with Process.functionClusterAffinity with the value STATE\_MANAGEMENT shall be configured to run in each MachineFG state except Off, whenever one such [Modelled Process](#page-7-10) is configured to run in MachineFG state

39 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

*[00200\)](#page-15-5)*

[7.1.1.1](#page-21-0)

[7.1.1.2](#page-21-1)

[7.1.1.3](#page-22-0)

<span id="page-38-1"></span>**7.9.1 Startup**

<span id="page-38-2"></span>**7.9.2 Shutdown**

<span id="page-38-3"></span>**7.9.3 Restart**

<span id="page-38-4"></span>**7.10 Configuration**

Startup.c*[\(RS\\_SM\\_00001\)](#page-14-0)*

any other state and will be stuck forever in it.

<span id="page-38-0"></span>**7.9 StateManagement lifecyle**

<span id="page-39-0"></span>**8 API specification**

in Chapter [9](#page-40-0) Service Interfaces.

[State Management](#page-7-1) does not provide any API. All functional interfaces will be found

40 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-40-0"></span>**9 Service Interfaces**

<span id="page-40-1"></span>**9.1 Type definitions**

<span id="page-40-2"></span>**9.1.1 PowerMode types**

<span id="page-40-5"></span>**[SWS\_SM\_91011]**{DRAFT} d

<span id="page-40-4"></span>**[SWS\_SM\_91012]**{DRAFT} d

*Kind* VALUE *Derived from* -

*[RS\\_AP\\_00119,](#page-13-3) [RS\\_AP\\_00125\)](#page-13-4)*

<span id="page-40-3"></span>**9.1.2 DiagnosticReset types**

<span id="page-40-6"></span>**[SWS\_SM\_91013]**{DRAFT} d

*Kind* STRING *Derived from* -

*Name* DiagnosticResetMsg

*Name* PowerModeRespMsg

*Range / Symbol Limit Description*

*Name* PowerModeMsg *Kind* STRING *Derived from* -

<span id="page-40-7"></span>switch

Suspend 'Suspend' prepare for suspend2ram.

<span id="page-40-8"></span>Management

kNotSupported 3 requested mode not supported.

kDone 0 requested mode sucessfully reached. kFailed 1 requested mode not reached.

Off 'Off' persist data preparation for shutdown.

c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00001,](#page-14-0) [RS\\_AP\\_00150,](#page-14-3) [RS\\_AP\\_00122\)](#page-13-1)*

*Description* Reply message from Process, which received PowerModeMessage from State

kBusy 2 cant process requested mode e.g. important things are ongoing.

c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00001,](#page-14-0) [RS\\_AP\\_00150,](#page-14-3) [RS\\_AP\\_00122,](#page-13-1) [RS\\_AP\\_00142,](#page-13-2)*

<span id="page-40-9"></span>5

41 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

*Range / Symbol Limit Description* On 'On' normal operation.

*Description* Message to all running Processes in the system to indicate a request for a PowerMode

4

*Description* Message to all Processes(in a SoftwareCluster) to indicate a request to perform

*Description* Reply message from Process, which received DiagnosticResetMessage from State

c*[\(RS\\_SM\\_00001,](#page-14-0) [RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00100,](#page-15-1) [RS\\_AP\\_00150,](#page-14-3) [RS\\_AP\\_00122,](#page-13-1)*

42 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

kBusy 2 can't perform reset(e.g. important things are ongoing).

<span id="page-41-0"></span>**9.1.3 Data types for Update And Configuration Managemet interaction**

Diagnostic SoftReset

c*[\(RS\\_SM\\_00001,](#page-14-0) [RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00100,](#page-15-1) [RS\\_AP\\_00122\)](#page-13-1)*

<span id="page-41-5"></span>Management

kDone 0 reset performed sucessfully. kFailed 1 reset not sucessfully performed.

kNotSupported 3 reset not supported.

*[RS\\_AP\\_00142,](#page-13-2) [RS\\_AP\\_00119,](#page-13-3) [RS\\_AP\\_00125\)](#page-13-4)*

*Range / Symbol Limit Description* SoftReset 'SoftReset' normal operation.

*Name* DiagnosticResetRespMsg

*Range / Symbol Limit Description*

<span id="page-41-1"></span>**[SWS\_SM\_91014]**{DRAFT} d

*Kind* VALUE *Derived from* -

<span id="page-41-2"></span>**[SWS\_SM\_91018]**{DRAFT} d

*Kind* VECTOR

<span id="page-41-3"></span>**[SWS\_SM\_91019]**{DRAFT} d

*Kind* STRING *Derived from* -

*Derived from* -

*Name* FunctionGroupListType

*Subelements* [FunctionGroupNameType](#page-41-4)

c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_AP\\_00150,](#page-14-3) [RS\\_AP\\_00122\)](#page-13-1)*

*Description* full qualified FunctionGroup shortName.

c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_AP\\_00150,](#page-14-3) [RS\\_AP\\_00122\)](#page-13-1)*

*Description* A list of FunctionGroups.

<span id="page-41-4"></span>*Name* FunctionGroupNameType

<span id="page-42-0"></span>**9.2 Provided Service Interfaces**

*Kind* ProvidedPort *Interface* [TriggerIn](#page-42-5)

*Description* Value to be evaluated by State Management in a projectspecific way.

c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00005,](#page-14-2) [RS\\_AP\\_00150,](#page-14-3) [RS\\_AP\\_00115\)](#page-13-5)*

43 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00005,](#page-14-2) [RS\\_AP\\_00150\)](#page-14-3)*

*Description* To be used by Adaptive (Platform) Applications to tigger State Management to change its internal state.

<span id="page-42-1"></span>**9.2.1 State Management TriggerIn**

<span id="page-42-3"></span>**[SWS\_SM\_91001]**{DRAFT} d

*Name* TriggerIn\_{State}

Port

*Variation*

Service Interface

<span id="page-42-2"></span>**[SWS\_SM\_91007]** d

*NameSpace* ara::sm

<span id="page-42-4"></span>*Field* Trigger

*HasGetter* false *HasNotifier* false *HasSetter* true

<span id="page-42-5"></span>*Name* TriggerIn\_{StateGroup}

*Type* project\_specific

<span id="page-43-0"></span>**9.2.2 State Management TriggerOut**

internal state.

c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00005,](#page-14-2) [RS\\_AP\\_00150\)](#page-14-3)*

<span id="page-43-4"></span><span id="page-43-3"></span>changes within State Management

c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00005,](#page-14-2) [RS\\_AP\\_00150,](#page-14-3) [RS\\_AP\\_00115\)](#page-13-5)*

*Kind* ProvidedPort *Interface* [TriggerOut](#page-43-3)

*Description* To be used by Adaptive (Platform) Applications to be informed when State Management has changed its

*Description* To be set by State Management in a projectspecific way to inform Adaptive (Platform) Applications about

44 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-43-2"></span>**[SWS\_SM\_91002]**{DRAFT} d

*Name* TriggerOut\_{State}

Port

*Variation*

Service Interface

<span id="page-43-1"></span>**[SWS\_SM\_91008]** d

*NameSpace* ara::sm

*Field* Notifier

*HasGetter* true *HasNotifier* true *HasSetter* false

*Name* TriggerOut\_{StateGroup}

*Type* project\_specific

<span id="page-44-0"></span>**9.2.3 State Management TriggerInOut**

*Kind* ProvidedPort *Interface* [TriggerInOut](#page-44-3)

<span id="page-44-3"></span>and to get information when it is carried out.

*Description* Value to be evaluated by State Management in a projectspecific way.

c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00005,](#page-14-2) [RS\\_AP\\_00150,](#page-14-3) [RS\\_AP\\_00115\)](#page-13-5)*

<span id="page-44-5"></span>changes within State Management

c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00005,](#page-14-2) [RS\\_AP\\_00150\)](#page-14-3)*

*Description* To be used by Adaptive (Platform) Applications to tigger State Management to change its internal state

*Description* To be set by State Management in a projectspecific way to inform Adaptive (Platform) Applications about

45 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-44-2"></span>**[SWS\_SM\_91003]**{DRAFT} d

*Name* TriggerInOut\_{State}

<span id="page-44-1"></span>**[SWS\_SM\_91009]**{DRAFT} d

*Type* project\_specific

*Type* project\_specific

*Name* TriggerInOut\_{StateGroup}

Port

*Variation*

Service Interface

*NameSpace* ara::sm

<span id="page-44-4"></span>*Field* Trigger

*HasGetter* false *HasNotifier* false *HasSetter* true

*Field* Notifier

*HasGetter* true *HasNotifier* true *HasSetter* false

The [UpdateRequest](#page-45-3) interface is intended to be used by [Update and Configura](#page-7-13)[tion Management](#page-7-13) to interact with [State Management](#page-7-1) to perform updates (includ-

*Description* To be used by Update And Configuration Management to request State Management to perform steps for

*Description* Requests a reset of the machine. Before the reset is performed all information within the machine shall

*Description* Has to be called by Update And Configuration Management once the update is finished to let State

*Description* Has to be called by Update And Configuration Management once it has to start interaction with State

46 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

when RequestUpdateSession was not called successfully before.

<span id="page-45-5"></span><span id="page-45-3"></span>be persisted. Request will be rejected when RequestUpdateSession was not called successfully before.

[kRejected](#page-50-8) Requested operation was rejected due to State Managements/machines internal

Management know that the update is done and the Machine is in a stable state. Request will be rejected

[kRejected](#page-50-8) Requested operation was rejected due to State Managements/machines internal

Management. State Management might decline this request when machine is not in a state to be

[kRejected](#page-50-8) Requested operation was rejected due to State Managements/machines internal

Request for new session was rejected as only single active (update) session is

ing installation and removal) of [Software Clusters](#page-8-12).

updating SoftwareClusters.

c*[\(RS\\_SM\\_00001,](#page-14-0) [RS\\_SM\\_00004,](#page-14-1) [RS\\_AP\\_00150\)](#page-14-3)*

<span id="page-45-6"></span>state.

<span id="page-45-4"></span>state.

state.

allowed.

*Kind* ProvidedPort *Interface* [UpdateRequest](#page-45-3)

<span id="page-45-0"></span>**9.2.4 UpdateRequest**

<span id="page-45-2"></span>**[SWS\_SM\_91016]**{DRAFT} d

<span id="page-45-1"></span>**[SWS\_SM\_91017]**{DRAFT} d

*Name* UpdateRequest

*Method* ResetMachine

*Method* StopUpdateSession

*Method* RequestUpdateSession

updated.

[kNotAllowed-](#page-50-7)[MultipleUp](#page-50-7)[dateSessions](#page-50-7)

*NameSpace* ara::sm

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Name* UpdateRequest

Port

*Variation*

Service Interface

*Description* Has to be called by Update And Configuration Management after State Management allowed to update.

<span id="page-46-1"></span>Preparation step of update failed.

<span id="page-46-2"></span>Verification step of update failed.

Rollback step of update failed.

c*[\(RS\\_SM\\_00001,](#page-14-0) [RS\\_SM\\_00004,](#page-14-1) [RS\\_AP\\_00150,](#page-14-3) [RS\\_AP\\_00115,](#page-13-5) [RS\\_AP\\_00120,](#page-13-6)*

47 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

*Description* Has to be called by Update And Configuration Management after State Management allowed to update.

*Description* Has to be called by Update And Configuration Management after State Management allowed to update

*Description* The list of FunctionGroups within the SoftwareCluster to be verified.

<span id="page-46-0"></span>State Management will decline this request when RequestUpdateSession was not called before

*Description* The list of FunctionGroups within the SoftwareCluster to be prepared to be updated.

[kRejected](#page-50-8) Requested operation was rejected due to State Managements/machines internal

and the update preparation has been done. State Management will decline this request when Prepare

[kRejected](#page-50-8) Requested operation was rejected due to State Managements/machines internal

*Description* The list of FunctionGroups within the SoftwareCluster to be prepared to roll back.

[kRejected](#page-50-8) Requested operation was rejected due to State Managements/machines internal

*Method* PrepareUpdate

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

[kPrepare-](#page-50-9)[Failed](#page-50-9)

functionGroupList

*Direction* IN

*Variation*

[kVerify-](#page-50-10)[Failed](#page-50-10)

functionGroupList

*Direction* IN

*[RS\\_AP\\_00142,](#page-13-2) [RS\\_AP\\_00119,](#page-13-3) [RS\\_AP\\_00121\)](#page-13-7)*

*Variation*

[kRollback-](#page-50-11)[Failed](#page-50-11)

*Method* PrepareRollback

*FireAndForget* false

*Method* VerifyUpdate

*FireAndForget* false

functionGroupList

*Direction* IN

*Type* functionGroupListType

state.

Update was not called before successfully.

*Type* functionGroupListType

state.

*Type* functionGroupListType

state.

<span id="page-47-0"></span>**9.2.5 Application interaction**

<span id="page-47-4"></span>**[SWS\_SM\_91020]**{DRAFT} d

<span id="page-47-5"></span>msg

*Variation*

respMsg

*Variation*

<span id="page-47-2"></span>**9.2.5.2 DiagnosticReset**

<span id="page-47-3"></span>**[SWS\_SM\_91015]**{DRAFT} d

*Name* DiagnosticReset

*NameSpace* ara::sm

Service Interface

<span id="page-47-1"></span>**9.2.5.1 PowerMode**

*Name* PowerMode *NameSpace* ara::sm

*Method* message

*Method* event

*Parameter*

*Parameter*

Service Interface

Application interface is intended to be used by every [Adaptive Application](#page-8-3) to

enable StateManagement to achieve a synchronized behavior of all applications

*Description* sends PowerModeMsg defined in 9.1 Type definition to all Processes to request a PowerMode.

*Description* All Processes which got a PowerMode request sends this as answer to State Management

State Management.

c*[\(RS\\_SM\\_00001,](#page-14-0) [RS\\_SM\\_00004,](#page-14-1) [RS\\_AP\\_00150,](#page-14-3) [RS\\_AP\\_00115\)](#page-13-5)*

*Type* [PowerModeRespMsg](#page-40-8)

state.

*Type* [PowerModeMsg](#page-40-7)

*Direction* OUT

*Direction* OUT

*Description* Message to all running Processes in the system to indicate a request to enter this

*Description* ResponseMessage from a Processes which received PowerMode request from

48 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

*Method* message

*Method* event

*Parameter*

*Parameter*

*[RS\\_AP\\_00121\)](#page-13-7)*

msg

*Variation*

respMsg

*Variation*

*Direction* OUT

*Direction* OUT

*Description* sends DiagnosticResetMsg defined in 9.1 Type definition to all Processes in a SoftwareCluster.

*Description* All Processes which got a DiagnosticReset request sends this as answer to State Management

c*[\(RS\\_SM\\_00001,](#page-14-0) [RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00100,](#page-15-1) [RS\\_AP\\_00150,](#page-14-3) [RS\\_AP\\_00115,](#page-13-5)*

49 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

perform softReset.

State Management.

*Type* [DiagnosticResetRespMsg](#page-41-5)

*Type* [DiagnosticResetMsg](#page-40-9)

*Description* Message to all running Processes in the SoftwareCluster to indicate a request to

*Description* ResponseMessage from a Processes which received DiagnosticReset request from

<span id="page-49-0"></span>**9.3 Required Service Interfaces**

<span id="page-49-2"></span>**9.3.1.1 NetworkManagement NetworkState**

*Kind* RequiredPort *Interface* NetworkState

*Variation* **FOR** NetworkHandle **:** MODEL**.**filterType**(**"NetworkHandle"**);**

c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_SM\\_00400,](#page-15-3) [RS\\_AP\\_00150,](#page-14-3) [RS\\_AP\\_00115\)](#page-13-5)*

*Description* Provides information about network status per NetworkHandle. Intended to be only used by State

50 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-49-1"></span>**9.3.1 Network Management**

<span id="page-49-3"></span>**[SWS\_SM\_91004]**{DRAFT} d

*Name* NetworkState\_{NetworkHandle}

Management!

Port

<span id="page-50-0"></span>**9.4 Application Errors**

<span id="page-50-6"></span>**[SWS\_SM\_91010]**{DRAFT} d

*[RS\\_AP\\_00149\)](#page-14-4)*

*[00139\)](#page-13-25)*

This chapter lists all errors of [State Management](#page-7-1)

*Name Code Description*

kPrepareFailed 7 Preparation step of update failed.

kRollbackFailed 8 Rollback step of update failed. kVerifyFailed 6 Verification step of update failed.

<span id="page-50-2"></span>**A Interfunctional Cluster Interfaces**

No IFC-Interfaces are provided by [State Management](#page-7-1).

<span id="page-50-3"></span>**B Not applicable requirements**

kNotAllowedMultipleUpdateSessions 9 Request for new session was rejected as only single active

kRejected 5 Requested operation was rejected due to State Managements/

c*[\(RS\\_SM\\_00004,](#page-14-1) [RS\\_AP\\_00150,](#page-14-3) [RS\\_AP\\_00125,](#page-13-4) [RS\\_AP\\_00142,](#page-13-2) [RS\\_AP\\_00119,](#page-13-3)*

<span id="page-50-5"></span>**[SWS\_SM\_NA]**{DRAFT} **Not applicable requirements** dThese requirements are not applicable as they are not within the scope of this release.c*[\(RS\\_AP\\_00132,](#page-13-8) [RS\\_AP\\_00134,](#page-13-9) [RS\\_AP\\_00133,](#page-13-10) [RS\\_AP\\_00153,](#page-14-5) [RS\\_AP\\_00144,](#page-13-11) [RS\\_AP\\_00152,](#page-14-6) [RS\\_-](#page-14-7) [AP\\_00145,](#page-14-7) [RS\\_AP\\_00146,](#page-14-8) [RS\\_AP\\_00147,](#page-14-9) [RS\\_AP\\_00127,](#page-13-12) [RS\\_AP\\_00143,](#page-13-13) [RS\\_-](#page-13-14) [AP\\_00129,](#page-13-14) [RS\\_AP\\_00135,](#page-13-15) [RS\\_AP\\_00136,](#page-13-16) [RS\\_AP\\_00137,](#page-13-17) [RS\\_AP\\_00140,](#page-13-18) [RS\\_-](#page-14-10) [AP\\_00148,](#page-14-10) [RS\\_AP\\_00155,](#page-14-11) [RS\\_AP\\_00128,](#page-13-19) [RS\\_AP\\_00114,](#page-13-20) [RS\\_AP\\_00151,](#page-14-12) [RS\\_-](#page-14-13) [AP\\_00154,](#page-14-13) [RS\\_AP\\_00116,](#page-13-21) [RS\\_AP\\_00124,](#page-13-22) [RS\\_AP\\_00141,](#page-13-23) [RS\\_AP\\_00138,](#page-13-24) [RS\\_AP\\_-](#page-13-25)*

<span id="page-50-4"></span>**C History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

51 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-50-9"></span><span id="page-50-7"></span>(update) session is allowed.

<span id="page-50-11"></span><span id="page-50-10"></span><span id="page-50-8"></span>machines internal state.

<span id="page-50-1"></span>**9.4.1 StateManagement Error Domain**

<span id="page-51-0"></span>**C.1 Constraint and Specification Item History of this document**

**according to AUTOSAR Release R21-11**

<span id="page-51-1"></span>**C.1.1 Added Traceables in R21-11**

[\[SWS\\_SM\\_00001\]](#page-22-2) Available Function Group (states) [\[SWS\\_SM\\_00005\]](#page-23-1) Function Group Calibration Support [\[SWS\\_SM\\_00006\]](#page-23-2) Function Group Calibration Support

[\[SWS\\_SM\\_00020\]](#page-25-0) InternalState Propagation [\[SWS\\_SM\\_00021\]](#page-25-1) InternalState Influence [\[SWS\\_SM\\_00101\]](#page-31-0) Diagnostic Reset

[\[SWS\\_SM\\_00103\]](#page-31-1) Diagnostic Reset Last Cause

[\[SWS\\_SM\\_00106\]](#page-32-2) Enabling of rapid shutdown [\[SWS\\_SM\\_00107\]](#page-32-3) Disabling of rapid shutdown

[\[SWS\\_SM\\_00202\]](#page-33-0) Reset Execution [\[SWS\\_SM\\_00203\]](#page-32-4) Start update session [\[SWS\\_SM\\_00204\]](#page-33-1) Persist session status [\[SWS\\_SM\\_00205\]](#page-33-2) Stop update session [\[SWS\\_SM\\_00206\]](#page-33-3) prepare update [\[SWS\\_SM\\_00207\]](#page-34-1) prepare verify [\[SWS\\_SM\\_00208\]](#page-34-2) prepare rollback

[\[SWS\\_SM\\_00304\]](#page-36-2) Network Afterrun

[\[SWS\\_SM\\_91001\]](#page-42-3) [\[SWS\\_SM\\_91002\]](#page-43-2) [\[SWS\\_SM\\_91003\]](#page-44-2) [\[SWS\\_SM\\_91004\]](#page-49-3) [\[SWS\\_SM\\_91007\]](#page-42-2)

[\[SWS\\_SM\\_00400\]](#page-37-1) Execution Management

[\[SWS\\_SM\\_00401\]](#page-37-2) Execution Management Results

[\[SWS\\_SM\\_00104\]](#page-31-2) Diagnostic Reset Last Cause Retrieval [\[SWS\\_SM\\_00105\]](#page-31-3) Diagnostic Reset Last Cause Reset

[\[SWS\\_SM\\_00209\]](#page-32-1) Preventing multiple update sessions

[\[SWS\\_SM\\_00302\]](#page-36-3) NetworkHandle to FunctionGroupState [\[SWS\\_SM\\_00303\]](#page-36-1) FunctionGroupState to NetworkHandle

[\[SWS\\_SM\\_00500\]](#page-37-3) Virtualized/hierarchical State Management

[\[SWS\\_SM\\_00501\]](#page-37-4) Virtualized/hierarchical State Management internal State

5

52 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[\[SWS\\_SM\\_00300\]](#page-35-0) NetworkHandle Configuration [\[SWS\\_SM\\_00301\]](#page-35-1) NetworkHandle Registration

**Number Heading**

4

Existence of State Management

**Table C.1: Added Traceables in R21-11**

53 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[\[SWS\\_SM\\_NA\]](#page-50-5) Not applicable requirements

<span id="page-52-0"></span>**C.1.2 Changed Traceables in R21-11**

<span id="page-52-1"></span>**C.1.3 Deleted Traceables in R21-11**

<span id="page-52-2"></span>**C.1.4 Added Constraints in R21-11**

<span id="page-52-3"></span>**C.1.5 Changed Constraints in R21-11**

<span id="page-52-4"></span>**C.1.6 Deleted Constraints in R21-11**

**Number Heading**

[\[SWS\\_SM\\_91008\]](#page-43-1) [\[SWS\\_SM\\_91009\]](#page-44-1) [\[SWS\\_SM\\_91010\]](#page-50-6) [\[SWS\\_SM\\_91011\]](#page-40-5) [\[SWS\\_SM\\_91012\]](#page-40-4) [\[SWS\\_SM\\_91013\]](#page-40-6) [\[SWS\\_SM\\_91014\]](#page-41-1) [\[SWS\\_SM\\_91015\]](#page-47-3) [\[SWS\\_SM\\_91016\]](#page-45-2) [\[SWS\\_SM\\_91017\]](#page-45-1) [\[SWS\\_SM\\_91018\]](#page-41-2) [\[SWS\\_SM\\_91019\]](#page-41-3) [\[SWS\\_SM\\_91020\]](#page-47-4)

[\[SWS\\_SM\\_-](#page-38-5) [CONSTR\\_00001\]](#page-38-5)

none

none

none

none

none

<span id="page-53-0"></span>**C.2 Constraint and Specification Item History of this document**

**according to AUTOSAR Release R20-11**

<span id="page-53-1"></span>**C.2.1 Added Traceables in R20-11**

[\[SWS\\_SM\\_00001\]](#page-22-2) Available Function Group (states) [\[SWS\\_SM\\_00005\]](#page-23-1) Function Group Calibration Support [\[SWS\\_SM\\_00006\]](#page-23-2) Function Group Calibration Support

[SWS\_SM\_00100] Prevent Shutdown due to Diagnostic Session

[SWS\_SM\_00200] Prevent Shutdown during to Update Session

[\[SWS\\_SM\\_00104\]](#page-31-2) Diagnostic Reset Last Cause Retrieval [\[SWS\\_SM\\_00105\]](#page-31-3) Diagnostic Reset Last Cause Reset

[SWS\_SM\_00201] Supervision of Shutdown Prevention

[\[SWS\\_SM\\_00020\]](#page-25-0) InternalState Propagation [\[SWS\\_SM\\_00021\]](#page-25-1) InternalState Influence

[\[SWS\\_SM\\_00103\]](#page-31-1) Diagnostic Reset Last Cause

[\[SWS\\_SM\\_00300\]](#page-35-0) NetworkHandle Configuration [\[SWS\\_SM\\_00301\]](#page-35-1) NetworkHandle Registration

[\[SWS\\_SM\\_00302\]](#page-36-3) NetworkHandle to FunctionGroupState [\[SWS\\_SM\\_00303\]](#page-36-1) FunctionGroupState to NetworkHandle

[\[SWS\\_SM\\_00101\]](#page-31-0) Diagnostic Reset

[\[SWS\\_SM\\_00202\]](#page-33-0) Reset Execution [\[SWS\\_SM\\_00203\]](#page-32-4) Start update session [\[SWS\\_SM\\_00204\]](#page-33-1) Persist session status [\[SWS\\_SM\\_00205\]](#page-33-2) Stop update session [\[SWS\\_SM\\_00206\]](#page-33-3) prepare update [\[SWS\\_SM\\_00207\]](#page-34-1) prepare verify [\[SWS\\_SM\\_00208\]](#page-34-2) prepare rollback

[\[SWS\\_SM\\_00304\]](#page-36-2) Network Afterrun

[\[SWS\\_SM\\_91001\]](#page-42-3) [\[SWS\\_SM\\_91002\]](#page-43-2) [\[SWS\\_SM\\_91003\]](#page-44-2) [\[SWS\\_SM\\_91004\]](#page-49-3)

[\[SWS\\_SM\\_00400\]](#page-37-1) Execution Management

[\[SWS\\_SM\\_00401\]](#page-37-2) Execution Management Results

[SWS\_SM\_00402] Function Group State Change Results [\[SWS\\_SM\\_00500\]](#page-37-3) Virtualized/hierarchical State Management

[\[SWS\\_SM\\_00501\]](#page-37-4) Virtualized/hierarchical State Management internal State

5

54 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

**Number Heading**

4

**Table C.2: Added Traceables in R20-11**

55 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

**Number Heading**

<span id="page-54-0"></span>**C.2.2 Changed Traceables in R20-11**

<span id="page-54-1"></span>**C.2.3 Deleted Traceables in R20-11**

<span id="page-54-2"></span>**C.2.4 Added Constraints in R20-11**

<span id="page-54-3"></span>**C.2.5 Changed Constraints in R20-11**

<span id="page-54-4"></span>**C.2.6 Deleted Constraints in R20-11**

[\[SWS\\_SM\\_91007\]](#page-42-2) [\[SWS\\_SM\\_91008\]](#page-43-1) [\[SWS\\_SM\\_91009\]](#page-44-1) [\[SWS\\_SM\\_91010\]](#page-50-6) [\[SWS\\_SM\\_91011\]](#page-40-5) [\[SWS\\_SM\\_91012\]](#page-40-4) [\[SWS\\_SM\\_91013\]](#page-40-6) [\[SWS\\_SM\\_91014\]](#page-41-1) [\[SWS\\_SM\\_91015\]](#page-47-3) [\[SWS\\_SM\\_91016\]](#page-45-2) [\[SWS\\_SM\\_91017\]](#page-45-1) [\[SWS\\_SM\\_91018\]](#page-41-2) [\[SWS\\_SM\\_91019\]](#page-41-3) [\[SWS\\_SM\\_91020\]](#page-47-4)

none

none

none

none

none

<span id="page-55-0"></span>**C.3 Constraint and Specification Item History of this document**

**according to AUTOSAR Release R19-11**

[\[SWS\\_SM\\_00500\]](#page-37-3) Virtualized/hierarchical State Management

[\[SWS\\_SM\\_00501\]](#page-37-4) Virtualized/hierarchical State Management internal State

**Table C.3: Changed Traceables in 19-11**

56 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-55-1"></span>**C.3.1 Added Traceables in 19-11**

<span id="page-55-2"></span>**C.3.2 Changed Traceables in 19-11**

<span id="page-55-3"></span>**C.3.3 Deleted Traceables in 19-11**

<span id="page-55-4"></span>**C.3.4 Added Constraints in 19-11**

<span id="page-55-5"></span>**C.3.5 Changed Constraints in 19-11**

<span id="page-55-6"></span>**C.3.6 Deleted Constraints in 19-11**

**Number Heading**

none

none

none

none

none

<span id="page-56-0"></span>**C.4 Constraint and Specification Item History of this document**

**Table C.4: Added Traceables in 19-03**

**according to AUTOSAR Release R19-03**

<span id="page-56-1"></span>**C.4.1 Added Traceables in 19-03**

[\[SWS\\_SM\\_00202\]](#page-33-0) Reset Execution

<span id="page-56-2"></span>**C.4.2 Changed Traceables in 19-03**

[SWS\_SM\_00002] Function Group State Change Request

[SWS\_SM\_00004] Function Group State Change Request Result

[SWS\_SM\_00200] Prevent Shutdown during to Update Session

[\[SWS\\_SM\\_00501\]](#page-37-4) Virtualized/hierarchical State Management internal State

**Table C.5: Changed Traceables in 19-03**

5

57 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

[SWS\_SM\_00003] Function Group State Retrieval

[\[SWS\\_SM\\_00006\]](#page-23-2) Function Group Calibration Support

[SWS\_SM\_00201] Supervision of Shutdown Prevention [\[SWS\\_SM\\_00302\]](#page-36-3) NetworkHandle to FunctionGroupState

[SWS\_SM\_00402] Function Group State Change Results [\[SWS\\_SM\\_00500\]](#page-37-3) Virtualized/hierarchical State Management

[\[SWS\\_SM\\_00401\]](#page-37-2) Execution Management Results

<span id="page-56-3"></span>**C.4.3 Deleted Traceables in 19-03**

[SWS\_SM\_00010] Component (states)

[SWS\_SM\_00011] Component (states) Handling [SWS\_SM\_00012] Component (states) Registration [SWS\_SM\_00013] Component (states) Configuration [SWS\_SM\_00014] Component (states) Enforcement [SWS\_SM\_00015] Component (states) Transitions

**Number Heading**

**Number Heading**

[\[SWS\\_SM\\_00020\]](#page-25-0) InternalState Propagation [\[SWS\\_SM\\_00021\]](#page-25-1) InternalState Influence

**Number Heading**

4

**Table C.6: Deleted Traceables in 19-03**

58 of 58 Document ID 908: AUTOSAR\_SWS\_StateManagement

**Number Heading**

none

none

none

<span id="page-57-0"></span>**C.4.4 Added Constraints in 19-03**

<span id="page-57-1"></span>**C.4.5 Changed Constraints in 19-03**

<span id="page-57-2"></span>**C.4.6 Deleted Constraints in 19-03**

[SWS\_SM\_00102] Component States for Reset