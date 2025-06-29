**Document Title** Specification of State

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 908

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

1 of 40

Management

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

• Initial release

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

2 of 40

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-13-0) 14

[8 API specification](#page-28-0) 29

— AUTOSAR CONFIDENTIAL —

[8.1 Type definitions](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

Document ID 908: AUTOSAR\_SWS\_StateManagement

[7.1 Technical Overview](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 Terms](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 State Management Responsibilities](#page-15-0) . . . . . . . . . . . . . . . . . . . . 16 [7.2.1 Machine State](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.1.1 Startup](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1.2 Shutdown](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1.3 Restart](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.2 Function Group State](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.3 State Management Architecture](#page-20-0) . . . . . . . . . . . . . . . . 21 [7.3 State Management and Components](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [7.4 Interaction with Adaptive Diagnostics](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [7.5 Interaction with Update and Config Management](#page-24-0) . . . . . . . . . . . . 25 [7.6 Interaction with Network Management](#page-25-0) . . . . . . . . . . . . . . . . . . 26 [7.7 Interaction with Execution Management](#page-26-0) . . . . . . . . . . . . . . . . . 27 [7.8 State Management in a virtualized environment](#page-27-0) . . . . . . . . . . . . . 28

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Platform dependencies](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Operating System Interface](#page-10-2) . . . . . . . . . . . . . . . . . . . 11 [5.1.2 Execution Manager Interface](#page-10-3) . . . . . . . . . . . . . . . . . . 11 [5.1.3 Persistency](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.4 Adaptive Diagnostics](#page-10-5) . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.5 Update And Config Management](#page-10-6) . . . . . . . . . . . . . . . . 11 [5.1.6 Network Management](#page-10-7) . . . . . . . . . . . . . . . . . . . . . . 11 [5.2 Other dependencies](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[1.1 What is State Management?](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Interaction with AUTOSAR Runtime for Adaptive](#page-5-2) . . . . . . . . . . . . 6

**Table of Contents**

3 of 40

[8.1.1 ComponentState](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.1.2 ComponentClientReturnType](#page-28-3) . . . . . . . . . . . . . . . . . . 29 [8.1.3 RequestMode](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.1.4 StateUpdateMode](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2 Function definitions](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.1 ComponentClient class](#page-31-1) . . . . . . . . . . . . . . . . . . . . . 32 [8.2.1.1 ComponentClient::ComponentClient](#page-31-2) . . . . . . . . . 32 [8.2.1.2 ComponentClient::~ComponentClient](#page-31-3) . . . . . . . . 32 [8.2.1.3 ComponentClient::SetStateUpdateHandler](#page-31-4) . . . . . 32 [8.2.1.4 ComponentClient::GetComponentState](#page-32-0) . . . . . . . 33 [8.2.1.5 ComponentClient::ConfirmComponentState](#page-32-1) . . . . . 33

[9 Service Interfaces](#page-33-0) 34

[9.1 Type definitions](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [9.2 Provided Interfaces](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [9.2.1 FunctionGroupState](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . 34 [9.2.1.1 Port](#page-33-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [9.2.1.2 Service Interface](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [9.2.1.3 Methods](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [9.2.1.4 Fields](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [9.2.1.5 Events](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [9.2.2 DiagnosticReset](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.2.2.1 Port](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.2.2.2 Service Interface](#page-35-2) . . . . . . . . . . . . . . . . . . . . 36 [9.2.2.3 Methods](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.2.3 DiagnosticCommunicationControl](#page-35-4) . . . . . . . . . . . . . . . 36 [9.2.3.1 Port](#page-35-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.2.3.2 Service Interface](#page-35-6) . . . . . . . . . . . . . . . . . . . . 36 [9.2.3.3 Methods](#page-35-7) . . . . . . . . . . . . . . . . . . . . . . . . . 36

[9.3 Required Interfaces](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.3.1 Adaptive Diagnostics](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . 37 [9.3.2 Update and Config Management](#page-36-2) . . . . . . . . . . . . . . . . 37 [9.3.2.1 Port](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.3.2.2 Service Interface](#page-36-4) . . . . . . . . . . . . . . . . . . . . 37 [9.3.2.3 Fields](#page-36-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.3.3 Network Management](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . 38 [9.3.3.1 Port](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.3.3.2 Service Interface](#page-37-2) . . . . . . . . . . . . . . . . . . . . 38 [9.3.3.3 Fields](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[9.4 Application Errors](#page-37-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.4.1 Application Error Domain](#page-38-0) . . . . . . . . . . . . . . . . . . . . 39 [9.4.1.1 FunctionGroupStateErrors](#page-38-1) . . . . . . . . . . . . . . . 39 [9.4.2 Application Error Set](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . 39 [9.4.2.1 FunctionGroupStateErrorSet](#page-38-3) . . . . . . . . . . . . . 39

[A Used Interfunctional Cluster Interfaces](#page-39-0) 40

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

4 of 40

[B Not applicable requirements](#page-39-1) 40

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

5 of 40

<span id="page-5-0"></span>**1 Introduction and functional overview**

cluster within the [Adaptive Platform Services](#page-7-0).

to project requirements.

<span id="page-5-1"></span>**1.1 What is State Management?**

tive Platform.

cations.

not part of ARA.

6 of 40

This document is the software specification of the [State Management](#page-6-1) functional

[State Management](#page-6-1) is responsible for determination of the overall operation state of the Adaptive AUTOSAR Platform. Additionally [State Management](#page-6-1) takes care to set [Components](#page-6-2) into an internal [Component State](#page-6-3) which depends on the determined [Operational State](#page-6-4) and on other project specific requirements. The idea behind [Component States](#page-6-3) is to control [Processs](#page-6-5) in a more fine-grained way without the

[State Management](#page-6-1) interacts with the [Execution Management](#page-6-6) to request [Func](#page-6-7)[tion Groups](#page-6-7) and the [Machine State](#page-6-8) to enter specific states that are determined

Chapter [7](#page-13-0) describes how [State Management](#page-6-1) concepts are realized within the Adap-

Chapter [8](#page-28-0) documents the State Management Application Programming Interface (API).

[State Management](#page-6-1) is the functional cluster within the [Adaptive Platform Ser](#page-7-0)[vices](#page-7-0) that is responsible to determine the operation state, based on information received or gathered from other Adaptive Platform Applications or Adaptive Appli-

The set of programming interfaces to the Adaptive Applications is called AUTOSAR Runtime for Adaptive (ARA). The interfaces that constitute ARA include those of [State](#page-6-1) [Management](#page-6-1) specified in Chapter [8](#page-28-0) . Note that APIs accessed by [State Manage](#page-6-1)[ment](#page-6-1) using the inter-functional cluster API that is described in Appendix [A](#page-39-0) which is

The Adaptive AUTOSAR Services are provided via mechanisms provided by the [Com](#page-6-9)[munication Management](#page-6-9) functional cluster [\[1\]](#page-8-3) of the Adaptive Platform Foundation

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-5-2"></span>**1.2 Interaction with AUTOSAR Runtime for Adaptive**

need of restarting them with a different set of command-line parameters.

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

**Terms: Description:**

<span id="page-6-9"></span>Communication Management

<span id="page-6-15"></span>Update And Config Manage-

[\[1\]](#page-8-3)

ment [\[6\]](#page-8-8)

7 of 40

The glossary below includes acronyms and abbreviations relevant to the [State Man-](#page-6-1)

<span id="page-6-1"></span>State Management The element defining modes of operation for [AUTOSAR Adap-](#page-7-1)

<span id="page-6-6"></span>Execution Management [\[3\]](#page-8-5) A [Functional Cluster](#page-7-2) within the [Adaptive Platform](#page-7-3)

<span id="page-6-10"></span>Network Management [\[4\]](#page-8-6) A [Functional Cluster](#page-7-2) within the [Adaptive Platform](#page-7-0)

<span id="page-6-14"></span>Adaptive Diagnostics [\[5\]](#page-8-7) A [Functional Cluster](#page-7-2) within the [Adaptive Platform](#page-7-0)

Network Handle Network Handles are provided by [Network Management](#page-6-10). A

<span id="page-6-5"></span>Process A process is a loaded instance of an [Executable](#page-7-4) to be executed

<span id="page-6-7"></span>Function Group A [Function Group](#page-6-7) is a set of coherent [Processes](#page-6-5), which

<span id="page-6-2"></span>Component Element of a [Process](#page-6-5). [Processes](#page-6-5) are comprised of one or

<span id="page-6-11"></span>Function Group State The element of [State Management](#page-6-1) that characterizes the cur-

<span id="page-6-8"></span>[Machine Manifest](#page-6-12) [\[7\]](#page-8-9). Machine State The state of [Function Group](#page-6-7) "MachineState" with some

<span id="page-6-4"></span>Operational State The element of [State Management](#page-6-1) that characterizes the cur-

<span id="page-6-3"></span>Component State The element of [State Management](#page-6-1) that characterizes the cur-

<span id="page-6-13"></span>an "On" and an "Off" State. Execution Manifest [Manifest](#page-7-8) file to configure execution of an [Adaptive Appli-](#page-7-7)

**Table 2.1: Acronyms and Abbreviations**

— AUTOSAR CONFIDENTIAL —

<span id="page-6-12"></span>[cation](#page-7-7). Machine Manifest [Manifest](#page-7-8) file to configure a [Machine](#page-7-5).

are active on the platform at any given time.

handle represents a set of (partial) networks.

**'Component' is not yet fixed for this scope.**

predefined states (Startup/Shutdown/Restart).

events from somewhere within the system.

[tive Platform](#page-7-1). It allows flexible definition of functions which

A [Functional Cluster](#page-7-2) within the [Adaptive Platform](#page-7-3)

A [Functional Cluster](#page-7-2) within the [Adaptive Platform](#page-7-0)

need to be controlled consistently. Depending on the state of the [Function Group](#page-6-7), [Processes](#page-6-5) are started or terminated.

more SW-entities that provide a particular function or group of related functions called Component. **Please note that the term**

rent status of a set of (functionally coherent) user-level [Appli](#page-7-6)[cations](#page-7-6). The set of [Function Groups](#page-6-7) and their [Function](#page-6-11) [Group States](#page-6-11) is machine specific and are configured in the

rent internal state of the [State Management](#page-6-1). The [Opera](#page-6-4)[tional State](#page-6-4) is machine specific and depends on multiple

rent state of [Components](#page-6-2) within an [Adaptive Application](#page-7-7). The Component State is [Adaptive Application](#page-7-7) specific and therefore it has to be described in the respective [Execution](#page-6-13) [Manifest](#page-6-13). Every [Adaptive Application](#page-7-7) provides at least

Document ID 908: AUTOSAR\_SWS\_StateManagement

[Services](#page-7-0). Part of [Communication Management](#page-6-9).

[agement](#page-6-1) module that are not included in the AUTOSAR glossary[\[2\]](#page-8-4).

[Foundation](#page-7-3)

[Foundation](#page-7-3)

[Services](#page-7-0)

[Services](#page-7-0)

on a [Machine](#page-7-5).

The following technical terms used throughout this document are defined in the official [\[2\]](#page-8-4) AUTOSAR Glossary or [\[7\]](#page-8-9) TPS Manifest Specification – they are repeated here for

**Table 2.2: Glossary-defined Technical Terms**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

tracing purposes.

8 of 40

**Term Description**

<span id="page-7-8"></span><span id="page-7-7"></span><span id="page-7-6"></span><span id="page-7-5"></span><span id="page-7-4"></span><span id="page-7-3"></span><span id="page-7-2"></span><span id="page-7-1"></span><span id="page-7-0"></span>Adaptive Application see [\[2\]](#page-8-4) AUTOSAR Glossary Application see [\[2\]](#page-8-4) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-8-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-8-4) AUTOSAR Glossary Adaptive Platform Services see [\[2\]](#page-8-4) AUTOSAR Glossary Manifest see [\[2\]](#page-8-4) AUTOSAR Glossary Executable see [\[2\]](#page-8-4) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-8-4) AUTOSAR Glossary Machine see [\[2\]](#page-8-4) AUTOSAR Glossary Service see [\[2\]](#page-8-4) AUTOSAR Glossary Service Interface see [\[2\]](#page-8-4) AUTOSAR Glossary Service Discovery see [\[2\]](#page-8-4) AUTOSAR Glossary

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-8-7"></span>[5] Specification of Diagnostics

<span id="page-8-9"></span>[7] Specification of Manifest

AUTOSAR\_SWS\_Diagnostics

AUTOSAR\_SWS\_BSWGeneral

<span id="page-8-12"></span>[10] Requirements of State Management AUTOSAR\_RS\_StateManagement

quired specification for StateManagement

<span id="page-8-11"></span>[9] Requirements on Persistency AUTOSAR\_RS\_Persistency

<span id="page-8-2"></span>**3.2 Related specification**

9 of 40

<span id="page-8-3"></span>[1] Specification of Communication Management

<span id="page-8-5"></span>[3] Specification of Execution Management

<span id="page-8-6"></span>[4] Specification for Network Management AUTOSAR\_SWS\_NetworkManagement

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-8-10"></span>[8] General Specification of Basic Software Modules

General], which is also valid for [State Management](#page-6-1).

AUTOSAR\_SWS\_ExecutionManagement

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-8-8"></span>[6] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigManagement

[ment](#page-6-1) are:

<span id="page-8-4"></span>[2] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

The main documents that serve as input for the specification of the [State Manage-](#page-6-1)

AUTOSAR provides a General Specification on Basic Software modules [\[8,](#page-8-10) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-9-0"></span>**4 Constraints and assumptions**

[States](#page-6-3) will be available in the next release.

expanded in a next release.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

This section lists known limitations of [State Management](#page-6-1) and their relation to this release of the [AUTOSAR Adaptive Platform](#page-7-1) with the intent to provide an indication how [State Management](#page-6-1) within the context of the [AUTOSAR Adaptive Platform](#page-7-1)

The following functionality is mentioned within this document but is not (fully) specified

• Section [7.3](#page-21-0) [Component States](#page-6-3) are partially discussed. Information which should be available from [Execution Manifest](#page-6-13) to enable [Component](#page-6-2) functionality is not yet modeled. Model information for [Components](#page-6-2) and [Component](#page-6-3)

• Section [7.4](#page-23-0) Communication Control for Diagnostic reasons this is not yet discussed with [Adaptive Diagnostics](#page-6-14). It will be expanded in the next release.

• Section [7.4](#page-23-0) RequestRestart for Diagnostic reasons this is discussed with [Adap](#page-6-14)[tive Diagnostics](#page-6-14), but some interface details are not yet finalized. It will be

If a superior [State Management](#page-6-1) instance to the one from the ECU is available in a hierarchical car context, the [State Management](#page-6-1) of the ECU shall also evaluate events generated by the superior instance of [State Management](#page-6-1). Section [7.8](#page-27-0) will

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-9-1"></span>**4.1 Limitations**

in this release:

give further details.

10 of 40

will evolve in future releases.

<span id="page-10-0"></span>**5 Dependencies to other modules**

[State Management](#page-6-1) has no direct interface to the Operating System. All OS depen-

[State Management](#page-6-1) is dependent on [Execution Management](#page-6-6) to start and stop

[State Management](#page-6-1) is dependent on the Persistency [\[9\]](#page-8-11) functional cluster. Persis-

[State Management](#page-6-1) is dependent on the [Adaptive Diagnostics](#page-6-14) [\[5\]](#page-8-7) functional cluster. [Adaptive Diagnostics](#page-6-14) provides information about an ongoing diagnostics session. This information is evaluated by [State Management](#page-6-1) to prevent shutdown

[State Management](#page-6-1) is dependent on the [Update and Config Management](#page-6-15) [\[6\]](#page-8-8) functional cluster. [Update and Config Management](#page-6-15) provides information about an ongoing update session. This information is evaluated by [State Management](#page-6-1) to

[State Management](#page-6-1) is dependent on the [Network Management](#page-6-10) [\[4\]](#page-8-6) functional cluster. [Network Management](#page-6-10) provides multiple NetworkHandle fields which represents a set of (partial) networks. [State Management](#page-6-1) evaluates this fields to set [Function](#page-6-7) [Groups](#page-6-7) to the corresponding [Function Group State](#page-6-11) defined in [Manifest](#page-7-8) and

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

prevent shutdown of the system when an update session is ongoing.

dencies are abstracted by the [Execution Management](#page-6-6) and Persistency.

processes - as part of the defined [Function Groups](#page-6-7) or [Machine States](#page-6-8).

<span id="page-10-1"></span>**5.1 Platform dependencies**

<span id="page-10-2"></span>**5.1.1 Operating System Interface**

<span id="page-10-3"></span>**5.1.2 Execution Manager Interface**

tency is used to access persistent storage.

<span id="page-10-6"></span>**5.1.5 Update And Config Management**

of the system when a diagnostics session is ongoing.

<span id="page-10-5"></span>**5.1.4 Adaptive Diagnostics**

<span id="page-10-7"></span>**5.1.6 Network Management**

11 of 40

<span id="page-10-4"></span>**5.1.3 Persistency**

vice versa. Additionally [State Management](#page-6-1) shall prevent system from shutting down

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

during an update session is ongoing.

Currently, there are no other library dependencies.

<span id="page-11-0"></span>**5.2 Other dependencies**

12 of 40

[\[SWS\\_SM\\_0001\]](#page-18-3) [\[SWS\\_SM\\_0002\]](#page-19-0) [\[SWS\\_SM\\_0003\]](#page-19-1) [\[SWS\\_SM\\_0004\]](#page-19-2) [\[SWS\\_SM\\_0005\]](#page-19-3) [\[SWS\\_SM\\_0006\]](#page-19-4) [\[SWS\\_SM\\_0400\]](#page-26-1) [\[SWS\\_SM\\_0401\]](#page-26-2)

[\[SWS\\_SM\\_0010\]](#page-22-0) [\[SWS\\_SM\\_0011\]](#page-22-1) [\[SWS\\_SM\\_0012\]](#page-22-2) [\[SWS\\_SM\\_0013\]](#page-22-3) [\[SWS\\_SM\\_0014\]](#page-22-4) [\[SWS\\_SM\\_0015\]](#page-22-5)

[\[SWS\\_SM\\_0100\]](#page-23-1) [\[SWS\\_SM\\_0101\]](#page-23-2) [\[SWS\\_SM\\_0102\]](#page-24-1) [\[SWS\\_SM\\_0103\]](#page-24-2) [\[SWS\\_SM\\_0104\]](#page-24-3) [\[SWS\\_SM\\_0105\]](#page-24-4) [\[SWS\\_SM\\_0200\]](#page-24-5) [\[SWS\\_SM\\_0201\]](#page-25-1)

[\[SWS\\_SM\\_0103\]](#page-24-2) [\[SWS\\_SM\\_0104\]](#page-24-3)

[\[SWS\\_SM\\_0500\]](#page-27-1) [\[SWS\\_SM\\_0501\]](#page-27-2)

[\[SWS\\_SM\\_0500\]](#page-27-1) [\[SWS\\_SM\\_0501\]](#page-27-2)

[\[SWS\\_SM\\_0005\]](#page-19-3) [\[SWS\\_SM\\_0006\]](#page-19-4)

[\[SWS\\_SM\\_0300\]](#page-25-2) [\[SWS\\_SM\\_0301\]](#page-25-3) [\[SWS\\_SM\\_0302\]](#page-25-4) [\[SWS\\_SM\\_0303\]](#page-26-4)

Document ID 908: AUTOSAR\_SWS\_StateManagement

[\[SWS\\_SM\\_0402\]](#page-26-3)

[\[SWS\\_SM\\_0102\]](#page-24-1)

[\[SWS\\_SM\\_0105\]](#page-24-4)

[\[SWS\\_SM\\_0304\]](#page-26-5)

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-1"></span>**[RS\_SM\_00001]** [State Management](#page-6-1) shall

<span id="page-12-3"></span>**[RS\_SM\_00002]** [State Management](#page-6-1) shall

<span id="page-12-4"></span>**[RS\_SM\_00100]** [State Management](#page-6-1) shall

<span id="page-12-5"></span>**[RS\_SM\_00101]** [State Management](#page-6-1) shall

<span id="page-12-7"></span>**[RS\_SM\_00200]** [State Management](#page-6-1) shall

<span id="page-12-8"></span>**[RS\_SM\_00201]** [State Management](#page-6-1) shall

<span id="page-12-2"></span>**[RS\_SM\_00300]** [State Management](#page-6-1) shall

<span id="page-12-6"></span>**[RS\_SM\_00400]** [State Management](#page-6-1) shall

13 of 40

ara::com .

dynamically.

on calibration data.

The following tables reference the requirements specified in [\[10\]](#page-8-12) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

support Function Group state change requests.

support [Component State](#page-6-3)

support diagnostic reset cause

provide an interface between [State Management](#page-6-1) instances.

support variant handling based

establish communication paths

— AUTOSAR CONFIDENTIAL —

provide the interface over

change requests.

support ECU reset

<span id="page-13-0"></span>**7 Functional specification**

the [Operational State](#page-6-4) machine.

ing interfaces of [Execution Management](#page-6-6).

[States](#page-6-4) and [Component States](#page-6-3).

ing the start of [Applications](#page-7-6).

they are used.

[State Management](#page-6-1)

value of [Network Management](#page-6-10)s NetworkHandle fields.

states can be derived. They are called [Component States](#page-6-3).

[State](#page-6-4).

with.

14 of 40

[State Management](#page-6-1) is a functional cluster contained in the [Adaptive Platform](#page-7-0) [Services](#page-7-0). [State Management](#page-6-1) is responsible for all aspects of Operation [State](#page-6-1) [Management](#page-6-1) including handling of incoming events or requests, prioritization of these events/requests and setting the [Operational State](#page-6-4). The [State Management](#page-6-1) can also register to properties of other Adaptive Platform or [Adaptive Applica](#page-7-7)[tions](#page-7-7) to be informed about changes. These changes can also trigger a transition in

Additionally the [State Management](#page-6-1) takes care of not shutting down the system as long as any diagnostic or update session is active as part of its internal [Operational](#page-6-4)

In dependency of the current [Operational States](#page-6-4), [State Management](#page-6-1) might decide to request [Function Groups](#page-6-7) or [Machine State](#page-6-8) to enter specific state by us-

[State Management](#page-6-1) is responsible for en- and disabling (partial) networks by means of [Network Management](#page-6-10). [Network Management](#page-6-10) provides ara::com fields (NetworkHandle) where each of the fields represents a set of (partial) networks. [State](#page-6-1) [Management](#page-6-1) can influence these fields in dependency of [Function Groups](#page-6-7) states and - vice versa - can set [Function Groups](#page-6-7) to a defined state depending on the

From the [State Management](#page-6-1) internal [Operational States](#page-6-4) more fine grained [Adaptive Application](#page-7-7) and [AUTOSAR Adaptive Platform](#page-7-1) Application internal

This chapter describes the functional behaviour of [State Management](#page-6-1) and the relation to other Adaptive Platform [Applications](#page-7-6) [State Management](#page-6-1) interacts

• Section [7.1](#page-14-0) presents an introduction to key terms within [State Management](#page-6-1) focusing on the relationship between [Processes](#page-6-5), [Components](#page-6-2), [Operational](#page-6-4)

• Section [7.2](#page-15-0) covers the core [State Management](#page-6-1) run-time responsibilities includ-

• Section [7.3](#page-21-0) describes what [Components](#page-6-2) and [Component States](#page-6-3) are and how

• Section [7.4](#page-23-0) covers several topics related to [Adaptive Diagnostics](#page-6-14) including

• Section [7.5](#page-24-0) describes how [Update and Config Management](#page-6-15) interacts with

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

shutdown prevention and executing of different reset types

• Section [7.6](#page-25-0) documents support provided by [Network Management](#page-6-10) to de- /activate (partial) networks in dependency of [Function Group States](#page-6-11) and

• Section [7.7](#page-26-0) describes how [Execution Management](#page-6-6) is used to change [Func-](#page-6-11)

• Section [7.8](#page-27-0) provides an introduction to how [State Management](#page-6-1) will work within

This chapter presents a short summary of the relationship between [State Manage](#page-6-1)[ment](#page-6-1), and all [AUTOSAR Adaptive Platform](#page-7-1) Applications which are mentioned in

Before discussing the concepts of [Operational State](#page-6-4), [Components](#page-6-2), and [Compo](#page-6-3)[nent States](#page-6-3) it is useful to present an overview of the terms so that the more detailed

**Operational State** – An internal state within [State Management](#page-6-1) derived from mul-

**Component** – A [Process](#page-6-5) is comprised of one or more [Components](#page-6-2). [Components](#page-6-2) are SW-entities that provide a particular function or group of related functions.

**Component State** – [Component State](#page-6-3) is the internal state of [Components](#page-6-2). It is

used to enable Applications to be controlled in a more fine-grained way without the need of restarting [Applications](#page-7-6) with a different parameter set. [Compo](#page-6-3)[nent States](#page-6-3) are derived from [Operational State](#page-6-4) or other project specific requirements by [State Managements](#page-6-1) internal logic. At least ON and OFF state

**OFF** – no external functionality provided, all persisted data stored, ready to be

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

tiple events in the system. The[Operational State](#page-6-4) may be used to determine other states in the [State Management](#page-6-1) e.g. [Component States](#page-6-3) and [Func-](#page-6-11)

vice versa.

<span id="page-14-1"></span>**7.1.1 Terms**

[tion Group State](#page-6-11) or [Machine State](#page-6-8).

a virtualized environment.

the dependency section [5](#page-10-0) of this document.

discussions have the required context.

[tion Group States](#page-6-11)

shall be supported.

terminated.

15 of 40

**ON** – full functionality provided.

<span id="page-14-0"></span>**7.1 Technical Overview**

<span id="page-15-0"></span>**7.2 State Management Responsibilities**

responsible to evaluate these events and decide based on

tity and Access Management).

software or configuration can be updated

different machine or on a different ECU

actually needed.

requirements).

requirements).

Applications, e.g.:

cess Management.

16 of 40

Management.

back Functionality

[State Management](#page-6-1) is the functional cluster which is responsible for determining the current [Operational State](#page-6-4), and for initiating [Function Group](#page-6-7) and [Machine](#page-6-8)

[State Management](#page-6-1) grants full control over the set of [Applications](#page-7-6) to be executed and ensures that [Processes](#page-6-5) are only executed (and hence resources allocated) when

[State Management](#page-6-1) is the central point where any operation event is received that might have an influence to the [Operational State](#page-6-4). The [State Management](#page-6-1) is

• Event type (defined in project specific implementation based on project specific

• Event priority (defined in project specific implementation based on project specific

• Application identifier (Application identifier is not supported in this release. It is under discussion with FT-SEC if such an identifier could be provided by Iden-

If an [Operational State](#page-6-4) change is triggered [Execution Management](#page-6-6) may be

The state change request for [Function Groups](#page-6-7) can be issued by several AUTOSAR

• Platform Health Management to trigger error recovery, e.g. to activate fall-

• [Update and Config Management](#page-6-15) to switch the system into states where

• [Network Management](#page-6-10) to coordinate required functionality and network state

AUTOSAR Applications may provide their own property or event via an ara com interface, where the [State Management](#page-6-1) is subscribing to, to trigger [State Man](#page-6-1)[agement](#page-6-1) internal events. Since [State Management](#page-6-1) functionality is critical, access from other AUTOSAR Applications must be secured, e.g. by Identity and Ac-

• authorized applications, e.g. a vehicle state manager which might be located in a

• [State Management](#page-6-1) may be monitored and supervised by Platform Health

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

requested to set [Function Groups](#page-6-7) or [Machine State](#page-6-8) into new States.

• [Adaptive Diagnostics](#page-6-14), to switch the system into diagnostic states

[State](#page-6-8) transitions by requesting them from [Execution Management](#page-6-6).

• [State Management](#page-6-1) provides interfaces to request information about current

A [Machine State](#page-6-8) is a specific type of [Function Group State](#page-6-11) (see [7.2.2\)](#page-18-2). [Ma](#page-6-8)[chine States](#page-6-8) and all other [Function Group States](#page-6-11) are determined and requested by the [State Management](#page-6-1) functional cluster, see [7.2.3.](#page-20-0) The set of active States is significantly influenced by vehicle-wide events and modes which are evalu-

The [Function Group States](#page-6-11), including the [Machine State](#page-6-8), define the current set of running [Processes](#page-6-5). Each [Application](#page-7-6) can declare in its [Execution Man](#page-6-13)[ifests](#page-6-13) in which [Function Group States](#page-6-11) its [Processes](#page-6-5) have to be running.

The start-up sequence from initial state Startup to the point where [State Manage](#page-6-1)[ment](#page-6-1), SM, requests the initial running machine state Driving is illustrated in Figure [7.1](#page-16-1)

<span id="page-16-1"></span>**Figure 7.1: Start-up Sequence – from Startup to initial running state Driving**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[State Management](#page-6-1) is responsible for handling the following states:

ated into [State Managements](#page-6-1) internal [Operational States](#page-6-4).

as an example Driving State is no mandatory State.

states

<span id="page-16-0"></span>**7.2.1 Machine State**

17 of 40

• Machine State see [7.2.1](#page-16-0)

• Function Group State see [7.2.2](#page-18-2)

An arbitrary state change sequence to machine state StateXYZ is illustrated in Figure [7.2.](#page-17-1) Here, on receipt of the state change request, [Execution Management](#page-6-6) terminates running [Processes](#page-6-5) and then starts [Processes](#page-6-5) active in the new state before

<span id="page-17-1"></span>**Figure 7.2: State Change Sequence – Transition to machine state StateXYZ**

[Execution Management](#page-6-6) will be controlled by [State Management](#page-6-1) and therefore it should not execute any [Function Group State](#page-6-11) changes on its own. This creates some expectations towards system configuration. The shall be done in this way that [State Management](#page-6-1) will run in every [Machine State](#page-6-8) (this includes Startup, Shutdown and Restart). Above expectation is needed in order to ensure that there is always a software entity that can introduce changes in the current state of the [Ma](#page-7-5)[chine](#page-7-5). If (for example) system integrator doesn't configure [State Management](#page-6-1) to be started in Startup [Machine State](#page-6-8), then [Machine](#page-7-5) will never be able transit to any other state and will be stuck forever in it. This also applies to any other [Machine](#page-6-8)

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[State](#page-6-8) state that doesn't have [State Management](#page-6-1) configured.

confirming the state change to [State Management](#page-6-1).

<span id="page-17-0"></span>**7.2.1.1 Startup**

18 of 40

As mentioned in [7.2.1.1](#page-17-0) AUTOSAR assumes that [State Management](#page-6-1) will be configured to run in Shutdown. State transition is not a trivial system change and it can fail for a number of reasons. When ever this happens you may want [State Management](#page-6-1) to be still alive, so you can report an error and wait for further instructions. Please note that very purpose of this state is to shutdown [Machine](#page-7-5) (this includes [State](#page-6-1) [Management](#page-6-1)) in a clean manner. Unfortunately this means that at some point [State](#page-6-1) [Management](#page-6-1) will no longer be available and it will not be able to report errors anymore.

As mentioned in [7.2.1.1](#page-17-0) AUTOSAR assumes that [State Management](#page-6-1) will be config-

If more than one group of functionally coherent [Applications](#page-7-6) is installed on the same machine, the [Machine State](#page-6-8) mechanism is not flexible enough to control these functional clusters individually, in particular if they have to be started and terminated with interleaving lifecycles. Many different [Machine States](#page-6-8) would be required in this

To support this use case, additional [Function Groups](#page-6-7) and [Function Group](#page-6-11) [States](#page-6-11) can be configured. Other use cases where starting and terminating individual groups of [Processes](#page-6-5) might be necessary including diagnostice and error recovery.

In general, [Machine States](#page-6-8) are used to control machine lifecycle (startup/shutdown/restart) and [Processes](#page-6-5) of platform level [Applications](#page-7-6) while other [Function](#page-6-11) [Group States](#page-6-11) individually control [Processes](#page-6-5) which belong to groups of functionally

**[SWS\_SM\_0001] Available Function Group (states)** d [State Management](#page-6-1) shall obtain available [Function Groups](#page-6-7) and their potential states from the [Ma](#page-6-12)[chine Manifest](#page-6-12) to set-up the [Function Group](#page-6-7) specific state management. c

[Processes](#page-6-5) reference in their [Execution Manifest](#page-6-13) the states in which they want to be executed. A state can be any [Function Group State](#page-6-11), including a [Machine](#page-6-8) [State](#page-6-8). For details see [\[7\]](#page-8-9), especially "Mode-dependent Startup Configuration" chapter

The arbitrary state change sequence as shown in Figure [7.2](#page-17-1) applies to state changes of any [Function Group](#page-6-7) - just replace "MachineState" by the name of the [Function](#page-6-7) [Group](#page-6-7). On receipt of the state change request, [Execution Management](#page-6-6) terminates

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

ured to run in Restart. The reasons for doing so are the same as for [7.2.1.2.](#page-18-0)

case to cover all possible combinations of active functional clusters.

Those errors will be handled in a implementation specific way.

<span id="page-18-0"></span>**7.2.1.2 Shutdown**

<span id="page-18-1"></span>**7.2.1.3 Restart**

<span id="page-18-2"></span>**7.2.2 Function Group State**

<span id="page-18-3"></span>coherent user level [Applications](#page-7-6).

and "Function Groups" chapter.

*[\(RS\\_SM\\_00001\)](#page-12-1)*

19 of 40

not longer needed [Processes](#page-6-5) and then starts [Processes](#page-6-5) active in the new [Func](#page-6-11)[tion Group State](#page-6-11) before confirming the state change to [State Management](#page-6-1).

<span id="page-19-0"></span>**[SWS\_SM\_0002] Function Group State Change Request** d [State Management](#page-6-1) shall implement functionality to enable [Adaptive Applications](#page-7-7) and Adaptive Platform Applications to change the [Function Group State](#page-6-11) of [Function](#page-6-7)

It might be that [State Management](#page-6-1) declines or delays the request to change a [Function Group](#page-6-7)s state, based on [State Management](#page-6-1) internal [Operational](#page-6-4) [State](#page-6-4) or another [Adaptive Application](#page-7-7) or Adaptive Platform Application with higher priority that has the ownership of a [Function Group](#page-6-7). As per current specification several [Adaptive Applications](#page-7-7) or Adaptive Platform Applications use the service interface of [State Management](#page-6-1) e.g. [Update and](#page-6-15) [Config Management](#page-6-15) and a superior Function Group Manager. To ensure that the decision to set [Function Groups](#page-6-7) into a dedicated [Function Group State](#page-6-11) of a "more important" application is not "undermined" by a "less important" application, the application with a higher priority (project specific) get the ownership of the requested

<span id="page-19-1"></span>**[SWS\_SM\_0003] Function Group State Retrieval** d [State Management](#page-6-1) shall implement functionality to enable [Adaptive Applications](#page-7-7) and Adaptive Platform Applications to retrieve the [Function Group State](#page-6-11) of [Function](#page-6-7)

<span id="page-19-2"></span>**[SWS\_SM\_0004] Function Group State Change Request Result** d [State Man](#page-6-1)[agement](#page-6-1) shall return an appropriate result to the [Adaptive Applications](#page-7-7) and Adaptive Platform Applications which has requested a [Function Group](#page-6-11)

The system might contain calibration data for variant handling. This might include that some of the [Function Groups](#page-6-7) configured in the [Machine Manifest](#page-6-12) are not intended to be executed on this system. therefore [State Management](#page-6-1) has to evaluate calibration data to gather information about [Function Groups](#page-6-7) not configured for the

**[SWS\_SM\_0005] Function Group Calibration Support** d [State Management](#page-6-1) shall receive information about deactivated [Function Groups](#page-6-7) from calibration data. c

**[SWS\_SM\_0006] Function Group Calibration Support** d [State Management](#page-6-1) shall decline the request of [Adaptive Applications](#page-7-7) and Adaptive Platform Applications to change the [Function Group State](#page-6-11) of a [Function Group](#page-6-7) which

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-19-4"></span>The storage and reception of calibration data is implementation specific.

is not configured to run in this variant. c*[\(RS\\_SM\\_00001,](#page-12-1) [RS\\_SM\\_00300\)](#page-12-2)*

[Function Groups](#page-6-7) as long as it does not release the request.

[Groups](#page-6-7) and State of [Machine State](#page-6-8) c*[\(RS\\_SM\\_00001\)](#page-12-1)*

[Groups](#page-6-7) c*[\(RS\\_SM\\_00001\)](#page-12-1)*

[State](#page-6-11) change. c*[\(RS\\_SM\\_00001\)](#page-12-1)*

*[\(RS\\_SM\\_00001,](#page-12-1) [RS\\_SM\\_00300\)](#page-12-2)*

<span id="page-19-3"></span>system variant

20 of 40

<span id="page-20-0"></span>**7.2.3 State Management Architecture**

on standardized configuration parameters.

and [Applications](#page-7-6) is shown in Figure [7.3.](#page-21-1)

considered for arbitration.

forms.

21 of 40

running [Processes](#page-6-5), depending on the current States.

[State Management](#page-6-1) is the functional cluster which is responsible for determining the current set of active [Function Group States](#page-6-11), including the [Machine State](#page-6-8), and for initiating State transitions by requesting them from [Execution Management](#page-6-6). [Ex](#page-6-6)[ecution Management](#page-6-6) performs the State transitions and controls the actual set of

[State Management](#page-6-1) is the central point where new [Function Group States](#page-6-11) can be requested and where the requests are arbitrated, including coordination of contradicting requests from different sources. Additional data and events might need to be

[State Management](#page-6-1) functionality is highly project specific, and AUTOSAR decided against specifying functionality like the Classic Platforms BswM for the Adaptive Platform. It is planned to only specify set of basic service interfaces, and to encapsulate the actual arbitration logic into project specific code (e.g. a library), which can be plugged into the [State Management](#page-6-1) framework and has standardized interfaces between framework and arbitration logic, so the code can be reused on different plat-

The arbitration logic code might be individually developed or (partly) generated, based

An overview of the interaction of [State Management](#page-6-1), [Execution Management](#page-6-6)

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-21-1"></span>**Figure 7.3: State Management Architecture**

Please note that the term 'Component' is not yet finally decided and therefore subject

A single process is comprised of one or multiple [Components](#page-6-2). A component is e.g. a thread. To fulfill the needs of a resource optimized system it is necessary to control [Processs](#page-6-5) and therefore their [Components](#page-6-2) in a more fine-grained way than it is possible by [Execution Management](#page-6-6). When the internal behavior of a [Process](#page-6-5) should be changed by [Execution Management](#page-6-6) it is needed to unload [Process](#page-6-5) from memory (including high latency due to persisting) and reload the [Executable](#page-7-4) from filesystem to memory. This behavior is resource consuming with respect to (flash-)memory

So therefore [Components](#page-6-2) and their corresponding states are introduced. The [Com](#page-6-3)[ponent States](#page-6-3) are derived by [State Management](#page-6-1) from internal [Operational](#page-6-4)

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-21-0"></span>**7.3 State Management and Components**

bandwidth, CPU load and execution time.

[States](#page-6-4) and from project specific requirements.

of change!

22 of 40

One important use-case is the 'late-wakeup', where a new wakeup reason is found during a running shutdown. With the current approach the shutdown can't be interrupted and all [Processs](#page-6-5) have to be unloaded and newly loaded. With the [Compo](#page-6-3)[nent States](#page-6-3) it is possible to switch all [Components](#page-6-2) to their 'OFF' state, where all e.g. persisting should be done (like when a [Process](#page-6-5) gets termination request from [Execution Management](#page-6-6)), but they will stay in memory and can continue their work immediately when they are set into [Component State](#page-6-3) 'ON' again by [State Man-](#page-6-1)

**[SWS\_SM\_0010] Component (states)** d [State Management](#page-6-1) shall enable [Pro](#page-6-5)[cesses](#page-6-5) to change their internal behavior without the need of being reloaded. c

<span id="page-22-1"></span>**[SWS\_SM\_0011] Component (states) Handling** d [State Management](#page-6-1) shall calculate [Component States](#page-6-3) from current [Operational State](#page-6-4) and other project specific requirements and send the state to the registered [Components](#page-6-2). c

To enable [Components](#page-6-2) to receive [Component States](#page-6-3) they have to register at State Manager via its API interface (see section [8.2](#page-31-0) API function definition). When [Components](#page-6-2) are not longer interested in receiving [Component States](#page-6-3) they have to un-register form State Manager, thus these [Components](#page-6-2) are removed from State Managers internal list. Registration is done by calling the consturctor of Component-

**[SWS\_SM\_0012] Component (states) Registration** d [State Management](#page-6-1) shall provide means to [Components](#page-6-2) to register / un-register for receiving [Component](#page-6-3)

[Components](#page-6-2) are allowed to temporary delay the next provided [Component State](#page-6-3) when it sees a reason to do so (e.g. an OFF state might be delayed due to an ongoing phone call). therefore each [Component](#page-6-2) has to confirm that it has received the request to enter a new [Component State](#page-6-3). This confirmation shall contain the current state (either the requested one or the previous one) of the [Component](#page-6-2) and a result. For details see section [8.2.1.5.](#page-32-1) When the transition to the requested state is delayed [State](#page-6-1) [Management](#page-6-1) retries to request the [Component State](#page-6-3) after a configured timeout has exceeded. This retry shall be done a configured number of times. Timeout values and

**[SWS\_SM\_0013] Component (states) Configuration** d [State Management](#page-6-1) shall retrieve configuration parameters for [Components](#page-6-2) from [Execution Manifest](#page-6-13). c

<span id="page-22-4"></span>**[SWS\_SM\_0014] Component (states) Enforcement** d [State Management](#page-6-1) shall force to enter a [Component State](#page-6-3) when the configured retry count and timeout val-

<span id="page-22-5"></span>**[SWS\_SM\_0015] Component (states) Transitions** d [Components](#page-6-2) must be able to perform a transition from any [Component State](#page-6-3) into any [Component State](#page-6-3) that

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-22-2"></span>Client, un-registration is done by calling its destructor.

<span id="page-22-3"></span>retry counts shall be retrieved from [Execution Manifest](#page-6-13)

<span id="page-22-0"></span>[agement](#page-6-1).

*[\(RS\\_SM\\_00002\)](#page-12-3)*

*[\(RS\\_SM\\_00002\)](#page-12-3)*

[States](#page-6-3). c*[\(RS\\_SM\\_00002\)](#page-12-3)*

*[\(RS\\_SM\\_00002\)](#page-12-3)*

23 of 40

ues are exceeded. c*[\(RS\\_SM\\_00002\)](#page-12-3)*

they have defined. c*[\(RS\\_SM\\_00002\)](#page-12-3)*

[Component States](#page-6-3) are used in conjunction with [Adaptive Diagnostics](#page-6-14) to im-

[Adaptive Diagnostics](#page-6-14) is responsible for diagnosing and configuring and resetting [Function Groups](#page-6-7). During any diagnostic is executed it is necessary to prevent

**[SWS\_SM\_0100] Prevent Shutdown due to Diagnostic Session** d [State Manage](#page-6-1)[ment](#page-6-1) shall not shutdown the system during an active diagnostic session. Therefore [State Management](#page-6-1) has to register to [Adaptive Diagnostics](#page-6-14) to receive informa-

From [Adaptive Diagnostics](#page-6-14) point of view several different reset types have to be carried out to fulfill functionality of [Adaptive Diagnostics](#page-6-14). Because the interpreta-

is done differently by each OEM, parts of the reset functionality have to be delegated by [State Management](#page-6-1) to [Adaptive Applications](#page-7-7) and Adaptive Platform

Here the [Component States](#page-6-3) comes into scope again: The reset types may be carried out by application when the following reset types are 'translated' by [State Man-](#page-6-1)

The functionality behind this states is highly [Adaptive Application](#page-7-7) specific. When an [Adaptive Application](#page-7-7) sees no need to support such functionality this states may be skipped immediately. A 'hardReset' could be interpreted e.g. that an [Adap](#page-7-7)[tive Application](#page-7-7) has to reset its related hardware(e.g. a tuner application may reset the tuner hardware by means of the tuner driver). A 'softReset' may be interpreted e.g. that an [Adaptive Application](#page-7-7) has to load its default configuration.

A 'keyOffOnReset' may be translated by [State Managements](#page-6-1) internal logic to stop

Please note that this behavior is currently under discussion and therefore subject of

**[SWS\_SM\_0101] Diagnostic Reset** d [State Management](#page-6-1) shall implement means to receive reset requests for [Function Groups](#page-6-7) from [Adaptive Diagnostics](#page-6-14).

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[agements](#page-6-1) internal project specific logic to [Component States](#page-6-3)

plement means to handle reset requests. For further details see section [7.4.](#page-23-0)

<span id="page-23-0"></span>**7.4 Interaction with Adaptive Diagnostics**

tion about active diagnostic session c*[\(RS\\_SM\\_00100\)](#page-12-4)*

tion of the reset types (defined in ISO 14229-1)

and start the provided [Function Groups](#page-6-7).

<span id="page-23-1"></span>system from shutting down.

• hardReset

• softReset

Applications.

• hardReset

• softReset

<span id="page-23-2"></span>change!

24 of 40

• keyOffOnReset

[State Management](#page-6-1) shall carry out the project specific actions for the specific reset

<span id="page-24-1"></span>**[SWS\_SM\_0102] Component States for Reset** d [State Management](#page-6-1) shall provide functionality to enable [Components](#page-6-2) to implement means to execute specific reset

The [Function Group](#page-6-7) [Machine State](#page-6-8) has to be handled in a different way when executing reset requests from [Adaptive Diagnostics](#page-6-14): A 'hardReset' could be interpreted e.g. that an [Adaptive Application](#page-7-7) has to be launched (by requesting e.g. [Function Group](#page-6-7) 'reset' from [Execution Management](#page-6-6)) which carries out the OS or hardware specific reset. A 'softReset' could be interpreted by shutting down all [Function Groups](#page-6-7) and requesting a [Machine State](#page-6-8) 'restart' from [Execution](#page-6-6)

But this functionality is project-specific, too. So therefore the correct mapping has to

[State Management](#page-6-1) is the central point in the system, where a reset for the [Machine](#page-7-5) could be requested. So [State Management](#page-6-1) has to keep track of reset causes and

**[SWS\_SM\_0103] Diagnostic Reset Last Cause** d [State Management](#page-6-1) shall provide functionality to persist reset type before [Machine](#page-7-5) reset is carried. c*[\(RS\\_SM\\_00100,](#page-12-4)*

<span id="page-24-3"></span>**[SWS\_SM\_0104] Diagnostic Reset Last Cause Retrieval** d [State Management](#page-6-1) shall read out the last persisted reset cause when [State Management](#page-6-1) is spawned. This reset cause has to be provided via its service interface c*[\(RS\\_SM\\_00100,](#page-12-4)*

**[SWS\_SM\_0105] Diagnostic Reset Last Cause Reset** d [State Management](#page-6-1) shall reset the last persisted reset cause immediately after [State Management](#page-6-1) has read

[Update and Config Management](#page-6-15) is responsible for updating [Function](#page-6-7) [Groups](#page-6-7), [Manifests](#page-7-8) (execution or machine manifest) or the whole [AUTOSAR](#page-7-1) [Adaptive Platform](#page-7-1). During any update is executed it is necessary to prevent

**[SWS\_SM\_0200] Prevent Shutdown due to Update Session** d [State Manage](#page-6-1)[ment](#page-6-1) shall not shutdown the system during an update session is active. therefore [State Management](#page-6-1) has to register to [Update and Config Management](#page-6-15) to re-

To enable [Update and Config Management](#page-6-15) to fulfill its functionality an update and a verify state should be available in the [Manifests](#page-7-8) for each [Function Group](#page-6-7) and

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

types by using [Component States](#page-6-3). c*[\(RS\\_SM\\_00100,](#page-12-4) [RS\\_SM\\_00002\)](#page-12-3)*

<span id="page-24-2"></span>has to reset the persistent reset cause when it is newly spawned.

out the current value. c*[\(RS\\_SM\\_00100,](#page-12-4) [RS\\_SM\\_00101\)](#page-12-5)*

<span id="page-24-0"></span>**7.5 Interaction with Update and Config Management**

ceive information about active update session c*[\(RS\\_SM\\_00100\)](#page-12-4)*

type c*[\(RS\\_SM\\_00100\)](#page-12-4)*

[Management](#page-6-6).

*[RS\\_SM\\_00101\)](#page-12-5)*

<span id="page-24-4"></span>*[RS\\_SM\\_00101\)](#page-12-5)*

<span id="page-24-5"></span>system from shutting down.

25 of 40

be done by the OEM code, too.

for [Machine State](#page-6-8). [Update and Config Management](#page-6-15) has to request the corre-

<span id="page-25-1"></span>**[SWS\_SM\_0201] Reset Execution** d [State Management](#page-6-1) shall implement means to issue a [Machine](#page-7-5) reset when [Machine State](#page-6-8) changes from [Function Group](#page-6-11)

In case of an update of an [Adaptive Applications](#page-7-7) which does not imply an ECU/ machine reset (i.e. soft reset), [Execution Management](#page-6-6) needs to be triggered to reparse the [Manifests](#page-7-8) (execution or machine manifest) of this [Adaptive Appli](#page-7-7)[cation](#page-7-7) prior to restarting it (in order to start it with the right (i.e updated) configuration). Otherwise [Execution Management](#page-6-6) would only reparse the processed [Manifests](#page-7-8) during the next ECU/machine reset (which is too late). For that purpose, an additional interface is needed between [Update and Config Management](#page-6-15), [State Manage-](#page-6-1)

To be portable between different ECUs the [Adaptive Applications](#page-7-7) should not have the need to know which networks are needed to fulfill its functionality, because on different ECUs the networks could be configured differently. To control the availability of networks for several [Adaptive Applications](#page-7-7) [State Management](#page-6-1) interacts with

[Network Management](#page-6-10) provides multiple instances of NetworkHandles, where each

The NetworkHandles are defined in the [Machine Manifest](#page-6-12) and are there assigned

**[SWS\_SM\_0300] NetworkHandle Configuration** d [State Management](#page-6-1) shall receive information about NetworkHandles and their associated [Function Group](#page-6-11)

Whenever (partial) networks are activated or deactivated from outside request and this set of (partial) networks is represented by a NetworkHandle in [Machine Manifest](#page-6-12) [Network Management](#page-6-10) will change the value of the corresponding NetworkHandle. [State Management](#page-6-1) is notified about the change, because it has registered to all availabe NetworkHandle fields. When [State Management](#page-6-1) recognizes a change in a fields value it sets the corresponding [Function Group](#page-6-7) in the [Function Group](#page-6-11)

[State](#page-6-11) where the NetworkHandle is configured for in the [Machine Manifest](#page-6-12).

<span id="page-25-3"></span>**[SWS\_SM\_0301] NetworkHandle Registration** d [State Management](#page-6-1) shall register for all NetworkHandles provided by [Network Managements](#page-6-10) which are available from

**[SWS\_SM\_0302] NetworkHandle to FunctionGroupState** d [State Management](#page-6-1) shall set [Function Groups](#page-6-7) to the corresponding [Function Group State](#page-6-11) which

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[Network Management](#page-6-10) via a service interface. For details see section [9.3.3.](#page-37-0)

sponding [Function Group State](#page-6-11) from [State Management](#page-6-1).

[State](#page-6-11) 'update' to 'verify'. c*[\(RS\\_SM\\_00100\)](#page-12-4)*

[ment](#page-6-1) and [Execution Management](#page-6-6).

represents a set of (partial) networks.

<span id="page-25-4"></span>[Machine Manifest](#page-6-12). c*[\(RS\\_SM\\_00400\)](#page-12-6)*

26 of 40

<span id="page-25-2"></span>to a [Function Group State](#page-6-11).

<span id="page-25-0"></span>**7.6 Interaction with Network Management**

[States](#page-6-11) from [Machine Manifest](#page-6-12). c*[\(RS\\_SM\\_00400\)](#page-12-6)*

is configured in the [Machine Manifest](#page-6-12) for the NetworkHandle when it recognizes a

Vice versa [State Managements](#page-6-1) shall change the value of the NetworkHandle when a [Function Group](#page-6-7) has to change its [Function Group State](#page-6-11) and an association between this [Function Group State](#page-6-11) and the Network handle is available in [Machine Manifest](#page-6-12). [Network Management](#page-6-10) will recognize this change and will

**[SWS\_SM\_0303] FunctionGroupState to NetworkHandle** d [State Management](#page-6-1) shall change the value of NetworkHandle when [Function Groups](#page-6-7) changes its [Function Group State](#page-6-11) and a NetworkHandle is associated to this [Function](#page-6-11)

It might be needed that a [Function Group](#page-6-7) stays longer in its [Function Group](#page-6-11) [State](#page-6-11) when the causing (partial) network set has been switched off or a (partial) network is longer available than the causing [Function Group](#page-6-7) has been switched to [Function Group State](#page-6-11) 'Off'. This is called 'afterrun'. The corresponding timeout-

<span id="page-26-5"></span>**[SWS\_SM\_0304] Network Afterrun** d [State Management](#page-6-1) shall support means to support 'afterrun' to switch off related [Function Groups](#page-6-7) or (partial) networks. The timeout value for this 'afterrun' has to be read from e.g. [Machine Manifest](#page-6-12). c

[Execution Management](#page-6-6) is used to execute the the [Function Group State](#page-6-11) changes. The decision to change the State of [Machine State](#page-6-8) or the [Function](#page-6-11) [Group State](#page-6-11) of [Function Groups](#page-6-7) might come from inside of [State Manage](#page-6-1)[ment](#page-6-1) based on [Operational State](#page-6-4) (or other project specific requirements) or might be requested at [State Management](#page-6-1) from an external [Adaptive Application](#page-7-7).

<span id="page-26-1"></span>**[SWS\_SM\_0400] Execution Management** d [State Management](#page-6-1) shall use API of [Execution Management](#page-6-6) to change the State of [Machine State](#page-6-8) or [Function](#page-6-11)

[Execution Management](#page-6-6) might not be able to carry out the requested [Function](#page-6-11) [Group State](#page-6-11) change due to several reasons (e.g. corrupted binary). [Execution](#page-6-6)

**[SWS\_SM\_0401] Execution Management Results** d [State Management](#page-6-1) shall evaluate the results of request to [Execution Management](#page-6-6). Based on this results

<span id="page-26-3"></span>**[SWS\_SM\_0402] Function Group State CHange Results** d [State Management](#page-6-1) [s](#page-6-11)hall provide [Function Group States](#page-6-11) based on the results of [Function Group](#page-6-11)

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

[State Management](#page-6-1) might decide to do further actions c*[\(RS\\_SM\\_00001\)](#page-12-1)*

<span id="page-26-4"></span>change the state of the (partial) networks accordingly to the NetworkHandle.

[Group State](#page-6-11) in the [Machine Manifest](#page-6-12). c*[\(RS\\_SM\\_00400\)](#page-12-6)*

change in NetworkHandle value. c*[\(RS\\_SM\\_00400\)](#page-12-6)*

value has to be configured in [Machine Manifest](#page-6-12)

<span id="page-26-0"></span>**7.7 Interaction with Execution Management**

[Group State](#page-6-11) of [Function Groups](#page-6-7). c*[\(RS\\_SM\\_00001\)](#page-12-1)*

<span id="page-26-2"></span>[Management](#page-6-6) returns the result of the request.

*[\(RS\\_SM\\_00400\)](#page-12-6)*

27 of 40

[State](#page-6-11) change requests to [Execution Management](#page-6-6) via its service interface c

On an ECU several machines might run in a virtualized environment. Each of the virtual machines might contain an AUTOSAR Adaptive platform. So therefore each of the virtual machines contain [State Management](#page-6-1). To have coordinated control over the several virtual machines there has to be virtual machine which supervises the

**[SWS\_SM\_0500] Virtualized State Management** d [State Management](#page-6-1) shall be able to register to a supervising [State Management](#page-6-1) instance to receive information

**[SWS\_SM\_0501] Virtualized State Management Operational State** d [State Man](#page-6-1)[agement](#page-6-1) shall implement means to calculate its [Operational State](#page-6-4) based on information from a supervising [State Management](#page-6-1) instance. c*[\(RS\\_SM\\_00200,](#page-12-7)*

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-27-0"></span>**7.8 State Management in a virtualized environment**

<span id="page-27-2"></span>about the whole ECU state. c*[\(RS\\_SM\\_00200,](#page-12-7) [RS\\_SM\\_00201\)](#page-12-8)*

*[\(RS\\_SM\\_00001\)](#page-12-1)*

<span id="page-27-1"></span>whole ECU state.

*[RS\\_SM\\_00201\)](#page-12-8)*

28 of 40

<span id="page-28-0"></span>**8 API specification**

*Name:* ComponentState *Type:* ara::core::string

*Range:* kInit 'kInit' Components

<span id="page-28-5"></span>kOff 'kOff' Component shall

kOn 'kOn' Component shall

kHardReset 'khardReset' Component shall

kSoftReset 'ksoftReset' Component shall

kFastOff 'kFastOff' Component shall

*Syntax:* class ComponentState : ara::core::string;

*Description:* Defines the mandatory internal states of a [Component](#page-6-2) (see [7.3\)](#page-21-0).

**Table 8.1: ComponentState**

— AUTOSAR CONFIDENTIAL —

**Header file:** component\_client.h

29 of 40

<span id="page-28-3"></span>**8.1.2 ComponentClientReturnType**

*Name:* ComponentClientReturnType

<span id="page-28-1"></span>**8.1 Type definitions**

<span id="page-28-2"></span>**8.1.1 ComponentState**

AUTOSAR AP Release 18-10

initial state. Valid till it receives any other state from [State](#page-6-1) [Management](#page-6-1)

prepare for shutdown e.g.

perform a hard reset (when applicable e.g. reset tuner hardware)

perform a soft reset (when applicable e.g.

configuration to factory default)

prepare for shutdown fast e.g. persist partially (e.g. for production diagnosis)

reset

<span id="page-28-4"></span>Document ID 908: AUTOSAR\_SWS\_StateManagement

persist

operate normally

*Type:* Scoped Enumeration of uint8\_t

30 of 40

*Range:* kSuccess 0 component state

<span id="page-29-2"></span><span id="page-29-0"></span>kGeneralError 1 error on

kPending 2 state change

<span id="page-29-1"></span>kInvalid 3 unknown state kAborted 4 confirm of

kRejected 5 immediate (in

<span id="page-29-3"></span>kUnchanged 6 State was not

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 18-10

change

successfully completed

accepted for processing, but not accepted for finally being carried

aborted state change due to other state change incoming

handler function) or delayed (after

kPending reporting) information that state was not accepted to

be taken. State

set)

get new [Component](#page-6-3) [State.](#page-6-3) Only used for

Document ID 908: AUTOSAR\_SWS\_StateManagement

Management will have to ask again for this state (e.g. with kForced

changed since last request to

polling mode in conjunction with Component-

Client::GetComponentState()

interface

out

*Syntax:* enum class ComponentClientReturnType : uint8\_t {

*Description:* Defines the error codes for ComponentClient operations.

<span id="page-30-3"></span>**Table 8.2: ComponentClientReturnType**

*Range:* kVoluntary 0 Component can

<span id="page-30-2"></span>**Table 8.3: RequestMode**

*Range:* kPoll 0 Component works

*Description:* Used to determine if ComponentClient operates in polling or event-based

**Table 8.4: StateUpdateMode**

— AUTOSAR CONFIDENTIAL —

kEvent 1 Component works

Document ID 908: AUTOSAR\_SWS\_StateManagement

kForced 1 Component has

kSuccess = 0, kGeneralError = 1, kPending = 2, kInvalid = 3, kAborted = 4, kRejected = 5, kUnchanged = 6

*Type:* Scoped Enumeration of uint8\_t

kVoluntary = 0, kForced = 1

*Type:* Scoped Enumeration of uint8\_t

kPoll = 0, kEvent = 1

}; **Header file:** component\_client.h

31 of 40

mode.

*Syntax:* enum class StateUpdateMode : uint8\_t {

*Syntax:* enum class RequestMode : uint8\_t {

*Description:* Defines enforcement options for ComponentClient operations.

}; **Header file:** component\_client.h

<span id="page-30-0"></span>**8.1.3 RequestMode**

*Name:* RequestMode

}; **Header file:** component\_client.h

<span id="page-30-1"></span>**8.1.4 StateUpdateMode**

*Name:* StateUpdateMode

AUTOSAR AP Release 18-10

decline state

to carry out state request

in polling mode(e.g.

safety critical environment)

in event mode

request

<span id="page-31-0"></span>**8.2 Function definitions**

<span id="page-31-1"></span>**8.2.1 ComponentClient class**

**Sync/Async:** Sync

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

**Sync/Async:** Sync

32 of 40

**Exceptions:** No exceptions thrown

<span id="page-31-3"></span>**8.2.1.2 ComponentClient::~ComponentClient**

*Syntax:* ~ComponentClient();

**Exceptions:** No exceptions thrown

*Description:* Destructor for ComponentClient.

<span id="page-31-4"></span>**8.2.1.3 ComponentClient::SetStateUpdateHandler**

*Service name:* ComponentClient::SetStateUpdateHandler

*Service name:* ComponentClient::~ComponentClient

in a more fine grained way by [State Management](#page-6-1).

*Service name:* ComponentClient::ComponentClient

*Syntax:* ComponentClient ara::core::string &s, [StateUpdateMode](#page-30-2) mode);

**Parameters (in):** s Unique name of the [Component](#page-6-2)

this class to get and report its state.

<span id="page-31-2"></span>**8.2.1.1 ComponentClient::ComponentClient**

The Component State API provides the functionality for a [Component](#page-6-2) to be controlled

<span id="page-31-5"></span>mode Value of requested operation mode

[ments](#page-6-1) communication channel (e.g. POSIX FIFO) for getting and reporting the Component State. Each [Component](#page-6-2) shall create an instance of

*Description:* Constructor for [ComponentClient](#page-31-5) which opens the [State Manage-](#page-6-1)

**Table 8.5: ComponentClient::ComponentClient**

**Table 8.6: ComponentClient::~ComponentClient**

std::function [<ComponentClientReturnType\(](#page-28-4) [ComponentState](#page-28-5) &, [RequestMode](#page-30-3) &)> f);

event based working mode

Document ID 908: AUTOSAR\_SWS\_StateManagement

**Parameters (in):** f callback handler for evaluating state changes in

— AUTOSAR CONFIDENTIAL —

*Syntax:* [ComponentClientReturnType](#page-28-4) SetStateUpdateHandler(

**Return value:** [kSuccess](#page-29-0) Registration of [Component](#page-6-2) handler was successful

cessful

*Description:* Interface for a [Component](#page-6-2) to register its handler to [State Management](#page-6-1)

**Table 8.7: ComponentClient::SetStateUpdateHandler**

**Return value:** [kSuccess](#page-29-0) Getting new [Component State](#page-6-3) from [State](#page-6-1)

*Description:* Interface for a [Component](#page-6-2) to receive its next internal state from [State](#page-6-1)

**Table 8.8: ComponentClient::GetComponentState**

[ComponentClientReturnType](#page-28-4) &status);

**Parameters (out):** state Value of the currently reported [Component State](#page-6-3)

— AUTOSAR CONFIDENTIAL —

[kInvalid](#page-29-1) Registration of [Component](#page-6-2) handler failed due to previous handler registration [kGeneralError](#page-29-2) Registration of [Component](#page-6-2) handler was not suc-

for retival of further Component States in event based working mode.

mode used to determine if a [Component](#page-6-2) can decline re-

[Management](#page-6-1) was successful [kUnchanged](#page-29-3) Getting new [Component State](#page-6-3) from [State](#page-6-1)

[kGeneralError](#page-29-2) Getting new [Component State](#page-6-3) from [State](#page-6-1) [Management](#page-6-1) was failed

[Management](#page-6-1). When mode parameter is set to kForced [Component](#page-6-2) has to enter the provided state(when it is valid). Used only in 'poll' working

status Result of a previously [Component State](#page-6-3) request

Document ID 908: AUTOSAR\_SWS\_StateManagement

[Management](#page-6-1) returned no new state

quested state or not

**Parameters (inout):** None **Parameters (out):** None

**Sync/Async:** Sync **Parameters (in):** None

**Parameters (out):** None

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None

**Return value:** None

33 of 40

**Exceptions:** No exceptions thrown

**Exceptions:** No exceptions thrown

mode.

*Syntax:* ConfirmComponentState(

<span id="page-32-1"></span>**8.2.1.5 ComponentClient::ConfirmComponentState**

*Service name:* ComponentClient::ConfirmComponentState

[ComponentState](#page-28-5) &state,

**Exceptions:** No exceptions thrown

<span id="page-32-0"></span>**8.2.1.4 ComponentClient::GetComponentState**

*Service name:* ComponentClient::GetComponentState

*Syntax:* [ComponentClientReturnType](#page-28-4) GetComponentState(

[ComponentState](#page-28-5) state, [RequestMode](#page-30-3) mode);

**Parameters (inout):** state Value of the Component State

*Description:* Interface for a [Component](#page-6-2) to report result of [Component State](#page-6-3) re-

**Table 8.9: ComponentClient::ConfirmComponentState**

This chapter lists all types used in service interfaces of the State Management.

**Table 9.1: Implementation Data Type - FunctionGroupState**

This chapter lists all provided service interfaces of the State Management.

*Kind* Provided Port *Interface* FunctionGroupState

**Table 9.2: Port Function Group State - State\_{FunctionGroup}**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

kOff 'kOff' FunctionGroup is in Off state kRunning 'kRunning' FunctionGroup is in running state kUpdate 'kUpdate' FunctionGroup is in Update state kVerify 'kVerify' FunctionGroup is in Verify state

quest to [State Management](#page-6-1).

<span id="page-33-0"></span>**9 Service Interfaces**

*Name* FunctionGroupState *Kind* TYPE REFERENCE *Derived from* ara::core::string

<span id="page-33-2"></span>**9.2 Provided Interfaces**

<span id="page-33-3"></span>**9.2.1 FunctionGroupState**

*Name* State\_{FunctionGroup}

*Description* Provides handling of FunctionGroupStates

<span id="page-33-4"></span>**9.2.1.1 Port**

*Variation*

34 of 40

*Description* Default FunctionGroup states

*Range* Limit Description

<span id="page-33-1"></span>**9.1 Type definitions**

<span id="page-34-0"></span>**9.2.1.2 Service Interface**

*NameSpace* ara::sm

*Name* RequestState

*Name* ReleaseRequest

*Name* FunctionGroupState

*Type* FunctionGroupState

*Parameter* -

<span id="page-34-2"></span>**9.2.1.4 Fields**

<span id="page-34-3"></span>**9.2.1.5 Events**

is changed.

35 of 40

*HasGetter* true *HasNotifier* true *HasSetter* false *Init-Value* 'kOff'

this [Function Group](#page-6-7)

*Application Error Set* [FunctionGroupStateErrorSet](#page-38-4)

*Application Error Set* [FunctionGroupStateErrorSet](#page-38-4)

<span id="page-34-1"></span>**9.2.1.3 Methods**

*Parameter*

*Name* FunctionGroupState

**Table 9.3: Service Interface State Management - FunctionGroupState**

*Description* Requests a new [Function Group State](#page-6-11) or [Machine State](#page-6-8) and gathers the ownership for

**Table 9.4: Service Interface FunctionGroupState - Method RequestState**

**Table 9.5: Service Interface FunctionGroupState - Method ReleaseRequest**

*Description* Contains the current status of the [Function Group](#page-6-7) {Function Group}

**Table 9.6: Service Interface FunctionGroupState - Field FunctionGroupState**

Due to the ara field type of [Function Group State](#page-6-11) an event is generated when a [Function Group State](#page-6-11) of a [Function Group](#page-6-7) or the State of [Machine State](#page-6-8)

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

*Type* FunctionGroupState

*Description* [Function Group State](#page-6-11) or [Machine State](#page-6-8) to be set.

[Function Group State](#page-6-11) or [Machine State](#page-6-8)

*Description* Releases the current ownership of a [Function Group](#page-6-7) or [Machine State](#page-6-8).

*Direction* IN

<span id="page-35-0"></span>**9.2.2 DiagnosticReset**

<span id="page-35-2"></span>**9.2.2.2 Service Interface**

*NameSpace* ara::sm

<span id="page-35-3"></span>**9.2.2.3 Methods**

<span id="page-35-5"></span>**9.2.3.1 Port**

*Variation*

<span id="page-35-6"></span>**9.2.3.2 Service Interface**

*NameSpace* ara::sm

<span id="page-35-7"></span>**9.2.3.3 Methods**

36 of 40

*Name* Diagnostic Reset

<span id="page-35-4"></span>**9.2.3 DiagnosticCommunicationControl**

*Name* DiagnosticCommunicationControl

*Name* Diagnostic Communication Control

*Name* DiagnosticReset

*Kind* Provided Port *Interface* DiagnosticReset

**Table 9.7: Port Adaptive Diagnostics - DiagnosticReset**

**Table 9.8: Service Interface State Management - Diagnostic Reset**

Please note that the method to carry out request the diagnostic reset is not yet agreed

*Kind* Provided Port *Interface* DiagnosticCommunicationControl

*Description* Provides handling of Adaptive Diagnostic communication control request

**Table 9.9: Port Adaptive Diagnostics - DiagnosticCommunicationControl**

**Table 9.10: Service Interface State Management - Diagnostic Communication Control**

Please note that the method to carry out request the communication control is not yet

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

agreed between [Adaptive Diagnostics](#page-6-14) and [State Management](#page-6-1) .

*Description* Provides handling of Adaptive Diagnostic reset request

between [Adaptive Diagnostics](#page-6-14) and [State Management](#page-6-1) .

<span id="page-35-1"></span>**9.2.2.1 Port**

*Variation*

<span id="page-36-0"></span>**9.3 Required Interfaces**

<span id="page-36-1"></span>**9.3.1 Adaptive Diagnostics**

<span id="page-36-3"></span>**9.3.2.1 Port**

*Variation*

<span id="page-36-5"></span>**9.3.2.3 Fields**

37 of 40

nostic session is ongoing is available in this release.

<span id="page-36-2"></span>**9.3.2 Update and Config Management**

*Name* PackageManagement

*Name* PackageManagement *NameSpace* ara::ucm::pkgmgr

*Name* CurrentStatus

*HasGetter* true *HasNotifier* true *HasSetter* false *Init-Value* false

session *Type* PackageManagerStatusType

<span id="page-36-4"></span>**9.3.2.2 Service Interface**

This chapter lists all required service interfaces of the State Management.

Please note that no interface to [Adaptive Diagnostics](#page-6-14) to be informed if a Diag-

*Kind* Required Port *Interface* PackageManagement *Description* provides information about current status of update session

**Table 9.11: Port Update and Config Management - PackageManagement**

**Table 9.12: Service Interface Update and Config Management - PackageManagement**

*Description* Set to kIdle by [Update and Config Management](#page-6-15) when not active. Any other

**Table 9.13: Service Interface Update and Config Management - Field CurrentStatus**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

value is usedto prevent shutdown of the system during active update

<span id="page-37-0"></span>**9.3.3 Network Management**

<span id="page-37-2"></span>**9.3.3.2 Service Interface**

*Name* NetworkHandle *NameSpace* ara::nm

*Name* NetworkHandle

*Type* BooleanType

<span id="page-37-4"></span>**9.4 Application Errors**

38 of 40

*HasGetter* true *HasNotifier* true *HasSetter* true *Init-Value* false

*Name* NetworHandle\_{NmNode}

*Kind* Required Port *Interface* NetworkHandle

**Table 9.14: Port Network Management - NetworkHandle**

**Table 9.15: Service Interface Network Management - NetworkHandle**

Please note that this field is not yet finally discussed and therefore subject of change.

*Description* Set to true by [Network Management](#page-6-10) when (partial) networks are active or by [State Management](#page-6-1) to activate (partial) networks

**Table 9.16: Service Interface Network Management - Field NetworkHandle**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

This chapter lists all application errors of [State Management](#page-6-1).

*Description* contains information about active network handle

<span id="page-37-1"></span>**9.3.3.1 Port**

<span id="page-37-3"></span>**9.3.3.3 Fields**

*Variation*

<span id="page-38-0"></span>**9.4.1 Application Error Domain**

<span id="page-38-2"></span>**9.4.2 Application Error Set**

39 of 40

<span id="page-38-3"></span>**9.4.2.1 FunctionGroupStateErrorSet**

*Error Set Name* FunctionGroupStateError

*Reference* [kInvalid](#page-38-5), [kFailed](#page-38-6), [kDelay](#page-38-7)

<span id="page-38-1"></span>**9.4.1.1 FunctionGroupStateErrors**

*Name Code Description*

kSuccess 0 FunctionGroup State

<span id="page-38-5"></span>kInvalid 1 FunctionGroup State

<span id="page-38-6"></span>kFailed 2 FunctionGroup State

<span id="page-38-7"></span>kDelay 3 FunctionGroup State

*Description* The potential errors values returned using [State Managements](#page-6-1)

[Function Group State](#page-6-11) change service interface

<span id="page-38-4"></span>**Table 9.18: Application Error Set of FunctionGroupState**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

**Table 9.17: Application Errors of FunctionGroupState**

AUTOSAR AP Release 18-10

change request was executed successfully

change request was invalid e,g, unknown

change request failed due to other reason

change request was delayed due to ownership

state

<span id="page-39-0"></span>**A Used Interfunctional Cluster Interfaces**

— AUTOSAR CONFIDENTIAL —

Document ID 908: AUTOSAR\_SWS\_StateManagement

<span id="page-39-1"></span>**B Not applicable requirements**

40 of 40