• Refinement of Deterministic

• Deterministic Execution • Resource Limitation • State Management

• Fault Tolerance elaboration

• State Management elaboration, introduction of Function Groups • Recovery actions for Platform Health

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• Resource limitation and deterministic

• Updated Process lifecycle to clarify Process and Execution States • Updated Application Recovery

Execution

Actions

Management

execution

• Initial release

— AUTOSAR CONFIDENTIAL —

**Document Title** Specification of Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 721

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 107

Management

**Document Change History**

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 107

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and abbreviations](#page-8-0) 9

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other functional clusters](#page-13-0) 14

[6 Requirements tracing](#page-14-0) 15

[7 Functional specification](#page-18-0) 19

[6.1 Not applicable requirements](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18

[7.1 Technical Overview](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.1 Terms](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.2 Application](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.3 Adaptive Application](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.4 Executable](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.5 Process](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.6 Execution Manifest](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.7 Machine Manifest](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.8 Manifest Format](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2 Execution Management Responsibilities](#page-24-0) . . . . . . . . . . . . . . . . . 25 [7.3 Process Lifecycle Management](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . 26 [7.3.1 Execution State](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3.2 Process States](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.3 Startup and Shutdown](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.3.1 Ordering](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.3.2 Arguments](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3.3.3 Environment Variables](#page-30-0) . . . . . . . . . . . . . . . . . 31 [7.3.4 Startup Sequence](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.3.4.1 Execution Dependency](#page-32-0) . . . . . . . . . . . . . . . . . 33

[7.4 State Management](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

— AUTOSAR CONFIDENTIAL —

[3.1 Input Documents](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.2 Related Standards and Norms](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to Car Domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 Platform Dependencies](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Operating System Interface](#page-13-2) . . . . . . . . . . . . . . . . . . . 14 [5.1.2 Persistency](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.3 Dependencies on Platform Health Management](#page-13-4) . . . . . . . 14 [5.2 Other Dependencies](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[1.1 What is Execution Management?](#page-6-1) . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Interaction with AUTOSAR Runtime for Adaptive](#page-6-2) . . . . . . . . . . . . 7

**Table of Contents**

3 of 107

[7.4.1 Overview](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.4.2 Machine State](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.4.2.1 Startup](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.4.2.2 Shutdown](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.4.2.3 Restart](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.4.3 Function Group State](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . 41 [7.4.4 State Interaction](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.4.5 State Transition](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.4.6 State Information](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.5 Application Recovery Actions](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . 52 [7.5.1 Overview](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.5.2 Process State Information](#page-52-0) . . . . . . . . . . . . . . . . . . . 53 [7.5.2.1 Get Process States Information](#page-52-1) . . . . . . . . . . . . 53 [7.5.2.2 Process State Transition Event](#page-52-2) . . . . . . . . . . . . 53 [7.5.3 Recovery Actions](#page-52-3) . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.5.3.1 Process Restart](#page-52-4) . . . . . . . . . . . . . . . . . . . . 53 [7.5.3.2 Enter Safe State](#page-52-5) . . . . . . . . . . . . . . . . . . . . 53

[7.6 Deterministic Execution](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.6.1 Determinism](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.6.1.1 Time Determinism](#page-55-0) . . . . . . . . . . . . . . . . . . . 56 [7.6.1.2 Data Determinism](#page-55-1) . . . . . . . . . . . . . . . . . . . 56 [7.6.1.3 Full Determinism](#page-55-2) . . . . . . . . . . . . . . . . . . . . 56 [7.6.2 Redundant Deterministic Execution](#page-56-0) . . . . . . . . . . . . . . 57 [7.6.3 Cyclic Deterministic Execution](#page-59-0) . . . . . . . . . . . . . . . . . 60 [7.6.3.1 Control of Cyclic Execution](#page-60-0) . . . . . . . . . . . . . . 61 [7.6.3.2 Worker Pool](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . 63 [7.6.3.3 Random Numbers](#page-64-0) . . . . . . . . . . . . . . . . . . . 65 [7.6.3.4 Time Stamps](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . 65 [7.6.3.5 Real-Time Resources](#page-65-0) . . . . . . . . . . . . . . . . . 66

[7.7 Resource Limitation](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.7.1 Resource Configuration](#page-69-1) . . . . . . . . . . . . . . . . . . . . . 70 [7.7.2 Resource Monitoring](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . 72 [7.7.3 Application-level Resource configuration](#page-72-0) . . . . . . . . . . . 73 [7.7.3.1 CPU Usage](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . 73 [7.7.3.2 Core Affinity](#page-72-2) . . . . . . . . . . . . . . . . . . . . . . . 73 [7.7.3.3 Scheduling](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . 74 [7.7.3.4 Memory Budget and Monitoring](#page-74-0) . . . . . . . . . . . . 75

[7.8 Fault Tolerance](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [7.8.1 Introduction](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [7.8.2 Scope](#page-76-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [7.8.3 Threat Model](#page-76-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 77

[8 API specification](#page-78-0) 79

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

4 of 107

[8.1 Type Definitions](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.1.1 ExecutionState](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.1.2 ExecutionReturnType](#page-78-3) . . . . . . . . . . . . . . . . . . . . . . 79

[8.1.3 ActivationReturnType](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . 80 [8.1.4 ActivationTimeStampReturnType](#page-79-1) . . . . . . . . . . . . . . . . 80 [8.2 Class Definitions](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.2.1 ExecutionClient class](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . 81 [8.2.1.1 ExecutionClient::ExecutionClient](#page-80-2) . . . . . . . . . . . 81 [8.2.1.2 ExecutionClient::~ExecutionClient](#page-80-3) . . . . . . . . . . 81 [8.2.1.3 ExecutionClient::ReportExecutionState](#page-81-0) . . . . . . . . 82 [8.2.2 DeterministicClient class](#page-81-1) . . . . . . . . . . . . . . . . . . . . 82 [8.2.2.1 DeterministicClient::DeterministicClient](#page-81-2) . . . . . . . 82 [8.2.2.2 DeterministicClient::~DeterministicClient](#page-82-0) . . . . . . . 83 [8.2.2.3 DeterministicClient::WaitForNextActivation](#page-82-1) . . . . . . 83 [8.2.2.4 DeterministicClient::RunWorkerPool](#page-83-0) . . . . . . . . . 84 [8.2.2.5 DeterministicClient::GetRandom](#page-83-1) . . . . . . . . . . . 84 [8.2.2.6 DeterministicClient::GetActivationTime](#page-84-0) . . . . . . . . 85 [8.2.2.7 DeterministicClient::GetNextActivationTime](#page-85-0) . . . . . 86

[9 Service Interfaces](#page-86-0) 87

[A Mentioned Manifest Elements](#page-87-0) 88

[B Interfaces to other Functional Clusters \(informative\)](#page-93-0) 94

[C History of Constraints and Specification Items](#page-97-0) 98

[to AUTOSAR Release 17-10](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . 98 [C.1.1 Added Traceables in 17-10](#page-97-2) . . . . . . . . . . . . . . . . . . . 98 [C.1.2 Changed Traceables in 17-10](#page-98-0) . . . . . . . . . . . . . . . . . . 99 [C.1.3 Deleted Traceables in 17-10](#page-100-0) . . . . . . . . . . . . . . . . . . 101 [C.1.4 Added Constraints in 17-10](#page-100-1) . . . . . . . . . . . . . . . . . . . 101 [C.1.5 Changed Constraints in 17-10](#page-100-2) . . . . . . . . . . . . . . . . . 101 [C.1.6 Deleted Constraints in 17-10](#page-100-3) . . . . . . . . . . . . . . . . . . 101

[to AUTOSAR Release 18-03](#page-100-4) . . . . . . . . . . . . . . . . . . . . . . . . 101 [C.2.1 Added Traceables in 18-03](#page-100-5) . . . . . . . . . . . . . . . . . . . 101 [C.2.2 Changed Traceables in 18-03](#page-102-0) . . . . . . . . . . . . . . . . . . 103 [C.2.3 Deleted Traceables in 18-03](#page-103-0) . . . . . . . . . . . . . . . . . . 104 [C.2.4 Added Constraints in 18-03](#page-104-0) . . . . . . . . . . . . . . . . . . . 105 [C.2.5 Changed Constraints in 18-03](#page-104-1) . . . . . . . . . . . . . . . . . 105 [C.2.6 Deleted Constraints in 18-03](#page-104-2) . . . . . . . . . . . . . . . . . . 105

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[C.1 Constraint and Specification Item History of this document according](#page-97-1)

[C.2 Constraint and Specification Item History of this document according](#page-100-4)

— AUTOSAR CONFIDENTIAL —

5 of 107

[B.1 Overview](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [B.2 Interface Tables](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [B.2.1 State Transition Request](#page-94-1) . . . . . . . . . . . . . . . . . . . . 95 [B.2.2 Provide State Information](#page-95-0) . . . . . . . . . . . . . . . . . . . . 96 [B.2.3 Get Process States Information](#page-95-1) . . . . . . . . . . . . . . . . 96 [B.2.4 Enter Safe State Request](#page-96-0) . . . . . . . . . . . . . . . . . . . . 97 [B.2.5 Process Restart Request](#page-96-1) . . . . . . . . . . . . . . . . . . . . 97

[C.3 Constraint and Specification Item History of this document according](#page-104-3)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

6 of 107

[to AUTOSAR Release 18-10](#page-104-3) . . . . . . . . . . . . . . . . . . . . . . . . 105 [C.3.1 Added Traceables in 18-10](#page-104-4) . . . . . . . . . . . . . . . . . . . 105 [C.3.2 Changed Traceables in 18-10](#page-105-0) . . . . . . . . . . . . . . . . . . 106 [C.3.3 Deleted Traceables in 18-10](#page-106-0) . . . . . . . . . . . . . . . . . . 107 [C.3.4 Added Constraints in 18-10](#page-106-1) . . . . . . . . . . . . . . . . . . . 107 [C.3.5 Changed Constraints in 18-10](#page-106-2) . . . . . . . . . . . . . . . . . 107 [C.3.6 Deleted Constraints in 18-10](#page-106-3) . . . . . . . . . . . . . . . . . . 107

<span id="page-6-0"></span>**1 Introduction and functional overview**

tional cluster within the [Adaptive Platform Foundation](#page-9-0).

[System](#page-8-2) to perform run-time scheduling of [Applications](#page-9-1).

<span id="page-6-1"></span>**1.1 What is Execution Management?**

[AUTOSAR Adaptive Platform](#page-9-2) [Machines](#page-9-6).

[AUTOSAR Adaptive Platform](#page-9-2).

started.

7 of 107

This document is the software specification of the [Execution Management](#page-8-1) func-

[Execution Management](#page-8-1) is responsible for the management of all aspects of system execution including platform initialization and the startup / shutdown of [Appli](#page-9-1)[cations](#page-9-1). [Execution Management](#page-8-1) works with, and configures, the [Operating](#page-8-2)

Chapter [7](#page-18-0) describes how [Execution Management](#page-8-1) concepts are realized within the

Chapter [8](#page-78-0) documents the [Execution Management](#page-8-1) Application Programming Inter-

[Execution Management](#page-8-1) is the functional cluster within the [Adaptive Platform](#page-9-0) [Foundation](#page-9-0) that is responsible for platform initialization and the startup and shutdown of [Adaptive Applications](#page-9-3). It performs these tasks using information contained within one or more [Manifest](#page-9-4) files such as when and how [Executables](#page-9-5) should be

The [Execution Management](#page-8-1) functional cluster is part of the [AUTOSAR Adaptive](#page-9-2) [Platform](#page-9-2). However, the [AUTOSAR Adaptive Platform](#page-9-2) is usually not exclusively used within a single AUTOSAR System as the vehicle is also equipped with a number of ECUs developed on the *AUTOSAR Classic Platform*. The System design for the entire vehicle will therefore cover both *AUTOSAR Classic Platform* ECUs as well as

The set of programming interfaces to the [Adaptive Applications](#page-9-3) is called AUTOSAR Runtime for Adaptive (ARA). The interfaces that constitute ARA include those of [Execution Management](#page-8-1) specified in Chapter [8.](#page-78-0) Note that interfaces which are exclusively accessed within the [AUTOSAR Adaptive Platform](#page-9-2) are defined as inter-functional cluster (IFC) interfaces (see Appendix [B\)](#page-93-0), which are not part of ARA.

[Execution Management](#page-8-1), in common with other [Applications](#page-9-1) is assumed to be a process executed on a POSIX compliant operating system. [Execution Management](#page-8-1) is responsible for initiating execution of the processes in all the Functional Clusters, Adaptive AUTOSAR Services, and user-level [Applications](#page-9-1). The launching order is derived by [Execution Management](#page-8-1) according to the specification defined in this

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

document to ensure proper startup of the [AUTOSAR Adaptive Platform](#page-9-2).

<span id="page-6-2"></span>**1.2 Interaction with AUTOSAR Runtime for Adaptive**

face (*API*). Inter-functional cluster (IFC) interfaces are described in Appendix [B.](#page-93-0)

The Adaptive AUTOSAR Services are provided via mechanisms provided by the [Communication Management](#page-8-3) functional cluster [\[1\]](#page-10-2) of the [Adaptive Platform](#page-9-0) [Foundation](#page-9-0). In order to use the Adaptive AUTOSAR Services, the functional clusters in the [Adaptive Platform Foundation](#page-9-0) must be properly initialized beforehand. Please refer to the respective specifications regarding more information on [Communi-](#page-8-3)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[cation Management](#page-8-3).

8 of 107

A [Process](#page-8-4) is a loaded instance of an [Executable](#page-9-5) to be executed on a [Machine](#page-9-6). This document also uses the term process without emphasis to refer to the POSIX concept of a running pro-

A type of [Process](#page-8-4) that self initiate termination procedure, please note that for a standard [Process](#page-8-4) this procedure is initiated by

ured to define a sequence for starting and terminating them.

[tive Platform](#page-9-2) and the [Applications](#page-9-1).

are active on the platform at any given time.

control [Processes](#page-8-4) of user level [Applications](#page-9-1).

predefined states (Startup/Shutdown/Restart).

are reproducible, assuming a given initial internal state.

and for providing an interface to hardware resources.

by [Adaptive Applications](#page-9-3) running in the group.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

The element of the [AUTOSAR Adaptive Platform](#page-9-2) responsible for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-9-2)

The element of [AUTOSAR Adaptive Platform](#page-9-2) defining modes of operation. It allows flexible definition of functions which

A [Function Group](#page-8-5) is a set of coherent [Processes](#page-8-4), which need to be controlled consistently. Depending on the state of the [Function Group](#page-8-5), [Processes](#page-8-4) are started or terminated. [Processes](#page-8-4) can belong to more than one [Function Group](#page-8-5). "MachineState" is a [Function Group](#page-8-5) with a predefined name, which is mainly used to control [Machine](#page-9-6) lifecycle and [Processes](#page-8-4) of platform level [Applications](#page-9-1). Other [Function](#page-8-5) [Groups](#page-8-5) are sort of general purpose tools used (for example) to

The state of a [Function Group](#page-8-5) (except "MachineState"). It defines a set of active [Applications](#page-9-1) for any certain situation. The set of [Function Groups](#page-8-5) and their states is machine specific and is deployed as part of the [Machine Manifest](#page-8-6).

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

indicated by ' ' in the requirement text.

<span id="page-8-4"></span>Process

<span id="page-8-12"></span>Self-terminating Process

<span id="page-8-1"></span>Execution Management

<span id="page-8-7"></span>State Management

<span id="page-8-5"></span>Function Group

<span id="page-8-10"></span>Function Group State

9 of 107

**Term Description**

All technical terms used throughout this document – except the ones listed here – can

Certain requirements necessitate the specification of mandatory whitespace. This is

<span id="page-8-11"></span>[Execution Management](#page-8-1). Execution Dependency Dependencies between [Executable](#page-9-5) instances can be config-

<span id="page-8-9"></span>Machine State The state of [Function Group](#page-8-5) "MachineState" with some

Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

<span id="page-8-3"></span>Communication Management <sup>A</sup> [Functional Cluster](#page-9-7) within the [Adaptive Platform](#page-9-0)

<span id="page-8-8"></span>Execution Manifest [Manifest](#page-9-4) file to configure execution of an [Adaptive Appli-](#page-9-3)

<span id="page-8-2"></span>Operating System Software responsible for managing [Processes](#page-8-4) on a [Machine](#page-9-6)

<span id="page-8-13"></span>ResourceGroup Configuration element to enable restrictions on resources uses

— AUTOSAR CONFIDENTIAL —

a given deadline.

Full Determinism Combination of Time and Data Determinism.

<span id="page-8-6"></span>[cation](#page-9-3). Machine Manifest [Manifest](#page-9-4) file to configure a [Machine](#page-9-6).

[Foundation](#page-9-0)

be found in the official [\[2\]](#page-10-3) AUTOSAR Glossary or [\[3\]](#page-10-4) TPS Manifest Specification.

cess.

[Adaptive Application](#page-9-3) interface to [Execution Manage](#page-8-1)[ment](#page-8-1) to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers.

An execution platform supporting a continuous chain of trust from boot through to application supporting authentication (that all code executed is from the claimed source) and integrity validation (that prevents tampered code/data from being executed).

ExecutionClient [Adaptive Application](#page-9-3) interface to [Execution Manage-](#page-8-1)

<span id="page-9-15"></span>Platform Health Management <sup>A</sup> [Functional Cluster](#page-9-7) within the [Adaptive Platform](#page-9-0)

<span id="page-9-16"></span>Recovery Action Actions defined by the integrator to control [Adaptive Appli](#page-9-3)[cation](#page-9-3) error recovery.

<span id="page-9-11"></span>Service Instance Manifest [Manifest](#page-9-4) file to configure [Service](#page-9-8) usage of an [Adaptive](#page-9-3)

**Table 2.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[2\]](#page-10-3) AUTOSAR Glossary or [\[3\]](#page-10-4) TPS Manifest Specification – they are repeated here for

<span id="page-9-12"></span><span id="page-9-10"></span>**Table 2.2: Glossary-defined Technical Terms**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[ment](#page-8-1).

<span id="page-9-13"></span>Process State Lifecycle state of a [Process](#page-8-4)

[Foundation](#page-9-0)

[Application](#page-9-3).

<span id="page-9-17"></span>DeterministicClient

<span id="page-9-9"></span>Trusted Platform

tracing purposes.

10 of 107

**Term Description**

<span id="page-9-14"></span><span id="page-9-8"></span><span id="page-9-7"></span><span id="page-9-6"></span><span id="page-9-5"></span><span id="page-9-4"></span><span id="page-9-3"></span><span id="page-9-2"></span><span id="page-9-1"></span><span id="page-9-0"></span>Adaptive Application see [\[2\]](#page-10-3) AUTOSAR Glossary Application see [\[2\]](#page-10-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-10-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-10-3) AUTOSAR Glossary Adaptive Platform Services see [\[2\]](#page-10-3) AUTOSAR Glossary Manifest see [\[2\]](#page-10-3) AUTOSAR Glossary Executable see [\[2\]](#page-10-3) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-10-3) AUTOSAR Glossary Machine see [\[2\]](#page-10-3) AUTOSAR Glossary Service see [\[2\]](#page-10-3) AUTOSAR Glossary Service Interface see [\[2\]](#page-10-3) AUTOSAR Glossary Service Discovery see [\[2\]](#page-10-3) AUTOSAR Glossary

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-2"></span>[1] Specification of Communication Management

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-10-5"></span>[4] General Specification of Adaptive Platform

<span id="page-10-6"></span>[5] Requirements on Execution Management AUTOSAR\_RS\_ExecutionManagement

<span id="page-10-7"></span>[6] Specification of Operating System Interface AUTOSAR\_SWS\_OperatingSystemInterface

AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-10-11"></span>[10] Guidelines for using Adaptive Platform interfaces

(POSIX(R)) Base Specifications, Issue 7

AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-10-9"></span>[8] Specification of Platform Health Management for Adaptive Platform

<span id="page-10-12"></span>[11] Standard for Information Technology–Portable Operating System Interface

<span id="page-10-13"></span>[12] Algirdas Avizienis, Jean-Claude Laprie, Brian Randell, and Carl Landwehr, 'Basic Concepts and Taxonomy of Dependable and Secure Computing', IEEE Transactions on Dependable and Secure Computing, Vol. 1, No. 1, January-March 2004

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

AUTOSAR\_SWS\_CommunicationManagement

The main documents that serve as input for the specification of the [Execution Man-](#page-8-1)

<span id="page-10-1"></span>**3.1 Input Documents**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_General

<span id="page-10-8"></span>[7] Specification of Persistency

AUTOSAR\_SWS\_Persistency

<span id="page-10-10"></span>[9] Methodology for Adaptive Platform

AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-10-4"></span>[3] Specification of Manifest

[agement](#page-8-1) are:

<span id="page-10-3"></span>[2] Glossary

11 of 107

<span id="page-11-0"></span>**3.2 Related Standards and Norms**

12 of 107

AUTOSAR provides a general specification [\[4\]](#page-10-5) which is also applicable for [Execution](#page-8-1) [Management](#page-8-1). The specification SWS General shall be considered as additional and

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

required specification for implementation of [Execution Management](#page-8-1).

<span id="page-12-0"></span>**4 Constraints and assumptions**

The following functionality is not specified in this release:

leases of the [AUTOSAR Adaptive Platform](#page-9-2).

inclusion in a future release of this document.

<span id="page-12-2"></span>**4.2 Applicability to Car Domains**

No restrictions to applicability.

13 of 107

• Support of a [Trusted Platform](#page-9-9) ([\[RS\\_EM\\_00014\]](#page-16-0)).

[Platform](#page-9-2) will evolve in future releases.

This chapter lists known limitations of [Execution Management](#page-8-1) and their relation to this release of the [AUTOSAR Adaptive Platform](#page-9-2) with the intent to provide an indication how [Execution Management](#page-8-1) within the context of the [AUTOSAR Adaptive](#page-9-2)

The following functionality is mentioned within this document but is not fully specified

**Section [7.7](#page-69-0) Resource Limitation and Section [7.8](#page-76-0) Fault Tolerance** – these sec-

Section [6.1](#page-17-0) details requirements from [Execution Management](#page-8-1) Requirement Specification [\[5\]](#page-10-6) that are not elaborated within this specification. The presence of these requirements in this document ensures that the requirement tracing is complete and also provides an indication of how [Execution Management](#page-8-1) will evolve in future re-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

tions have been expanded in this release but are not complete. In particular the contents will be expanded with more properties and formal requirements in

<span id="page-12-1"></span>**4.1 Limitations**

in this release:

the next release.

<span id="page-13-0"></span>**5 Dependencies to other functional clusters**

[Execution Management](#page-8-1) is dependent on the Operating System Interface [\[6\]](#page-10-7). The OSI is used to control specific aspects of [Application](#page-9-1) execution, for example, to set

[Execution Management](#page-8-1) is dependent on the Persistency [\[7\]](#page-10-8) functional cluster. Per-

[Execution Management](#page-8-1) is dependent on the Platform Health Management [\[8\]](#page-10-9) functional cluster. The Platform Health Management Interfaces are used by [Execution](#page-8-1)

[Execution Management](#page-8-1) may dependent on the Operating System beyond the Operating System Interface [\[6\]](#page-10-7), e.g to control the core affinity of processes (refer [7.7.3.2\)](#page-72-2).

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-13-1"></span>**5.1 Platform Dependencies**

<span id="page-13-2"></span>**5.1.1 Operating System Interface**

<span id="page-13-3"></span>**5.1.2 Persistency**

scheduling parameters or to execute an [Application](#page-9-1).

<span id="page-13-4"></span>**5.1.3 Dependencies on Platform Health Management**

[Management](#page-8-1) for notifying a state change of a [Process](#page-8-4).

sistency is used to access persistent storage.

<span id="page-13-5"></span>**5.2 Other Dependencies**

14 of 107

[\[SWS\\_EM\\_02000\]](#page-78-4) [\[SWS\\_EM\\_02001\]](#page-80-4) [\[SWS\\_EM\\_02002\]](#page-81-3) [\[SWS\\_EM\\_02003\]](#page-81-4) [\[SWS\\_EM\\_02030\]](#page-80-5) [\[SWS\\_EM\\_02070\]](#page-79-2) [\[SWS\\_EM\\_02201\]](#page-79-3) [\[SWS\\_EM\\_02202\]](#page-79-4) [\[SWS\\_EM\\_02210\]](#page-81-5) [\[SWS\\_EM\\_02211\]](#page-82-2) [\[SWS\\_EM\\_02215\]](#page-82-3) [\[SWS\\_EM\\_02216\]](#page-83-2) [\[SWS\\_EM\\_02220\]](#page-83-3) [\[SWS\\_EM\\_02225\]](#page-84-1) [\[SWS\\_EM\\_02230\]](#page-84-2) [\[SWS\\_EM\\_02235\]](#page-85-1)

[\[SWS\\_EM\\_02000\]](#page-78-4) [\[SWS\\_EM\\_02070\]](#page-79-2) [\[SWS\\_EM\\_02201\]](#page-79-3) [\[SWS\\_EM\\_02202\]](#page-79-4)

[\[SWS\\_EM\\_02000\]](#page-78-4) [\[SWS\\_EM\\_02070\]](#page-79-2) [\[SWS\\_EM\\_02201\]](#page-79-3) [\[SWS\\_EM\\_02202\]](#page-79-4)

[\[SWS\\_EM\\_02070\]](#page-79-2) [\[SWS\\_EM\\_02201\]](#page-79-3) [\[SWS\\_EM\\_02202\]](#page-79-4) [\[SWS\\_EM\\_02210\]](#page-81-5)

[\[SWS\\_EM\\_02003\]](#page-81-4) [\[SWS\\_EM\\_02216\]](#page-83-2) [\[SWS\\_EM\\_02225\]](#page-84-1) [\[SWS\\_EM\\_02230\]](#page-84-2)

[\[SWS\\_EM\\_02225\]](#page-84-1) [\[SWS\\_EM\\_02230\]](#page-84-2)

[\[SWS\\_EM\\_02230\]](#page-84-2) [\[SWS\\_EM\\_02235\]](#page-85-1)

[\[SWS\\_EM\\_02201\]](#page-79-3) [\[SWS\\_EM\\_02202\]](#page-79-4) [\[SWS\\_EM\\_02216\]](#page-83-2) [\[SWS\\_EM\\_02225\]](#page-84-1) [\[SWS\\_EM\\_02230\]](#page-84-2) [\[SWS\\_EM\\_02235\]](#page-85-1)

[\[SWS\\_EM\\_02000\]](#page-78-4) [\[SWS\\_EM\\_02003\]](#page-81-4) [\[SWS\\_EM\\_02070\]](#page-79-2) [\[SWS\\_EM\\_02201\]](#page-79-3) [\[SWS\\_EM\\_02202\]](#page-79-4) [\[SWS\\_EM\\_02216\]](#page-83-2) [\[SWS\\_EM\\_02230\]](#page-84-2) [\[SWS\\_EM\\_02235\]](#page-85-1)

[\[SWS\\_EM\\_02220\]](#page-83-3) [\[SWS\\_EM\\_02225\]](#page-84-1) [\[SWS\\_EM\\_02230\]](#page-84-2) [\[SWS\\_EM\\_02235\]](#page-85-1)

[\[SWS\\_EM\\_02220\]](#page-83-3) [\[SWS\\_EM\\_02225\]](#page-84-1) [\[SWS\\_EM\\_02230\]](#page-84-2) [\[SWS\\_EM\\_02235\]](#page-85-1)

[\[SWS\\_EM\\_02000\]](#page-78-4) [\[SWS\\_EM\\_02070\]](#page-79-2) [\[SWS\\_EM\\_02201\]](#page-79-3) [\[SWS\\_EM\\_02202\]](#page-79-4)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02235\]](#page-85-1)

[\[SWS\\_EM\\_02235\]](#page-85-1)

<span id="page-14-0"></span>**6 Requirements tracing**

<span id="page-14-3"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive

<span id="page-14-4"></span>**[RS\_AP\_00113]** API specification shall comply

<span id="page-14-5"></span>**[RS\_AP\_00114]** C++ interface shall be

<span id="page-14-10"></span>**[RS\_AP\_00119]** Return values / application errors.

<span id="page-14-8"></span>**[RS\_AP\_00125]** Enumerator and constant names.

<span id="page-14-9"></span>**[RS\_AP\_00129]** Public types defined by

15 of 107

The following tables reference the requirements specified in [\[5\]](#page-10-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Adaptive applications.

Platform shall support source code portability for AUTOSAR

with selected coding guidelines.

<span id="page-14-6"></span>**[RS\_AP\_00116]** Header file name. [\[SWS\\_EM\\_02000\]](#page-78-4) [\[SWS\\_EM\\_02001\]](#page-80-4)

<span id="page-14-14"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_EM\\_02216\]](#page-83-2) [\[SWS\\_EM\\_02220\]](#page-83-3)

<span id="page-14-11"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_EM\\_02003\]](#page-81-4) [\[SWS\\_EM\\_02220\]](#page-83-3)

<span id="page-14-7"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_EM\\_02000\]](#page-78-4) [\[SWS\\_EM\\_02070\]](#page-79-2)

<span id="page-14-12"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_EM\\_02003\]](#page-81-4) [\[SWS\\_EM\\_02216\]](#page-83-2)

<span id="page-14-13"></span>**[RS\_AP\_00128]** Use of exceptions in API. [\[SWS\\_EM\\_02003\]](#page-81-4) [\[SWS\\_EM\\_02216\]](#page-83-2)

— AUTOSAR CONFIDENTIAL —

compatible with C++11.

<span id="page-14-1"></span>**[RS\_AP\_00115]** Namespaces. [\[SWS\\_EM\\_NA\]](#page-17-1)

<span id="page-14-2"></span>**[RS\_AP\_00124]** Variable names. [\[SWS\\_EM\\_NA\]](#page-17-1)

functional clusters shall be

implementation without dynamic

designed to allow

memory allocation.

[\[SWS\\_EM\\_02246\]](#page-30-1) [\[SWS\\_EM\\_02247\]](#page-30-2) [\[SWS\\_EM\\_02248\]](#page-30-3) [\[SWS\\_EM\\_02249\]](#page-30-4)

[\[SWS\\_EM\\_01000\]](#page-31-1) [\[SWS\\_EM\\_01001\]](#page-34-0) [\[SWS\\_EM\\_01002\]](#page-26-1) [\[SWS\\_EM\\_01003\]](#page-26-2) [\[SWS\\_EM\\_01004\]](#page-26-3) [\[SWS\\_EM\\_01005\]](#page-26-4) [\[SWS\\_EM\\_01006\]](#page-27-2) [\[SWS\\_EM\\_01012\]](#page-29-1) [\[SWS\\_EM\\_01013\]](#page-42-0) [\[SWS\\_EM\\_01014\]](#page-73-1) [\[SWS\\_EM\\_01015\]](#page-73-2) [\[SWS\\_EM\\_01016\]](#page-52-6) [\[SWS\\_EM\\_01018\]](#page-52-7) [\[SWS\\_EM\\_01023\]](#page-38-1) [\[SWS\\_EM\\_01024\]](#page-39-1) [\[SWS\\_EM\\_01025\]](#page-40-2) [\[SWS\\_EM\\_01026\]](#page-44-1) [\[SWS\\_EM\\_01028\]](#page-49-1) [\[SWS\\_EM\\_01030\]](#page-24-1) [\[SWS\\_EM\\_01032\]](#page-36-3) [\[SWS\\_EM\\_01033\]](#page-42-1) [\[SWS\\_EM\\_01034\]](#page-45-0) [\[SWS\\_EM\\_01035\]](#page-40-3) [\[SWS\\_EM\\_01036\]](#page-39-2) [\[SWS\\_EM\\_01041\]](#page-73-3) [\[SWS\\_EM\\_01042\]](#page-73-4) [\[SWS\\_EM\\_01043\]](#page-73-5) [\[SWS\\_EM\\_01050\]](#page-28-0) [\[SWS\\_EM\\_01051\]](#page-28-1) [\[SWS\\_EM\\_01053\]](#page-25-2) [\[SWS\\_EM\\_01055\]](#page-25-3) [\[SWS\\_EM\\_01060\]](#page-46-0) [\[SWS\\_EM\\_01061\]](#page-52-8) [\[SWS\\_EM\\_01062\]](#page-52-9) [\[SWS\\_EM\\_01063\]](#page-52-10) [\[SWS\\_EM\\_01064\]](#page-52-11) [\[SWS\\_EM\\_01065\]](#page-47-0) [\[SWS\\_EM\\_01066\]](#page-47-1) [\[SWS\\_EM\\_01067\]](#page-49-2) [\[SWS\\_EM\\_01068\]](#page-49-3) [\[SWS\\_EM\\_01070\]](#page-25-4) [\[SWS\\_EM\\_01071\]](#page-25-5) [\[SWS\\_EM\\_01072\]](#page-29-2) [\[SWS\\_EM\\_01073\]](#page-29-3) [\[SWS\\_EM\\_01074\]](#page-29-4) [\[SWS\\_EM\\_01075\]](#page-29-5) [\[SWS\\_EM\\_01076\]](#page-30-5) [\[SWS\\_EM\\_01077\]](#page-30-6) [\[SWS\\_EM\\_01107\]](#page-42-2) [\[SWS\\_EM\\_01109\]](#page-42-3) [\[SWS\\_EM\\_01110\]](#page-42-4) [\[SWS\\_EM\\_01301\]](#page-60-1) [\[SWS\\_EM\\_01302\]](#page-60-2) [\[SWS\\_EM\\_01303\]](#page-61-0) [\[SWS\\_EM\\_01304\]](#page-61-1) [\[SWS\\_EM\\_01305\]](#page-62-1) [\[SWS\\_EM\\_01306\]](#page-62-2) [\[SWS\\_EM\\_01308\]](#page-64-2) [\[SWS\\_EM\\_01310\]](#page-64-3) [\[SWS\\_EM\\_01311\]](#page-65-1) [\[SWS\\_EM\\_01312\]](#page-65-2) [\[SWS\\_EM\\_01313\]](#page-65-3) [\[SWS\\_EM\\_01351\]](#page-61-2) [\[SWS\\_EM\\_01352\]](#page-61-3) [\[SWS\\_EM\\_01353\]](#page-62-3) [\[SWS\\_EM\\_01400\]](#page-34-1) [\[SWS\\_EM\\_02000\]](#page-78-4) [\[SWS\\_EM\\_02001\]](#page-80-4) [\[SWS\\_EM\\_02002\]](#page-81-3) [\[SWS\\_EM\\_02003\]](#page-81-4) [\[SWS\\_EM\\_02030\]](#page-80-5) [\[SWS\\_EM\\_02044\]](#page-49-4) [\[SWS\\_EM\\_02049\]](#page-49-5) [\[SWS\\_EM\\_02050\]](#page-49-6) [\[SWS\\_EM\\_02056\]](#page-45-1) [\[SWS\\_EM\\_02057\]](#page-45-2) [\[SWS\\_EM\\_02058\]](#page-45-3) [\[SWS\\_EM\\_02070\]](#page-79-2) [\[SWS\\_EM\\_02076\]](#page-52-12) [\[SWS\\_EM\\_02077\]](#page-52-13) [\[SWS\\_EM\\_02102\]](#page-71-1) [\[SWS\\_EM\\_02103\]](#page-71-2) [\[SWS\\_EM\\_02104\]](#page-72-3) [\[SWS\\_EM\\_02106\]](#page-74-1) [\[SWS\\_EM\\_02107\]](#page-74-2) [\[SWS\\_EM\\_02108\]](#page-75-0) [\[SWS\\_EM\\_02109\]](#page-75-1) [\[SWS\\_EM\\_02201\]](#page-79-3) [\[SWS\\_EM\\_02202\]](#page-79-4) [\[SWS\\_EM\\_02210\]](#page-81-5) [\[SWS\\_EM\\_02211\]](#page-82-2) [\[SWS\\_EM\\_02215\]](#page-82-3) [\[SWS\\_EM\\_02216\]](#page-83-2) [\[SWS\\_EM\\_02220\]](#page-83-3) [\[SWS\\_EM\\_02225\]](#page-84-1) [\[SWS\\_EM\\_02230\]](#page-84-2)

**Requirement Description Satisfied by**

shall represent a rich and modern programming

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-15-1"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

<span id="page-15-0"></span>**[RS\_AP\_00131]** Use of verbal forms to express

16 of 107

environment.

requirement levels.

[\[SWS\\_EM\\_02235\]](#page-85-1) [\[SWS\\_EM\\_02241\]](#page-38-2) [\[SWS\\_EM\\_02242\]](#page-38-3) [\[SWS\\_EM\\_02243\]](#page-26-5) [\[SWS\\_EM\\_02244\]](#page-26-6) [\[SWS\\_EM\\_02245\]](#page-48-0) [\[SWS\\_EM\\_02246\]](#page-30-1) [\[SWS\\_EM\\_02247\]](#page-30-2) [\[SWS\\_EM\\_02248\]](#page-30-3) [\[SWS\\_EM\\_02249\]](#page-30-4)

[\[SWS\\_EM\\_02002\]](#page-81-3) [\[SWS\\_EM\\_02215\]](#page-82-3)

[\[SWS\\_EM\\_01014\]](#page-73-1) [\[SWS\\_EM\\_01015\]](#page-73-2) [\[SWS\\_EM\\_01041\]](#page-73-3) [\[SWS\\_EM\\_01042\]](#page-73-4)

[\[SWS\\_EM\\_02102\]](#page-71-1) [\[SWS\\_EM\\_02103\]](#page-71-2) [\[SWS\\_EM\\_02106\]](#page-74-1) [\[SWS\\_EM\\_02107\]](#page-74-2) [\[SWS\\_EM\\_02108\]](#page-75-0) [\[SWS\\_EM\\_02109\]](#page-75-1)

[\[SWS\\_EM\\_01030\]](#page-24-1) [\[SWS\\_EM\\_01033\]](#page-42-1)

[\[SWS\\_EM\\_01012\]](#page-29-1) [\[SWS\\_EM\\_01072\]](#page-29-2) [\[SWS\\_EM\\_01073\]](#page-29-3) [\[SWS\\_EM\\_01074\]](#page-29-4) [\[SWS\\_EM\\_01075\]](#page-29-5) [\[SWS\\_EM\\_01076\]](#page-30-5) [\[SWS\\_EM\\_01077\]](#page-30-6) [\[SWS\\_EM\\_02246\]](#page-30-1) [\[SWS\\_EM\\_02247\]](#page-30-2) [\[SWS\\_EM\\_02248\]](#page-30-3)

[\[SWS\\_EM\\_01016\]](#page-52-6) [\[SWS\\_EM\\_01018\]](#page-52-7) [\[SWS\\_EM\\_01061\]](#page-52-8) [\[SWS\\_EM\\_01062\]](#page-52-9) [\[SWS\\_EM\\_01063\]](#page-52-10) [\[SWS\\_EM\\_01064\]](#page-52-11) [\[SWS\\_EM\\_02076\]](#page-52-12) [\[SWS\\_EM\\_02077\]](#page-52-13)

[\[SWS\\_EM\\_01301\]](#page-60-1) [\[SWS\\_EM\\_01302\]](#page-60-2) [\[SWS\\_EM\\_01303\]](#page-61-0) [\[SWS\\_EM\\_01304\]](#page-61-1) [\[SWS\\_EM\\_01351\]](#page-61-2) [\[SWS\\_EM\\_01352\]](#page-61-3) [\[SWS\\_EM\\_01353\]](#page-62-3) [\[SWS\\_EM\\_02201\]](#page-79-3) [\[SWS\\_EM\\_02210\]](#page-81-5) [\[SWS\\_EM\\_02211\]](#page-82-2) [\[SWS\\_EM\\_02215\]](#page-82-3) [\[SWS\\_EM\\_02216\]](#page-83-2)

[\[SWS\\_EM\\_01043\]](#page-73-5)

[\[SWS\\_EM\\_02104\]](#page-72-3)

[\[SWS\\_EM\\_02249\]](#page-30-4)

[\[SWS\\_EM\\_01005\]](#page-26-4)

[\[SWS\\_EM\\_NA\]](#page-17-1)

[\[SWS\\_EM\\_NA\]](#page-17-1)

[\[SWS\\_EM\\_NA\]](#page-17-1)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Requirement Description Satisfied by**

<span id="page-16-3"></span>**[RS\_AP\_00132]** Usage of noexcept keyword. [\[SWS\\_EM\\_NA\]](#page-17-1)

set-up one process for the execution of each [Process](#page-8-4) .

support the configuration of OS resource budgets for [Process](#page-8-4) and groups of [Processes](#page-8-4) .

specified set of processor cores.

tagged with noexcept.

support the binding of Executable threads to a

shall start [Processes](#page-8-4) .

support multiple instances of

support self-initiated graceful shutdown of [Processes](#page-8-4) .

support configurable recovery

support a Trusted Platform.

provide APIs to the [Process](#page-8-4) for configuring external trigger conditions for its activities.

provide APIs to the [Process](#page-8-4) for configuring cyclic triggering of its

— AUTOSAR CONFIDENTIAL —

perform [Machine](#page-9-6) -wide coordination of [Processes](#page-8-4) .

<span id="page-16-12"></span>**[RS\_AP\_00134]** Library destructors shall be

<span id="page-16-9"></span>**[RS\_EM\_00002]** [Execution Management](#page-8-1) shall

<span id="page-16-10"></span>**[RS\_EM\_00005]** [Execution Management](#page-8-1) shall

<span id="page-16-11"></span>**[RS\_EM\_00008]** [Execution Management](#page-8-1) shall

<span id="page-16-4"></span>**[RS\_EM\_00009]** Only [Execution Management](#page-8-1)

<span id="page-16-6"></span>**[RS\_EM\_00010]** [Execution Management](#page-8-1) shall

<span id="page-16-5"></span>**[RS\_EM\_00011]** [Execution Management](#page-8-1) shall

<span id="page-16-7"></span>**[RS\_EM\_00013]** [Execution Management](#page-8-1) shall

actions.

<span id="page-16-0"></span>**[RS\_EM\_00014]** [Execution Management](#page-8-1) shall

<span id="page-16-1"></span>**[RS\_EM\_00050]** [Execution Management](#page-8-1) shall

<span id="page-16-2"></span>**[RS\_EM\_00051]** [Execution Management](#page-8-1) shall

<span id="page-16-8"></span>**[RS\_EM\_00052]** [Execution Management](#page-8-1) shall

activities.

17 of 107

[Executables](#page-9-5) .

[\[SWS\\_EM\\_01305\]](#page-62-1) [\[SWS\\_EM\\_01306\]](#page-62-2) [\[SWS\\_EM\\_01308\]](#page-64-2) [\[SWS\\_EM\\_01310\]](#page-64-3) [\[SWS\\_EM\\_01311\]](#page-65-1) [\[SWS\\_EM\\_01312\]](#page-65-2) [\[SWS\\_EM\\_01313\]](#page-65-3) [\[SWS\\_EM\\_02202\]](#page-79-4) [\[SWS\\_EM\\_02210\]](#page-81-5) [\[SWS\\_EM\\_02211\]](#page-82-2) [\[SWS\\_EM\\_02215\]](#page-82-3) [\[SWS\\_EM\\_02220\]](#page-83-3) [\[SWS\\_EM\\_02225\]](#page-84-1) [\[SWS\\_EM\\_02230\]](#page-84-2)

[\[SWS\\_EM\\_01000\]](#page-31-1) [\[SWS\\_EM\\_01001\]](#page-34-0) [\[SWS\\_EM\\_01050\]](#page-28-0) [\[SWS\\_EM\\_01051\]](#page-28-1)

[\[SWS\\_EM\\_01013\]](#page-42-0) [\[SWS\\_EM\\_01023\]](#page-38-1) [\[SWS\\_EM\\_01024\]](#page-39-1) [\[SWS\\_EM\\_01025\]](#page-40-2) [\[SWS\\_EM\\_01026\]](#page-44-1) [\[SWS\\_EM\\_01028\]](#page-49-1) [\[SWS\\_EM\\_01032\]](#page-36-3) [\[SWS\\_EM\\_01033\]](#page-42-1) [\[SWS\\_EM\\_01034\]](#page-45-0) [\[SWS\\_EM\\_01035\]](#page-40-3) [\[SWS\\_EM\\_01036\]](#page-39-2) [\[SWS\\_EM\\_01060\]](#page-46-0) [\[SWS\\_EM\\_01065\]](#page-47-0) [\[SWS\\_EM\\_01066\]](#page-47-1) [\[SWS\\_EM\\_01067\]](#page-49-2) [\[SWS\\_EM\\_01068\]](#page-49-3) [\[SWS\\_EM\\_01107\]](#page-42-2) [\[SWS\\_EM\\_01109\]](#page-42-3) [\[SWS\\_EM\\_01110\]](#page-42-4) [\[SWS\\_EM\\_02044\]](#page-49-4) [\[SWS\\_EM\\_02049\]](#page-49-5) [\[SWS\\_EM\\_02050\]](#page-49-6) [\[SWS\\_EM\\_02056\]](#page-45-1) [\[SWS\\_EM\\_02057\]](#page-45-2) [\[SWS\\_EM\\_02058\]](#page-45-3) [\[SWS\\_EM\\_02070\]](#page-79-2) [\[SWS\\_EM\\_02241\]](#page-38-2) [\[SWS\\_EM\\_02242\]](#page-38-3)

[\[SWS\\_EM\\_01002\]](#page-26-1) [\[SWS\\_EM\\_01003\]](#page-26-2) [\[SWS\\_EM\\_01004\]](#page-26-3) [\[SWS\\_EM\\_01005\]](#page-26-4) [\[SWS\\_EM\\_01006\]](#page-27-2) [\[SWS\\_EM\\_01053\]](#page-25-2) [\[SWS\\_EM\\_01055\]](#page-25-3) [\[SWS\\_EM\\_01070\]](#page-25-4) [\[SWS\\_EM\\_01071\]](#page-25-5) [\[SWS\\_EM\\_02000\]](#page-78-4) [\[SWS\\_EM\\_02001\]](#page-80-4) [\[SWS\\_EM\\_02002\]](#page-81-3) [\[SWS\\_EM\\_02003\]](#page-81-4) [\[SWS\\_EM\\_02030\]](#page-80-5) [\[SWS\\_EM\\_02243\]](#page-26-5) [\[SWS\\_EM\\_02244\]](#page-26-6)

[\[SWS\\_EM\\_02235\]](#page-85-1)

[\[SWS\\_EM\\_01400\]](#page-34-1)

[\[SWS\\_EM\\_02245\]](#page-48-0)

[\[SWS\\_EM\\_NA\]](#page-17-1)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Requirement Description Satisfied by**

provide APIs to the [Process](#page-8-4) to support deterministic redundant execution of [Processes](#page-8-4) .

support the ordered startup and shutdown of [Processes](#page-8-4) .

support [State Management](#page-8-7)

<span id="page-17-7"></span>**[RS\_EM\_00053]** [Execution Management](#page-8-1) shall

<span id="page-17-5"></span>**[RS\_EM\_00100]** [Execution Management](#page-8-1) shall

<span id="page-17-6"></span>**[RS\_EM\_00101]** [Execution Management](#page-8-1) shall

<span id="page-17-4"></span>**[RS\_EM\_00103]** [Execution Management](#page-8-1) shall

<span id="page-17-2"></span>**[RS\_EM\_00111]** [Execution Management](#page-8-1) shall

runtime.

<span id="page-17-0"></span>**6.1 Not applicable requirements**

18 of 107

assist identification of

[Processes](#page-8-4) during [Machine](#page-9-6)

<span id="page-17-3"></span>**[RS\_EM\_NA]** [\[SWS\\_EM\\_NA\]](#page-17-1)

<span id="page-17-1"></span>**[SWS\_EM\_NA]** d These requirements are not applicable as they are not within the scope of this release. c*[\(RS\\_EM\\_00014,](#page-16-0) [RS\\_EM\\_00050,](#page-16-1) [RS\\_EM\\_00051,](#page-16-2)*

— AUTOSAR CONFIDENTIAL —

*[RS\\_AP\\_00115,](#page-14-1) [RS\\_AP\\_00124,](#page-14-2) [RS\\_AP\\_00132,](#page-16-3) [RS\\_EM\\_00111,](#page-17-2) [RS\\_EM\\_NA\)](#page-17-3)*

management.

support [Process](#page-8-4) lifecycle

functionality.

<span id="page-18-0"></span>**7 Functional specification**

including the start of [Applications](#page-9-1).

will always produce the same output.

realized within [Execution Management](#page-8-1).

transitions and startup / shutdown sequences.

[Applications](#page-9-1).

[Process](#page-8-4).

management.

[tion](#page-9-1).

19 of 107

during integration.

<span id="page-18-1"></span>**7.1 Technical Overview**

[Executable](#page-9-5), and [Process](#page-8-4).

[Execution Management](#page-8-1) is a functional cluster contained in the [Adaptive Plat](#page-9-0)[form Foundation](#page-9-0). [Execution Management](#page-8-1) is responsible for all aspects of system execution management including platform initialization and startup / shutdown of

[Execution Management](#page-8-1) works in conjunction with the Operating System. In particular, [Execution Management](#page-8-1) is responsible for configuring the Operating System to

• Section [7.1](#page-18-1) presents an introduction to key terms within [Execution Manage](#page-8-1)[ment](#page-8-1) focusing on the relationship between [Application](#page-9-1), [Executable](#page-9-5), and

• Section [7.2](#page-24-0) covers the core [Execution Management](#page-8-1) run-time responsibilities

• Section [7.3](#page-25-0) describes the lifecycle of [Applications](#page-9-1) including [Process](#page-8-4) state

• Section [7.4](#page-36-0) covers several topics related to State Management within [Execu](#page-8-1)[tion Management](#page-8-1) including execution, [Machine](#page-9-6) and [Function Group](#page-8-5) state

• Section [7.5](#page-51-0) describes how [Application](#page-9-1) error recovery actions are specified

• Section [7.6](#page-54-0) documents support provided by [Execution Management](#page-8-1) *Deterministic* execution such that given the same input and internal state, a calculation

• Section [7.7](#page-69-0) describes how [Execution Management](#page-8-1) supports resource management including the limitation of usage of CPU and memory by an [Applica-](#page-9-1)

• Section [7.8](#page-76-0) provides an introduction to Fault Tolerance strategies in general. This section will be expanded in a future release to describe how such strategies are

This chapter presents a short summary of the relationship between [Application](#page-9-1),

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

perform run-time scheduling and resource monitoring of [Applications](#page-9-1).

This chapter describes the functional behavior of [Execution Management](#page-8-1).

Before discussing the concepts of [Application](#page-9-1), [Executable](#page-9-5), and [Process](#page-8-4) it is useful to present an overview of the terms so that the more detailed dicussions have

**Application** – An implementation that resolves a set of coherent functional require-

**Executable** – Part of an [Application](#page-9-1). It consists of executable code (with exactly

**Process** – A [Process](#page-8-4) represents a started instance of an [Executable](#page-9-5). At run-time [Execution Management](#page-8-1) implements a [Process](#page-8-4) using an OS process.

**Execution Manifest** – An [Execution Manifest](#page-8-8) is created at integration time and

**Machine Manifest** – The [Machine Manifest](#page-8-6) holds all configuration information

[Applications](#page-9-1) are developed to resolve a set of coherent functional requirements. An [Application](#page-9-1) consists of executable software units, additional execution related items (e.g. data or parameter files), and descriptive information used for integration and execution (e.g. a formal model description based on the AUTOSAR meta model,

[Applications](#page-9-1) can be located on user level above the middleware or can implement functional clusters of the [AUTOSAR Adaptive Platform](#page-9-2) (located on the level of the

In general, an [Application](#page-9-1), whether user-level or platform-level, is treated the same by [Execution Management](#page-8-1) and can use all mechanisms and APIs provided by the Operating System and other functional clusters of the [AUTOSAR Adaptive Plat](#page-9-2)[form](#page-9-2). However in doing so it potentially restricts its portability to other implementations

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

which cannot be assigned to a specific [Executable](#page-9-5) or [Process](#page-8-4).

deployed onto a [Machine](#page-9-6) together with the [Executable](#page-9-5) to which it is attached. It supports the integration of the [Executable](#page-9-5) code and describes the configuration properties (startup parameters, resource group assignment etc.) of each

of delivery for [Machine](#page-9-6) specific configuration and integration.

of which can be deployed to different [Machines](#page-9-6).

[Process](#page-8-4), i.e. started instance of that [Executable](#page-9-5).

ments and is the result of functional development. An [Application](#page-9-1) is the unit

one entry point) created at integation time that can be deployed and installed on a [Machine](#page-9-6). An [Application](#page-9-1) may consist of one or more [Executables](#page-9-5), each

<span id="page-19-0"></span>**7.1.1 Terms**

the required context.

<span id="page-19-1"></span>**7.1.2 Application**

test cases, etc.).

20 of 107

middleware), see [TPS\_MANI\_01009] in [\[3\]](#page-10-4).

of the [AUTOSAR Adaptive Platforms](#page-9-2).

An [Adaptive Application](#page-9-3) is a specific type of [Application](#page-9-1). The implementation of an [Adaptive Application](#page-9-3) fully complies with the AUTOSAR specification, i.e. it is restricted to the use of APIs standardized by AUTOSAR and needs to follow specific coding guidelines to allow reallocation between different implementations of

[Adaptive Applications](#page-9-3) are always located above the middleware. To allow portability and reuse, user level [Applications](#page-9-1) should be [Adaptive Applications](#page-9-3)

> fully AUTOSAR compliant

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Adaptive Application

<span id="page-20-0"></span>**7.1.3 Adaptive Application**

whenever technically possible.

platform/ machine

typical functional cluster Application

<span id="page-20-1"></span>**7.1.4 Executable**

21 of 107

user level

non portable, e.g. hardware-dependent user Application

the [AUTOSAR Adaptive Platform](#page-9-2).

Figure [7.1](#page-20-2) shows the different types of Applications.

OS/hardware specific implementation

[Applications](#page-9-3) need to be agreed on beforehand. For details see [\[9\]](#page-10-10).

**Process Step Software Meta Information**

mented in one or more [Executables](#page-9-5) [TPS\_MANI\_01008].

The lifecycle of [Executables](#page-9-5) usually consists of:

<span id="page-20-2"></span>**Figure 7.1: Types of Applications**

An [Adaptive Application](#page-9-3) is the result of functional development and is the unit of delivery for [Machine](#page-9-6) specific configuration and integration. Some contracts (e.g. concerning used libraries) and [Service Interfaces](#page-9-10) to interact with other [Adaptive](#page-9-3)

An [Executable](#page-9-5) is a software unit which is part of an [Application](#page-9-1). It has exactly one entry point (main function) [SWS\_OSI\_01300]. An [Application](#page-9-1) can be imple-

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 18-10

portable Adaptive Application

reusable platform Application

[Execution Manifest](#page-8-8), see [7.1.6](#page-22-1) and [\[3\]](#page-10-4), and [Service Instance](#page-9-11) [Manifest](#page-9-11) (not used by Execution

Processed Manifests, stored in a platform-specific format which is efficiently readable at [Machine](#page-9-6) startup.

The Execution Management uses contents of the Processed Manifests to start up and configure each [Pro-](#page-8-4)

Software Package

Execution Manifest

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Update and Configuration Management deployment, authentication, installation

Service Instance Manifest

> offboard machine

Management).

[cess](#page-8-4) individually.

installed executable

executable

data base

application manifest processed manifests

Development and Integration

Deployment and Removal

safety [Machine](#page-9-6).

functional cluster

function cluster

API

API

API

other functional clusters

22 of 107

Linked, configured and calibrated binary for deployment onto the target [Machine](#page-9-6). The binary might contain code which was generated at integra-

Binary installed on the target [Ma](#page-9-6)[chine](#page-9-6). Previous version (if any) re-

**Table 7.1: [Executable](#page-9-5) Lifecycle**

[Executables](#page-9-5) which belong to the same [Adaptive Application](#page-9-3) might need to be deployed to different [Machines](#page-9-6), e.g. to one high performance [Machine](#page-9-6) and one high

Figure [7.2](#page-21-0) shows the lifecycle of an [Executable](#page-9-5) from deployment to execution.

design, development, integration

(binary) Machine

Execution Management startup, configure OS, shutdown, …

**Figure 7.2: Executable Lifecycle from deployment to execution**

— AUTOSAR CONFIDENTIAL —

API

tion time.

moved.

binary.

application process

Manifest

process (loaded executable instance)

<span id="page-21-0"></span>OS

API

Execution [Process](#page-8-4) started as instance of the

A [Process](#page-8-4) is a started instance of an [Executable](#page-9-5). On the [AUTOSAR Adaptive](#page-9-2) [Platform](#page-9-2), a [Process](#page-8-4) technically is a POSIX process. For details on how [Execu-](#page-8-1)

[Execution Management](#page-8-1) treats all [Executables](#page-9-5) and the derived [Processes](#page-8-4) the

**Remark:** In this release of this document it is mostly assumed that [Processes](#page-8-4) are self-contained, i.e. that they take care of controlling thread creation and scheduling by calling APIs of the Operating System Interface from within the code. [Execution](#page-8-1) [Management](#page-8-1) only starts and terminates the [Processes](#page-8-4) and while the [Processes](#page-8-4) are running, [Execution Management](#page-8-1) only interacts with the [Processes](#page-8-4) by providing [State Management](#page-8-7) mechanisms (see [7.4\)](#page-36-0) or APIs to support Deterministic

An [Execution Manifest](#page-8-8) is created together with a [Service Instance Mani](#page-9-11)[fest](#page-9-11) (not used by Execution Management) at design time and deployed onto a [Ma-](#page-9-6)

The [Execution Manifest](#page-8-8) specifies the deployment related information of an [Ex](#page-88-0)[ecutable](#page-88-0) and describes in a standardized way the machine-specific configuration of [Process](#page-8-4) properties (startup parameters, resource group assignment, scheduling pri-

The [Execution Manifest](#page-8-8) is bundled with the actual executable code in order to

Each instance of an [Executable](#page-9-5) binary, i.e. each started [Process](#page-8-4), is individually configurable, with the option to use a different configuration set per [Machine](#page-8-9) [State](#page-8-9) or per [Function Group State](#page-8-10) (see Section [7.4](#page-36-0) and [TPS\_MANI\_01012], [TPS\_MANI\_01013], [TPS\_MANI\_01014], [TPS\_MANI\_01015], [TPS\_MANI\_01059],

To perform its necessary actions, [Execution Management](#page-8-1) imposes a number of

For more information regarding the [Execution Manifest](#page-8-8) specification please see

The [Machine Manifest](#page-8-6) is also created at integration time for a specific [Machine](#page-9-6) and is deployed like [Execution Manifests](#page-8-8) whenever its contents change. The

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[tion Management](#page-8-1) starts and stops [Processes](#page-8-4) see [7.3.](#page-25-0)

same way, independent of [Application](#page-9-1) boundaries.

[chine](#page-9-6) together with the [Executable](#page-9-5) it is attached to.

[TPS\_MANI\_01017] and [TPS\_MANI\_01041]).

support the deployment of the executable code onto the [Machine](#page-9-6).

requirements on the content of the [Execution Manifest](#page-8-8).

<span id="page-22-0"></span>**7.1.5 Process**

Execution (see [7.6.3\)](#page-59-0).

orities etc.).

[\[3\]](#page-10-4).

23 of 107

<span id="page-22-2"></span>**7.1.7 Machine Manifest**

<span id="page-22-1"></span>**7.1.6 Execution Manifest**

[Machine Manifest](#page-8-6) holds all configuration information which cannot be assigned to a specific [Executable](#page-9-5) or its instances (the [Processes](#page-8-4)), i.e. which is not already

The contents of a [Machine Manifest](#page-8-6) includes the configuration of [Machine](#page-9-6) properties and features (resources, safety, security, etc.), e.g. configured [Machine States](#page-8-9) and [Function Group States](#page-8-10), resource groups, access right groups, scheduler configuration, SOME/IP configuration, memory segmentation. For details see [\[3\]](#page-10-4).

The [Execution Manifests](#page-8-8) and the [Machine Manifest](#page-8-6) can be transformed from the original standardized ARXML into a platform-specific format (called Processed Manifest), which is efficiently readable at [Machine](#page-9-6) startup. The format transformation can be done either off board at integration time or at deployment time, or on the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Machine](#page-9-6) (by Update and Configuration Management) at installation time.

covered by an [Execution Manifest](#page-8-8) or a [Service Instance Manifest](#page-9-11).

<span id="page-23-0"></span>**7.1.8 Manifest Format**

24 of 107

<span id="page-24-0"></span>**7.2 Execution Management Responsibilities**

<span id="page-24-1"></span>in the [Machine Manifest](#page-8-6) and [Execution Manifests](#page-8-8).

[cesses](#page-8-4). c*[\(RS\\_EM\\_00009,](#page-16-4) [RS\\_AP\\_00131\)](#page-15-0)*

for incoming service requests.

and [Execution Manifests](#page-8-8).

25 of 107

[Application](#page-9-1).

[Execution Management](#page-8-1) is responsible for all aspects of [Process](#page-8-4) execution management. A [Process](#page-8-4) is a loaded instance of an [Executable](#page-9-5), which is part of an

[Execution Management](#page-8-1) is started as part of the [AUTOSAR Adaptive Platform](#page-9-2)

[Execution Management](#page-8-1) determines when, and possibly in which order, to start or stop [Processes](#page-8-4), i.e. instances of the deployed [Executables](#page-9-5), based on information

**[SWS\_EM\_01030] Start of Process execution** d [Execution Management](#page-8-1) shall initiate execution of a [Process](#page-8-4) in such a way that the [Process](#page-8-4) cannot start other [Pro-](#page-8-4)

Depending on the [Machine State](#page-8-9) or on any other [Function Group State](#page-8-10), deployed [Executables](#page-9-5) are started during [AUTOSAR Adaptive Platform](#page-9-2) startup or later, however it is not expected that all will begin active work immediately since many [Processes](#page-8-4) will provide services to other [Processes](#page-8-4) and therefore wait and "listen"

[Execution Management](#page-8-1) derives an ordering for startup/shutdown of deployed [Exe](#page-9-5)[cutables](#page-9-5) within the context of Machine and/or Function Group State changes based on declared [Execution Dependencies](#page-8-11) [\[SWS\\_EM\\_01050\]](#page-28-0). The dependencies are

[Execution Management](#page-8-1) is **not** responsible for run-time scheduling of [Processes](#page-8-4) since this is the responsibility of the Operating System [RS\_OSI\_01003]. However, [Ex](#page-8-1)[ecution Management](#page-8-1) is responsible for initialization / configuration of the OS to enable it to perform the necessary run-time scheduling and resource management based on information extracted by [Execution Management](#page-8-1) from the [Machine Manifest](#page-8-6)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

described in the [Execution Manifests](#page-8-8), see [TPS\_MANI\_01041].

startup phase and is responsible for starting and terminating [Processes](#page-8-4).

Terminate

<span id="page-25-0"></span>**7.3 Process Lifecycle Management**

*Execution States* characterizes the internal lifecycle of a [Process](#page-8-4). In other words, they describe it from the point of view of a [Process](#page-8-4) that is executed. The states visible to

<span id="page-25-6"></span>**Figure 7.3: Execution States**

<span id="page-25-2"></span>**[SWS\_EM\_01053] Execution State Running** d [Execution Management](#page-8-1) shall consider [Process](#page-8-4) initialization complete when the state [kRunning](#page-78-6) is reported. c

Please note that [Service Discovery](#page-9-12) can introduce non-deterministic delays and thus is advised to be done after reporting [kRunning](#page-78-6) state. This implies that the [Pro](#page-8-4)[cess](#page-8-4) may not have completed all its initialization when the [kRunning](#page-78-6) state is reported by the [Process](#page-8-4), using the [ExecutionClient::ReportExecutionState](#page-81-6)

**[SWS\_EM\_01055] Initiation of Process termination** d [Execution Management](#page-8-1) shall initiate [Process](#page-8-4) termination by sending the SIGTERM signal to the [Process](#page-8-4).

Note that from the perspective of [Execution Management](#page-8-1), requirement [\[SWS\\_EM\\_01055\]](#page-25-3) only requests the initiation of the steps necessary for termination. On receipt of SIGTERM, a [Process](#page-8-4) acknowledges the request (by reporting the new state to [Execution Management](#page-8-1) using the [Execution-](#page-81-6)[Client::ReportExecutionState](#page-81-6) interface) and then commences the actual

**[SWS\_EM\_01070] Acknowledgement of termination request** d On reception of SIGTERM, the [Process](#page-8-4) shall acknowledge the state change request by reporting [kTerminating](#page-78-7) to [Execution Management](#page-8-1). c*[\(RS\\_EM\\_00103,](#page-17-4) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-25-5"></span>**[SWS\_EM\_01071] Initiation of Process self-termination** d A [Process](#page-8-4) shall initiate self-termination by reporting the [kTerminating](#page-78-7) state to [Execution Management](#page-8-1).

During the Terminating state, the [Process](#page-8-4) is expected to save persistent data and free all internally used resources. The [Process](#page-8-4) indicates completion of the Termi-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

nating state by simply exiting (with an appropriate exit code).

**Running** perform main functionality

the [Process](#page-8-4) are defined by the [ExecutionState](#page-78-5) enumeration.

**Initializing** application data initialization

<span id="page-25-1"></span>**7.3.1 Execution State**

create process allocate resources

<span id="page-25-3"></span>interface.

<span id="page-25-4"></span>termination.

26 of 107

*[\(RS\\_EM\\_00103,](#page-17-4) [RS\\_AP\\_00131\)](#page-15-0)*

c*[\(RS\\_EM\\_00103,](#page-17-4) [RS\\_AP\\_00131\)](#page-15-0)*

c*[\(RS\\_EM\\_00103,](#page-17-4) [RS\\_AP\\_00131\)](#page-15-0)*

AUTOSAR AP Release 18-10

**Terminating** store data, free resources, exit

[Execution Management](#page-8-1) does not require an explicit notification of actual [Process](#page-8-4) termination by the process itself as this would introduce a race condition. Instead, [Execution Management](#page-8-1) as the parent [Process](#page-8-4) can detect termination of the child [Process](#page-8-4) and take the appropriate platform-specific actions such as processing execution dependencies that rely on the Terminated state and thus ensure that there is

Details on the response to "fault" error-codes, e.g. a non-zero exit code, will be defined

Correct *Execution State* reporting performed by [Process](#page-8-4)es is a part of consistent

**[SWS\_EM\_02243] Handling Execution State Running** d After [Process](#page-8-4) creation, [Execution Management](#page-8-1) shall ignore duplicate *Execution State* Running reports

<span id="page-26-6"></span>**[SWS\_EM\_02244] Handling Execution State Terminating** d After initiation of [Pro](#page-8-4)[cess](#page-8-4) termination, [Execution Management](#page-8-1) shall ignore duplicate *Execution State* Terminating reports and inconsistent backward *Execution State* Running transition

*Process States* characterize the lifecycle of a [Process](#page-8-4) from the point of view of [Ex](#page-8-1)[ecution Management](#page-8-1). In other words, they represent [Execution Management](#page-8-1) internal tracking of the *Execution States* (see [7.3.1\)](#page-25-1). Note that each [Process](#page-8-4) is inde-

**[SWS\_EM\_01002] Idle Process State** d The **Idle** Process State shall be the Process State prior to creation of the [Process](#page-8-4) and to resource allocation. c*[\(RS\\_EM\\_00103,](#page-17-4)*

**[SWS\_EM\_01003] Starting Process State** d The **Starting** Process State shall apply when the [Process](#page-8-4) has been created and resources have been allocated. c

**[SWS\_EM\_01004] Running Process State** d The **Running** Process State shall apply to a [Process](#page-8-4) after it has been scheduled and it has reported [kRunning](#page-78-6) Execution

<span id="page-26-4"></span>**[SWS\_EM\_01005] Terminating Process State** d The **Terminating** Process State shall apply either after a [Process](#page-8-4) has received the termination indication from [Ex](#page-8-1)[ecution Management](#page-8-1), or after the [Process](#page-8-4) has decided to self-terminate and informed [Execution Management](#page-8-1) by reporting [kTerminating](#page-78-7) Execution State. c

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

State to [Execution Management](#page-8-1). c*[\(RS\\_EM\\_00103,](#page-17-4) [RS\\_AP\\_00131\)](#page-15-0)*

no overlap between these [Processes](#page-8-4) when both are running.

triggered by a specific [Process](#page-8-4). c*[\(RS\\_EM\\_00103,](#page-17-4) [RS\\_AP\\_00131\)](#page-15-0)*

reports triggered by a specific [Process](#page-8-4). c*[\(RS\\_EM\\_00103,](#page-17-4) [RS\\_AP\\_00131\)](#page-15-0)*

in Section [7.8](#page-76-0) in a future release of this document.

<span id="page-26-1"></span>pendent and therefore has its own *Process State*.

*[\(RS\\_EM\\_00103,](#page-17-4) [RS\\_EM\\_00011,](#page-16-5) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-26-5"></span>behavior of [Execution Management](#page-8-1).

<span id="page-26-0"></span>**7.3.2 Process States**

<span id="page-26-2"></span>*[RS\\_AP\\_00131\)](#page-15-0)*

27 of 107

<span id="page-26-3"></span>*[\(RS\\_EM\\_00103,](#page-17-4) [RS\\_AP\\_00131\)](#page-15-0)*

The [kTerminating](#page-78-7) and [kRunning](#page-78-6) Execution State indications from [Process](#page-8-4) to [Execution Management](#page-8-1) use the [ExecutionClient::ReportExecutionState](#page-81-6)

**[SWS\_EM\_01006] Terminated Process State** d The **Terminated** Process State shall apply after the [Process](#page-8-4) has terminated and the [Process](#page-8-4) resources have been freed.

For [\[SWS\\_EM\\_01006\]](#page-27-2), [Execution Management](#page-8-1) observes the exit status of all [Pro](#page-8-4)[cesses](#page-8-4). The mechanism is implementation dependent but could, for example, use the

From the resource allocation point of view, the **Terminated** Process State is similar to the **Idle** Process State – there is no [Process](#page-8-4) running and no resources are allocated. However from the execution point of view, the **Terminated** Process State is different from **Idle** as it tells [Execution Management](#page-8-1) that the [Process](#page-8-4) has already been executed, terminated and can be now restarted (if needed) as specified in

**Figure 7.4: Process Lifecycle**

[Execution Management](#page-8-1) can derive an ordering for the startup and shutdown of [Processes](#page-8-4) within the [State Management](#page-8-7) framework based on the declared [Exe-](#page-8-11)

An [Execution Dependency](#page-8-11) defines the provider of functionality required by a [Pro](#page-8-4)[cess](#page-8-4) necessary for that [Process](#page-8-4) to provide its own functionality. [Execution Man](#page-8-1)[agement](#page-8-1) ensures the dependent [Processes](#page-8-4) are in the state defined by the [Execu-](#page-8-11)

When considering dependencies on [Services](#page-9-8) it is tempting to use [Execution De](#page-8-11)[pendencies](#page-8-11). However general [Service Discovery](#page-9-12) is a better mechanism as services can go ON or OFF at any time and the [Processes](#page-8-4) are expected to cope with this situation. Please note this doesn't mean that [Execution Dependencies](#page-8-11) can't

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[tion Dependency](#page-8-11) before the [Process](#page-8-4) defining the dependency is started.

Schedule **Running** Terminate **Terminating**

<span id="page-27-2"></span>API (see Section [8.2.1.3\)](#page-81-0).

POSIX waitpid() API.

[\[SWS\\_EM\\_01066\]](#page-47-1).

**Idle** Execute

<span id="page-27-0"></span>**7.3.3 Startup and Shutdown**

[cution Dependencies](#page-8-11).

be used to reduce service discovery delays.

<span id="page-27-1"></span>**7.3.3.1 Ordering**

28 of 107

**Starting** process created, resources allocated

c*[\(RS\\_EM\\_00103,](#page-17-4) [RS\\_AP\\_00131\)](#page-15-0)*

AUTOSAR AP Release 18-10

**Terminated** process resources freed

[Execution Dependencies](#page-8-11) are described in the [Execution Manifests](#page-8-8)

Consider a [Process](#page-8-4), DataLogger, which has an [Execution Dependency](#page-8-11) on another [Process](#page-8-4), Storage. For startup this means DataLogger has a [Execution De](#page-8-11)[pendency](#page-8-11) on Storage so the latter is required to be started by [Execution Manage-](#page-8-1)

<span id="page-28-0"></span>**[SWS\_EM\_01050] Start Dependent Processes** d During startup, [Execution Man](#page-8-1)[agement](#page-8-1) shall respect [Execution Dependencies](#page-8-11) by ensuring that any [Pro](#page-8-4)[cesses](#page-8-4) upon which the [Process](#page-8-4) to be started depends have reached the requested [Process State](#page-9-13) before starting the [Process](#page-8-4). c*[\(RS\\_EM\\_00100,](#page-17-5) [RS\\_AP\\_00131\)](#page-15-0)*

The same [Execution Dependencies](#page-8-11) used to define the startup order are also used to define the shutdown order. However the situation is reversed as [Execution Man](#page-8-1)[agement](#page-8-1) is required to ensure that dependent processes are shutdown **after** the process to ensure that the services required remain available until no longer required.

<span id="page-28-1"></span>**[SWS\_EM\_01051] Shutdown Processes** d During shutdown, [Execution Manage](#page-8-1)[ment](#page-8-1) shall respect [Execution Dependencies](#page-8-11) by ensuring that any [Processes](#page-8-4) upon which the [Process](#page-8-4) to be shutdown depends are not terminated before shutting

Consider the same [Process](#page-8-4), DataLogger, as above which has an [Execution De](#page-8-11)[pendency](#page-8-11) on another [Process](#page-8-4), Storage. For shutdown the [Execution Depen](#page-8-11)[dency](#page-8-11) indicates [Execution Management](#page-8-1) is required to only shutdown Storage after

Note that [\[SWS\\_EM\\_01051\]](#page-28-1) merely requires [Execution Management](#page-8-1) to not terminate the dependent process(s) before shutting down a process. It is not an error if the

If no [Execution Dependencies](#page-8-11) are specified between two [Processes](#page-8-4) then no

The required dependency information is provided by the [Application](#page-9-1) developer. It is adapted to the specific [Machine](#page-9-6) environment at integration time and made available

[Execution Management](#page-8-1) parses the information and uses it to build the startup sequence to ensure that the required antecedent [Process](#page-91-0)es have reached a certain

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

order is imposed and they can be started or shutdown in an arbitrary order.

*Process State* before starting a dependent [Process](#page-91-0) [\[SWS\\_EM\\_01050\]](#page-28-0).

[ment](#page-8-1) before DataLogger so that DataLogger can store its data.

down the [Process](#page-8-4). c*[\(RS\\_EM\\_00100,](#page-17-5) [RS\\_AP\\_00131\)](#page-15-0)*

DataLogger so the latter can flush its data during shutdown.

[Process](#page-8-4) has self-terminated so is not available to be terminated.

[TPS\_MANI\_01041].

**Example 7.1**

**Example 7.2**

29 of 107

in the [Execution Manifest](#page-8-8).

[Execution Management](#page-8-1) provides argument passing for a [Process](#page-8-4) containing one or more [ModeDependentStartupConfig](#page-91-1) in the role [Process](#page-91-0).[modeDepen](#page-92-0)[dentStartupConfig](#page-92-0). This permits different [Processes](#page-8-4) to be started with different

**[SWS\_EM\_01012] Process Argument Passing** d At the initiation of startup of a [Process](#page-8-4), the aggregated [StartupOption](#page-93-2)s of the [StartupConfig](#page-92-1) referenced by the [ModeDependentStartupConfig](#page-91-1) shall be passed to the call of the execfamily based POSIX interface to start the [Process](#page-8-4) by the Operating System based on [\[SWS\\_EM\\_01072\]](#page-29-2), [\[SWS\\_EM\\_01073\]](#page-29-3), [\[SWS\\_EM\\_01074\]](#page-29-4), [\[SWS\\_EM\\_01075\]](#page-29-5),

The first argument on the command-line passed by [Execution Management](#page-8-1) is the

**[SWS\_EM\_01072] Process Argument Zero** d Argument 0 shall be set to name of the

[Execution Management](#page-8-1) supports simple arguments that take no value. All simple arguments begin with a single dash (-) which is not included in the [StartupOp-](#page-93-2)

**[SWS\_EM\_01073] Simple Arguments** d For each aggregated [StartupOption](#page-93-2) at position n with [StartupOption](#page-93-2).[optionKind](#page-93-4) = [commandLineSimpleForm](#page-87-1) the nth argument shall be [StartupOption.](#page-93-2)[optionArgument.](#page-93-5) c*[\(RS\\_EM\\_00010,](#page-16-6)*

[Execution Management](#page-8-1) supports short form arguments which are typically single characters. All short form arguments begin with a single dash (-) which is not included

**[SWS\_EM\_01074] Short form arguments with option value** d For each aggregated [StartupOption](#page-93-2) at position n with [StartupOption](#page-93-2).[optionKind](#page-93-4) = [comman](#page-87-2)[dLineShortForm](#page-87-2) and with multiplicity of [StartupOption](#page-93-2).[optionArgument](#page-93-5) = 1 the nth argument shall be '-' + [StartupOption](#page-93-2).[optionName](#page-93-3) + ' ' + [StartupOp-](#page-93-2)

Note that requirement [\[SWS\\_EM\\_01074\]](#page-29-4) includes the specification of mandatory

**[SWS\_EM\_01075] Short form Arguments without option value** d For each aggregated [StartupOption](#page-93-2) at position n with [StartupOption](#page-93-2).[optionKind](#page-93-4) = [com](#page-87-2)[mandLineShortForm](#page-87-2) and with multiplicity of [StartupOption](#page-93-2).[optionArgument](#page-93-5) = 0 the nth argument shall be '-' + [StartupOption](#page-93-2).[optionName](#page-93-3) c*[\(RS\\_EM\\_00010,](#page-16-6)*

[Execution Management](#page-8-1) supports long form arguments which are typically more meaningful to the user than short-form arguments. To distinguish long form arguments

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_01076\]](#page-30-5) and [\[SWS\\_EM\\_01077\]](#page-30-6). c*[\(RS\\_EM\\_00010,](#page-16-6) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-29-0"></span>**7.3.3.2 Arguments**

<span id="page-29-2"></span>name of the [Executable](#page-9-5).

<span id="page-29-3"></span>[tion](#page-93-2).[optionName](#page-93-3).

*[RS\\_AP\\_00131\)](#page-15-0)*

*[RS\\_AP\\_00131\)](#page-15-0)*

30 of 107

[Executable](#page-9-5). c*[\(RS\\_EM\\_00010,](#page-16-6) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-29-4"></span>in the [StartupOption](#page-93-2).[optionName](#page-93-3).

[tion](#page-93-2).[optionArgument](#page-93-5) c*[\(RS\\_EM\\_00010,](#page-16-6) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-29-5"></span>whitespace; this is indicated by ' ' in the requirement text.

<span id="page-29-1"></span>arguments.

from short form the former begin with a double dash (--) which is not included in the

**[SWS\_EM\_01076] Long form Arguments with option value** d For each aggregated [StartupOption](#page-93-2) at position n with [StartupOption](#page-93-2).[optionKind](#page-93-4) = [commandLine-](#page-87-3)[LongForm](#page-87-3) and with multiplicity of [StartupOption](#page-93-2).[optionArgument](#page-93-5) = 1 the nth argument shall be '--' + [StartupOption](#page-93-2).[optionName](#page-93-3) + '=' + [StartupOption](#page-93-2).[op-](#page-93-5)

**[SWS\_EM\_01077] Long form Arguments without option value** d For each aggregated [StartupOption](#page-93-2) at position n with [StartupOption](#page-93-2).[optionKind](#page-93-4) = [comman](#page-87-3)[dLineLongForm](#page-87-3) and with multiplicity of [StartupOption](#page-93-2).[optionArgument](#page-93-5) = 0 the nth argument shall be '--' + [StartupOption](#page-93-2).[optionName](#page-93-3) c*[\(RS\\_EM\\_00010,](#page-16-6)*

[Execution Management](#page-8-1) initializes environment variables for [Processes](#page-8-4). [Process](#page-8-4) specific environment variables are configured in its [Execution Manifest](#page-8-8). [Machine](#page-9-6) specific environment variables are configured in the [Machine Manifest](#page-8-6). During run-

**[SWS\_EM\_02246] Process specific Environment Variables** d [Execution](#page-8-1) [Management](#page-8-1) shall prepare environment variables based on the configuration from [Process](#page-91-0).[modeDependentStartupConfig](#page-92-0).[startupConfig](#page-91-2).[environment-](#page-92-2)[Variable](#page-92-2) and pass them during a process start. c*[\(RS\\_EM\\_00010,](#page-16-6) [RS\\_AP\\_00130,](#page-15-1)*

**[SWS\_EM\_02247] Machine specific Environment Variables** d [Execution Man](#page-8-1)[agement](#page-8-1) shall prepare environment variables based on the configuration from [Machine](#page-89-0).[environmentVariable](#page-89-1) and pass them during a process start. c

Please note that AUTOSAR meta model (see [\[3\]](#page-10-4)) uses [TagWithOptionalValue](#page-93-6) for environment variables definition ([TPS\_MANI\_01208] and [TPS\_MANI\_01209]). As explained there, the value ([TagWithOptionalValue](#page-93-6).[value](#page-93-7)) can be omitted as a

**[SWS\_EM\_02249] Missing value from Environment Variable definition** d Whenever [Execution Manifest](#page-8-8) finds environment variable definition, that have [TagWithOp](#page-93-6)[tionalValue](#page-93-6).[value](#page-93-7) missing, it should use empty string as a value for this environ-

<span id="page-30-3"></span>**[SWS\_EM\_02248] Environment Variables precedence** d Whenever the same environment variable is configured within both the [Execution Manifest](#page-8-8) and the [Ma](#page-8-6)[chine Manifest](#page-8-6) then [Execution Management](#page-8-1) shall use the environment variable value from the [Execution Manifest](#page-8-8). c*[\(RS\\_EM\\_00010,](#page-16-6) [RS\\_AP\\_00130,](#page-15-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-30-1"></span>time environment variables are accessible via POSIX getenv() command.

<span id="page-30-5"></span>[StartupOption](#page-93-2).[optionName](#page-93-3).

<span id="page-30-0"></span>**7.3.3.3 Environment Variables**

*[RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-30-2"></span>*[RS\\_AP\\_00131\)](#page-15-0)*

*[RS\\_AP\\_00131\)](#page-15-0)*

31 of 107

<span id="page-30-6"></span>[tionArgument](#page-93-5) c*[\(RS\\_EM\\_00010,](#page-16-6) [RS\\_AP\\_00131\)](#page-15-0)*

*[\(RS\\_EM\\_00010,](#page-16-6) [RS\\_AP\\_00130,](#page-15-1) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-30-4"></span>way of specifying environment variable with empty value.

ment variable. c*[\(RS\\_EM\\_00010,](#page-16-6) [RS\\_AP\\_00130,](#page-15-1) [RS\\_AP\\_00131\)](#page-15-0)*

When the [Machine](#page-9-6) is started, the OS will be initialized first and then [Execution](#page-8-1)

ters and platform-level [Applications](#page-9-1) of the [Adaptive Platform Foundation](#page-9-0) and [Adaptive Platform Services](#page-9-14) are then launched by [Execution Manage](#page-8-1)[ment](#page-8-1). After the [Adaptive Platform Foundation](#page-9-0) and [Adaptive Platform](#page-9-14) [Services](#page-9-14) are up and running, [Execution Management](#page-8-1) continues to launch user-

Please note that an [Application](#page-9-1) consists of one or more [Executables](#page-9-5). Therefore to launch an [Application](#page-9-1), [Execution Management](#page-8-1) starts [Processes](#page-8-4) as

**[SWS\_EM\_01000] Startup order** d The startup order of the platform-level [Processes](#page-8-4) shall be determined by [Execution Management](#page-8-1) based on [Machine Manifest](#page-8-6)

OS boot

OS starts the Execution Management

The Execution Management reads the processed manifests and determines the application startup order based on the dependency description.

Other Adaptive Platform Foundation modules are also started as they are Applications described with Manifests

Processes of Application Executables are instantiated based on the startup order.

<span id="page-31-3"></span>**Figure 7.5: Startup sequence**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

and [Execution Manifest](#page-8-8) information. c*[\(RS\\_EM\\_00100,](#page-17-5) [RS\\_AP\\_00131\)](#page-15-0)*

[Management](#page-8-1) is launched as one of the OS's initial [Processes](#page-8-4)[1](#page-31-2)

<span id="page-31-0"></span>**7.3.4 Startup Sequence**

level [Applications](#page-9-1).

<span id="page-31-1"></span>instances of each [Executable](#page-9-5).

Figure [7.5](#page-31-3) shows the overall startup sequence.

Please see Section [7.1.6.](#page-22-1)

<span id="page-31-2"></span><sup>1</sup>Typically the *init* process

32 of 107

AUTOSAR AP Release 18-10

. Other functional clus-

[Execution Management](#page-8-1) provides support to the [AUTOSAR Adaptive Platform](#page-9-2) for ordered startup and shutdown of [Applications](#page-9-1). This ensures that [Applica](#page-9-1)[tions](#page-9-1) are started before dependent [Applications](#page-9-1) use the services that they provide and, likewise, that [Applications](#page-9-1) are shutdown only when their provided ser-

The [Execution Dependencies](#page-8-11), see [TPS\_MANI\_01041] and [TPS\_MANI\_1606] , are configured in the [Execution Manifests](#page-8-8), which are created at integration time

User-level [Applications](#page-9-1) are expected to use the service discovery mechanisms of [Communication Management](#page-8-3) as the primary mechanism for execution sequencing as this is supported both within a [Machine](#page-9-6) and across [Machine](#page-9-6) boundaries. Thus user-level applications should not rely on [Execution Dependencies](#page-8-11) unless strictly necessary. Which [Processes](#page-8-4) are running depends on the current [Function Group](#page-8-10) [States](#page-8-10), including the [Machine State](#page-8-9), see [7.4.](#page-36-0) The integrator should ensure that all service dependencies are mapped to State Management configuration, i.e. that all

In real life, specifying a simple dependency to a [Process](#page-8-4) might not be sufficient to ensure that the depending service is actually provided. Since some [Processes](#page-8-4) shall reach a certain *Execution State* (see [7.3.1\)](#page-25-1) to be able to offer their services to other [Processes](#page-8-4), the dependency information shall also refer to *Process State* of the [Pro](#page-8-4)[cess](#page-8-4) specified as dependency. With that in mind, the dependency information may be represented as a pair like: <Process>.<ProcessState>. For more details regard-

**Dependency on Running Process State** In case [Process](#page-8-4) B has a simple depen-

**Dependency on Terminated Process State** In case [Process](#page-8-4) D depends on

the dependency section of [Process](#page-8-4) B's [Execution Manifest](#page-8-8).

[cess](#page-8-4) will not terminate until the next [Function Group](#page-8-5) transition.

dency on [Process](#page-8-4) A, the *Running Process State* of [Process](#page-8-4) A is specified in

When [Process](#page-8-4) B has a Running [Execution Dependency](#page-8-11) to [Process](#page-8-4) A, then [Process](#page-8-4) B will only be started once the [Process](#page-8-4) A reports Running state

[Self-terminating Process](#page-8-12) C, the *Terminated Process State* of [Process](#page-8-4) C is specified in the dependency section of [Process](#page-8-4) D's [Execution Manifest](#page-8-8).

If [Process](#page-8-4) D has Terminated [Execution Dependency](#page-8-11) on [Process](#page-8-4) C, then [Process](#page-8-4) D will only be started once [Process](#page-8-4) C reaches the Terminated state.

If a Terminated [Execution Dependency](#page-8-11) is specified on a non selfterminating [Process](#page-8-4) then it will, by definition, time-out as the mentioned [Pro-](#page-8-4)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

— AUTOSAR CONFIDENTIAL —

based on information provided by the [Application](#page-9-1) developer.

dependent [Processes](#page-8-4) are running when needed.

ing the *Process States* refer to Section [7.3.2.](#page-26-0)

to the EM.

33 of 107

The following dependency use-cases have been identified:

<span id="page-32-0"></span>**7.3.4.1 Execution Dependency**

vices are no longer required.

**Note:** No use-case has been identified for an [Execution Dependency](#page-8-11) on other Process States, i.e. Idle or Terminating, and therefore these are not supported for

Version information within the [Execution Manifest](#page-8-8) is required since a consuming [Executable](#page-9-5) and its required services might not be compatible with all versions of the producing [Executable](#page-9-5) and its provided services. This also applies to the [Processes](#page-8-4) which are instantiated from these [Executables](#page-9-5). An example for the definition of the version information attached to several [Executables](#page-9-5) can be found in Listing [7.1.](#page-33-0)

**Listing 7.1: Example for Executable versions**

An example for the definition of the [Execution Dependency](#page-8-11) information can be

**Listing 7.2: Example for Executable dependency**

**<EXECUTABLE-REF DEST=**"EXECUTABLE"**>**/Executables/SensorFusion**</EXECUTABLE-**

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/RadarSensorVR/ ProcessStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

— AUTOSAR CONFIDENTIAL —

ModeDeclarationGroups/ProcessStateMachine/Running**</TARGET-**

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Execution Dependency](#page-8-11) configuration.

**<SHORT-NAME>**Executables**</SHORT-NAME>**

**<VERSION>**1.0.3**</VERSION>**

**<VERSION>**1.0.4**</VERSION>**

**<VERSION>**1.0.2**</VERSION>**

**<SHORT-NAME>**Diag**</SHORT-NAME> <VERSION>**1.0.0**</VERSION>**

**<SHORT-NAME>**SensorFusion**</SHORT-NAME>**

**PROTOTYPE-REF>**

**</PROCESS-MODE-IREF>**

**MODE-DECLARATION-REF>**

**<MODE-DEPENDENT-STARTUP-CONFIGS> <MODE-DEPENDENT-STARTUP-CONFIG> <EXECUTION-DEPENDENCYS> <EXECUTION-DEPENDENCY> <PROCESS-MODE-IREF>**

**<SHORT-NAME>**RadarSensorVR**</SHORT-NAME>**

**<SHORT-NAME>**RadarSensorVL**</SHORT-NAME>**

**<SHORT-NAME>**SensorFusion**</SHORT-NAME>**

<span id="page-33-0"></span>**<AR-PACKAGE>**

**<ELEMENTS>**

**<EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-33-1"></span>found in Listing [7.2](#page-33-1)

**REF>**

**<PROCESS>**

34 of 107

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/RadarSensorVL/ ProcessStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/Diag/

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

StartupConfigSet\_AA/SensorFusion\_Startup**</STARTUP-CONFIG-REF>**

**<STARTUP-CONFIG-REF DEST=**"STARTUP-CONFIG"**>**/StartupConfigSets/

[Processes](#page-8-4) are only started by [Execution Management](#page-8-1) if they reference a requested [Machine State](#page-8-9) or [Function Group State](#page-8-10), but not because of configured [Execution Dependencies](#page-8-11). [Execution Dependencies](#page-8-11) are only used to control a startup or terminate sequence at state transitions or at machine startup/shut-

**[SWS\_EM\_01400] Execution Dependency resolution** d When resolving [Execution](#page-8-11) [Dependencies](#page-8-11), [Execution Management](#page-8-1) shall not attempt to start any [Processes](#page-8-4) that are not part of the same [Function Group State](#page-8-10) (or are not part of current combined State transition) as the depending [Process](#page-8-4). c*[\(RS\\_EM\\_00100,](#page-17-5) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-34-0"></span>**[SWS\_EM\_01001] Execution Dependency error** d If [Execution Management](#page-8-1) needs to start [Process](#page-8-4) A that depends on another [Process](#page-8-4) B and [Process](#page-8-4) B is not part of the same [Function Group State](#page-8-10) (or is not part of current combined State transition), and [Process](#page-8-4) B is currently in a different [Process](#page-8-4) State than specified by [Execution Dependencies](#page-8-11), then Execution Management shall return an error (and

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ProcessStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

ModeDeclarationGroups/ProcessStateMachine/Running**</TARGET-**

ModeDeclarationGroups/ProcessStateMachine/Running**</TARGET-**

**</EXECUTION-DEPENDENCY> <EXECUTION-DEPENDENCY> <PROCESS-MODE-IREF>**

**PROTOTYPE-REF>**

**PROTOTYPE-REF>**

**</PROCESS-MODE-IREF> </EXECUTION-DEPENDENCY> </EXECUTION-DEPENDENCYS>**

**</MODE-DEPENDENT-STARTUP-CONFIG> </MODE-DEPENDENT-STARTUP-CONFIGS>**

**</PROCESS>**

<span id="page-34-1"></span>down.

**Example 7.3**

35 of 107

**</PROCESS-MODE-IREF> </EXECUTION-DEPENDENCY> <EXECUTION-DEPENDENCY> <PROCESS-MODE-IREF>**

**MODE-DECLARATION-REF>**

**MODE-DECLARATION-REF>**

fail to start [Process](#page-8-4) A). c*[\(RS\\_EM\\_00100,](#page-17-5) [RS\\_AP\\_00131\)](#page-15-0)*

Let assume that [Process](#page-8-4) "A" depends on the *Running Process State* of a [Process](#page-8-4) "B". At a [Machine State](#page-8-9) transition, [Process](#page-8-4) "A" shall be started, because it references the new [Machine State](#page-8-9). However, [Process](#page-8-4) "B" does not reference that [Ma](#page-8-9)[chine State](#page-8-9), so it is not started. Due to the [Execution Dependency](#page-8-11) between the two [Processes](#page-8-4), [Process](#page-8-4) "A" would never start running in the new [Machine State](#page-8-9) because it waits forever for [Process](#page-8-4) "B". This is considered to be a configuration error

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

and shall also cause run time error.

36 of 107

The [State Management](#page-8-7) functional cluster defines the operational state of an [AUTOSAR Adaptive Platform](#page-9-2), while [Execution Management](#page-8-1) performs the

The [Execution Manifest](#page-8-8) allows to define in which states the [Processes](#page-8-4) have to run (see [\[3\]](#page-10-4)). As mentioned before, a [Process](#page-8-4) is an instance of an [Executable](#page-9-5), which is part of an [Application](#page-9-1). [State Management](#page-8-7) mechanisms grant full control over the set of [Applications](#page-9-1) to be executed and ensures that [Processes](#page-8-4) are only

**Execution State** – An Execution States characterizes the internal lifecycle of each

**Process State** – Process States are managed by an [Execution Management](#page-8-1) in-

An example for the interaction between these states will be shown in section [7.4.4.](#page-43-0)

[Execution Management](#page-8-1) requires that at least one [Function Group](#page-8-5) will be configured for each [Machine](#page-9-6). This [Function Group](#page-8-5) shall have the name "MachineState" and in this document, this particular [Function Group State](#page-8-10) is named [Ma](#page-8-9)[chine State](#page-8-9). [Machine State](#page-8-9) is meant to represent a global state of [Machine](#page-9-6).

The [Function Group](#page-8-5) "MachineState" has several mandatory states (see [\[SWS\\_EM\\_01023\]](#page-38-1), [\[SWS\\_EM\\_01024\]](#page-39-1) and [\[SWS\\_EM\\_01025\]](#page-40-2)) that are also expected to be configured for each machine. Additional [Machine States](#page-8-9) can be defined on a

[Function Group States](#page-8-10) (including [Machine States](#page-8-9)), define the current set of running [Processes](#page-8-4). Each [Application](#page-9-1) can declare in its [Execution Manifests](#page-8-8) in which [Function Group States](#page-8-10) its [Processes](#page-8-4) shall be running. A [ModeDecla](#page-90-0)[ration](#page-90-0) for each required [Machine State](#page-8-9) has to be defined in the [Machine Man-](#page-8-6)

[Machine States](#page-8-9) (as well as other [Function Group States](#page-8-10)) are requested by [State Management](#page-8-7). The set of active states is significantly influenced by vehicle-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-36-3"></span>wide events and modes. For details on state change management see [7.4.5.](#page-44-0)

executed (and hence resources allocated) when actually needed.

Four different states are relevant for [Execution Management](#page-8-1):

ternal state machine. For details see [7.3.2.](#page-26-0)

machine specific basis and are therefore not standardized.

<span id="page-36-0"></span>**7.4 State Management**

transitions between different states.

started [Process](#page-8-4), see [7.3.1](#page-25-1)

**Machine State** – see [7.4.2](#page-36-2)

<span id="page-36-2"></span>**7.4.2 Machine State**

[ifest](#page-8-6) [TPS\_MANI\_03066].

37 of 107

**Function Group State** – see [7.4.3](#page-40-1)

<span id="page-36-1"></span>**7.4.1 Overview**

**[SWS\_EM\_01032] Machine States configuration** d [Execution Management](#page-8-1) shall obtain configuration of the [Function Group](#page-8-5) "MachineState" from [Ma](#page-8-6)[chine Manifest](#page-8-6) and set-up [Machine States](#page-8-9) management. c*[\(RS\\_EM\\_00101,](#page-17-6)*

The start-up sequence from initial state Startup to the point where [State Man](#page-8-7)[agement](#page-8-7), SM, requests the initial running machine state StateXYZ is illustrated in

<span id="page-37-0"></span>**Figure 7.6: Start-up Sequence – from Startup to initial running state StateXYZ**

An arbitrary state change sequence to machine state StateXYZ is illustrated in Figure [7.7.](#page-38-4) Here, on receipt of the state change request, [Execution Management](#page-8-1) terminates running [Processes](#page-8-4) and then starts [Processes](#page-8-4) active in the new state before

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

confirming the state change to [State Management](#page-8-7).

*[RS\\_AP\\_00131\)](#page-15-0)*

Figure [7.6.](#page-37-0)

38 of 107

<span id="page-38-4"></span>**Figure 7.7: State Change Sequence – Transition to machine state StateXYZ**

<span id="page-38-1"></span>**[SWS\_EM\_01023] Machine State Startup** d The [Execution Management](#page-8-1) shall self initiate the state transition to the Startup [Machine State](#page-8-9), as soon as possible after

Please note that for [Machine State](#page-8-9) transitions, the requirements of section [7.4.5](#page-44-0)

**[SWS\_EM\_02241] Machine State Startup Completion** d Upon completion of [Ma](#page-8-9)[chine State](#page-8-9) transition to the Startup state, the [Execution Management](#page-8-1) shall notify the [State Management](#page-8-7) that the Startup state of [Machine State](#page-8-9) has been

<span id="page-38-3"></span>**[SWS\_EM\_02242] Further Function Group State Changes** d [Execution Manage](#page-8-1)[ment](#page-8-1) shall not self initiate any further [Function Group State](#page-8-10) changes (this in-

[Execution Management](#page-8-1) will be controlled by other software entities and should not execute any [Function Group State](#page-8-10) changes on its own (with one exception: [\[SWS\\_EM\\_01023\]](#page-38-1)). This creates some expectations towards system configuration. The specification expects that [State Management](#page-8-7) will be configured to run in every [Machine State](#page-8-9) (this includes Startup, Shutdown and Restart). Above expectation is needed in order to ensure that there is always a software entity that can introduce

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

cludes [Machine State](#page-8-9)) by itself. c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

the startup of the [Execution Management](#page-8-1). c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-38-0"></span>**7.4.2.1 Startup**

reached. c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-38-2"></span>apply.

39 of 107

changes in the current state of the [Machine](#page-9-6). If (for example) system integrator doesn't configure [State Management](#page-8-7) to be started in Startup [Machine State](#page-8-9), then [Ma](#page-9-6)[chine](#page-9-6) will never be able transit to any other state and will be stuck forever in it. This also applies to any other [Machine State](#page-8-9) that doesn't have [State Management](#page-8-7)

Execution Management does not initiate shutdown of the Operating System. Instead it is required that at least one process provide a mechanism to actually initiate shutdown

<span id="page-39-1"></span>**[SWS\_EM\_01024] Machine State Shutdown** d The Shutdown [Machine State](#page-8-9) shall be active after the Shutdown [Machine State](#page-8-9) is requested by [State Man-](#page-8-7)

**[SWS\_EM\_01036] Machine State Shutdown behavior** d The following behavior ap-

• All [Processes](#page-8-4), including those of platform-level [Applications](#page-9-1), that have a [Process State](#page-9-13) different than Idle or Terminated shall be shutdown.

• For shutdown of [Processes](#page-8-4), the shutdown requirement [\[SWS\\_EM\\_01051\]](#page-28-1) ap-

• When [Process State](#page-9-13) of all [Processes](#page-8-4) is Idle or Terminated, all [Pro](#page-8-4)[cesses](#page-8-4) configured for Shutdown shall be started. [Processes](#page-8-4) configured for Shutdown are based on the reference from the [Processes](#page-91-0) to the [ModeDepen](#page-91-1)[dentStartupConfig](#page-91-1) in the role [Process](#page-91-0).[modeDependentStartupCon](#page-92-0)[fig](#page-92-0) with the instanceRef to the [ModeDeclaration](#page-90-0) in the role [ModeDepen](#page-91-1)[dentStartupConfig](#page-91-1).[machineMode](#page-91-3) that belongs to the Shutdown [Machine](#page-8-9)

As mentioned in [7.4.2.1](#page-38-0) AUTOSAR assumes that [State Management](#page-8-7) will be configured to run in Shutdown. State transition is not a trivial system change and it can fail for a number of reasons. When ever this happens you may want [State Man](#page-8-7)[agement](#page-8-7) to be still alive, so you can report an error and wait for further instructions. Please note that very purpose of this state is to shutdown [Machine](#page-9-6) (this includes [State Management](#page-8-7)) in a clean manner. Unfortunately this means that at some point [State Management](#page-8-7) will not longer be available and you will not be able to report

errors anymore. Those errors will be handled in a implementation specific way.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

configured.

<span id="page-39-0"></span>**7.4.2.2 Shutdown**

ply.

[State](#page-8-9).

40 of 107

c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

of the Operating System.[constr\_1618]

<span id="page-39-2"></span>[agement](#page-8-7). c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

plies for the Shutdown [Machine State](#page-8-9):

Execution Management does not initiate restart of the Operating System. To restart the system it is required that at least one process provides a mechanism to actually

<span id="page-40-2"></span>**[SWS\_EM\_01025] Machine State Restart** d The Restart [Machine State](#page-8-9) shall be active after the Restart [Machine State](#page-8-9) is requested by [State Management](#page-8-7). c

**[SWS\_EM\_01035] Machine State Restart behavior** d The following behavior applies

• All [Processes](#page-8-4), including those of platform-level [Applications](#page-9-1), that have a [Process State](#page-9-13) different than Idle or Terminated shall be shutdown.

• For shutdown of [Processes](#page-8-4), the shutdown requirement [\[SWS\\_EM\\_01051\]](#page-28-1) ap-

• When [Process State](#page-9-13) of all [Processes](#page-8-4) is Idle or Terminated, all [Pro](#page-8-4)[cesses](#page-8-4) configured for Restart shall be started. [Processes](#page-8-4) configured for Restart are based on the reference from the [Processes](#page-91-0) to the [ModeDepen](#page-91-1)[dentStartupConfig](#page-91-1) in the role [Process](#page-91-0).[modeDependentStartupCon](#page-92-0)[fig](#page-92-0) with the instanceRef to the [ModeDeclaration](#page-90-0) in the role [ModeDepen](#page-91-1)[dentStartupConfig](#page-91-1).[machineMode](#page-91-3) that belongs to the Restart [Machine](#page-8-9)

As mentioned in [7.4.2.1](#page-38-0) AUTOSAR assumes that [State Management](#page-8-7) will be config-

If there is a group of functionally coherent [Applications](#page-9-1) installed on the machine, it will be useful to have ability of controlling them together. For that very reason the concept of [Function Groups](#page-8-5) was introduced to [AUTOSAR Adaptive Platform](#page-9-2).

Each [Function Group](#page-8-5) has its own set of [Processes](#page-8-4) and set of states called [Func](#page-8-10)[tion Group States](#page-8-10). Each [Function Group State](#page-8-10) defines which [Processes](#page-8-4) shall be started when [State Management](#page-8-7) requests [Function Group State](#page-8-10) activation from [Execution Management](#page-8-1). Please note that minimal size of a [Function](#page-8-5)

The [Function Groups](#page-8-5) mechanism is very flexible and is intended as a tool used to start and stop [Processes](#page-8-4) of [Applications](#page-9-1). System integrator can assign [Pro](#page-8-4)[cesses](#page-8-4) to a [Function Group State](#page-8-10) and then request it by [State Management](#page-8-7).

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Group](#page-8-5) is one [Process](#page-8-4) and maximum size is implementation limited.

For details on state change management see [7.4.5.](#page-44-0)

ured to run in Restart. The reasons for doing so are the same as for [7.4.2.2.](#page-39-0)

initiate restart of the Operating System.[constr\_1619]

<span id="page-40-3"></span>*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

for the Restart [Machine State](#page-8-9):

c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-40-1"></span>**7.4.3 Function Group State**

<span id="page-40-0"></span>**7.4.2.3 Restart**

ply.

[State](#page-8-9).

41 of 107

In general, [Machine States](#page-8-9) (see [7.4.2\)](#page-36-2) are used to control machine lifecycle (startup/shutdown/restart) and [Processes](#page-8-4) of platform level [Applications](#page-9-1), while other [Function Group States](#page-8-10) individually control [Processes](#page-8-4) which belong to groups of functionally coherent user level [Applications](#page-9-1). Please note that this doesn't mean that all [Processes](#page-8-4) of platform level [Applications](#page-9-1) has to be controlled by [Machine](#page-8-9)

Figure [7.8](#page-41-0) shows an example of state change sequence where several [Processes](#page-8-4) reference [Machine States](#page-8-9) and [Function Group States](#page-8-10) of two additional [Func](#page-8-5)[tion Groups](#page-8-5) **FG1** and **FG2**. For simplicity, only the three static Process States Idle,

FG1:Off

FG2:Off FG2:Diag

different StartupOptions

<span id="page-41-0"></span>**Figure 7.8: State dependent process control**

— AUTOSAR CONFIDENTIAL —

[terminating Process](#page-8-12), i.e. it terminates after executing once.

• [Process](#page-8-4) **A** references the [Machine State](#page-8-9) Startup. It is a [Self-](#page-8-12)

F

FG2:Running

E

FG2:Fallback

reference

process transition

FG2: Off

state

Machine State Startup Running Diagnostics Shutdown

C

Running, and Terminated are shown for each process.

FG1:Off FG1:Running

D

A B

selfterminating

dependency

[States](#page-8-9).

Function Group 1

Function Group 2

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

Idle Running Terminated

State

State

A

B

C

D

E

F

42 of 107

AUTOSAR AP Release 18-10

FG2:Off

t

Process State

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• [Process](#page-8-4) **B** references [Machine States](#page-8-9) Startup and Running. It depends on the termination of [Process](#page-8-4) **A**, i.e. an [Execution Dependency](#page-8-11) has been

• [Process](#page-8-4) **C** references [Machine State](#page-8-9) Running only. It terminates when [Ma-](#page-8-9)

• [Process](#page-8-4) **E** references FG1:Running and FG2:Running. Because it references states of different [Function Groups](#page-8-5), it is required to use the same startup configuration ([StartupConfig](#page-92-1)) in all states to avoid sequence depen-

• [Process](#page-8-4) **F** references FG2:Running and FG2:Fallback. It has different startup configurations assigned to the two states, therefore it terminates at the

state transition and starts again, using a different startup configuration.

<span id="page-42-2"></span>reference simultaneously active states should be considered.

<span id="page-42-0"></span>[States](#page-8-9)) of the same or of different [Function Groups](#page-8-5).

System design and integration should ensure that enough resources are available on the machine at any time, i.e. the added resource consumption of all [Processes](#page-8-4) which

**[SWS\_EM\_01107] Function Group configuration** d [Execution Management](#page-8-1) shall obtain configuration of the [Function Group](#page-8-5) from the [Machine Manifest](#page-8-6) to set-up the [Function Group](#page-8-5) specific state management. c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

A proper system configuration requires that each [Process](#page-8-4) references in its Execution Manifest one or more [Function Group States](#page-8-10) (which can be [Machine](#page-8-9)

**[SWS\_EM\_01013] Function Group State** d [Execution Management](#page-8-1) shall support the execution of specific [Process](#page-91-0)es depending on the current [Function](#page-8-10) [Group States](#page-8-10), based on information provided in the [Execution Manifests](#page-8-8). c

Each [Process](#page-91-0) is assigned to one or several startup configurations ([StartupCon](#page-92-1)[fig](#page-92-1)), which each can define the startup behavior in one or several [Function Group](#page-8-10) [States](#page-8-10) (including [Machine States](#page-8-9)). For details see [\[3\]](#page-10-4). By parsing this information from the [Execution Manifests](#page-8-8), [Execution Management](#page-8-1) can determine which [Process](#page-91-0)es need to be launched if a specific [Function Group State](#page-8-10) is entered,

**[SWS\_EM\_01033] Process start-up configuration** d To enable a [Process](#page-91-0) to be launched in multiple [Function Group States](#page-8-10), [Execution Management](#page-8-1) shall be able to configure the [Process](#page-91-0) start-up on every [Function Group State](#page-8-10) change based on information provided in the [Execution Manifest](#page-8-8). c*[\(RS\\_EM\\_00009,](#page-16-4)*

**[SWS\_EM\_01109] Misconfigured Process instances** d In the event of a misconfigured system, [Execution Management](#page-8-1) shall not start an instance which does not

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-42-4"></span>reference at least one state. c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

[chine State](#page-8-9) Diagnostics is requested by [State Management](#page-8-7).

• [Process](#page-8-4) **D** references [Function Group State](#page-8-10) FG1:Running only.

configured, as described in [7.3.4.1](#page-32-0)

dent behavior.

*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-42-1"></span>and which startup parameters are valid.

<span id="page-42-3"></span>*[RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

43 of 107

**[SWS\_EM\_01110] Off States** d Each [Function Group](#page-8-5), except the [Function](#page-8-5) [Group](#page-8-5) "MachineState", has an Off State which shall be used by [Execution](#page-8-1) [Management](#page-8-1) as default [Function Group State](#page-8-10), if no other state is requested. c

[Processes](#page-8-4) reference in their [Execution Manifest](#page-8-8) the states in which they want to be executed. A state can be any [Function Group State](#page-8-10), including a [Machine](#page-8-9) [State](#page-8-9). For details see [\[3\]](#page-10-4), especially "Mode-dependent Startup Configuration" chapter

The arbitrary state change sequence as shown in Figure [7.7](#page-38-4) applies to state changes of any [Function Group](#page-8-5) - just replace "MachineState" by the name of the [Function](#page-8-5) [Group](#page-8-5). On receipt of the state change request, [Execution Management](#page-8-1) terminates no longer needed [Processes](#page-8-4) and then starts [Processes](#page-8-4) active in the new [Func](#page-8-10)[tion Group State](#page-8-10) before confirming the state change to [State Management](#page-8-7). For

Figure [7.9](#page-44-2) shows a simplified example for the interaction between different types of states, after the [State Management](#page-8-7) functional cluster has requested different [Func](#page-8-10)[tion Group States](#page-8-10) . One can see the state transitions of the [Function Group](#page-8-5) and the Process and Execution States of one [Process](#page-8-4) which references one state of this [Function Group](#page-8-5), ignoring possible delays and dependencies if several [Pro-](#page-8-4)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

and "Function Groups" chapter.

details see section [7.4.5.](#page-44-0)

<span id="page-43-0"></span>**7.4.4 State Interaction**

[cesses](#page-8-4) were involved.

44 of 107

**Process**

Process State

allocate resources

<span id="page-44-0"></span>**7.4.5 State Transition**

45 of 107

Start()

FG1 State

**FG1:State1** initial state of Function Group "FG1" (example)

**Idle** (Execution Manifest references FG1:State2)

Execute

schedule

Execution State

**Initializing** application data initialization

ReportExecutionState

create process Terminate

(Running)

Schedule

**Running** perform main functionality

<span id="page-44-2"></span>**Figure 7.9: Interaction between states**

[State Management](#page-8-7) can request to change one or several [Function Group](#page-8-10) [States](#page-8-10) (including the [Machine State](#page-8-9)) from [Execution Management](#page-8-1) by passing pairs of <Function Group><requested State> as parameters. In case of a [Machine](#page-8-9)

<span id="page-44-1"></span>**[SWS\_EM\_01026] State Change** d A state change request by [State Management](#page-8-7) shall lead to immediate state transitions and hereof a state change to the requested

— AUTOSAR CONFIDENTIAL —

[State](#page-8-9) change, the name of the [Function Group](#page-8-5) is "MachineState".

[Function Group States](#page-8-10). c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

**Running**

**Arbitration of input data (e.g. state requests, events) to determine current target states**

vehicle management, error management, diagnostics, authorized applications, etc.

ara::com

\*SetState\*(FG1, State2) return \*SetState\*(FG1, State3) (success)

State Transition State Transition

Terminate()

**Terminating** store data, free resources, exit

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ReportExecutionState (Terminating)

Terminate **Terminating**

*optional*

**FG1:State2 FG1:State3**

**Execution Management**

**State Management**

**Starting** process created, resources allocated

*State Transitions managed by EM*

*Process Lifecycle managed by EM*

AUTOSAR AP Release 18-10

return (success)

**Terminated** process resources freed

"waitpid" process terminated

confirm

trigger

[State Management](#page-8-7) can request multiple [Function Group State](#page-8-10) changes sequentially by issuing the next state change request after the last one has been successfully finished, or atomically within the same state change request, which leads to multiple coherent state changes. However, the following restriction applies to avoid undefined behavior while the state transitions are performed by [Execution Manage-](#page-8-1)

**[SWS\_EM\_01034] Deny State Change Request** d [Execution Management](#page-8-1) shall deny state change requests, that are received before all previously requested [Func](#page-8-10)[tion Group State](#page-8-10) transitions are completed. If a request is denied, [Execution](#page-8-1) [Management](#page-8-1) shall return an error code to the requester of the state transition. c

**[SWS\_EM\_02058] State Transition Timeout** d If a timeout is detected when stopping or starting [Processes](#page-8-4) at a state transition, [Execution Management](#page-8-1) shall return an error code to [State Management](#page-8-7) as the only user of the interface. c*[\(RS\\_EM\\_00101,](#page-17-6)*

This implies that the state change request blocks until the state transitions are com-

**[SWS\_EM\_02056] State Change Failed** d [Execution Management](#page-8-1) shall return an error code to [State Management](#page-8-7) when other or unspecified errors occur at a state

<span id="page-45-2"></span>**[SWS\_EM\_02057] State Change Successful** d When [Execution Management](#page-8-1) succeeds with the requested state transitions, a success code shall be returned to

A table that summarized the requirements of this section can be found in Appendix

means that a [Process](#page-91-0) has in its [Execution Manifest](#page-8-8) an aggregation from the [Process](#page-91-0) containing a [ModeDependentStartupConfig](#page-91-1) in the role [Process](#page-91-0).[mod](#page-92-0)[eDependentStartupConfig](#page-92-0) with an instanceRef to a [ModeDeclaration](#page-90-0) in the role [ModeDependentStartupConfig](#page-91-1).[machineMode](#page-91-3) or in the role [ModeDepen-](#page-91-1)

A *State* can be a [Machine State](#page-8-9) or any other [Function Group State](#page-8-10) dependent

*CurrentStates* is the collection of the [Function Group States](#page-8-10) of all configured [Function Groups](#page-8-5) at the point in time before one or several parallel state transitions

*RequestedStates* is the collection of the [Function Group States](#page-8-10) of all configured [Function Groups](#page-8-5) at the point in time when all ongoing state transitions are finished.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[dentStartupConfig](#page-91-1).[functionGroupMode](#page-91-4) that belongs to that *State*.

<span id="page-45-0"></span>[ment](#page-8-1):

*[RS\\_AP\\_00131\)](#page-15-0)*

[B.2.1.](#page-94-1)

start.

46 of 107

<span id="page-45-3"></span>*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-45-1"></span>pleted or until an error is detected.

transition. c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

In the following requirements, the term

on the used reference to a [ModeDeclaration](#page-90-0).

"the *Process* references a *State*"

[State Management](#page-8-7). c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

(Remember that new state change requests are rejected until this point in time, see

A *SingleReferenceProcess* references in its [Execution Manifest](#page-8-8) states of one [Function Group](#page-8-5) only. In Figure [7.8](#page-41-0) this would apply to all [Processes](#page-8-4) except [Pro-](#page-8-4)

A *MultiReferenceProcess* references in its [Execution Manifest](#page-8-8) states of more than one [Function Group](#page-8-5). In Figure [7.8](#page-41-0) this would apply to [Process](#page-8-4) **E**. As explained in section [7.4.3,](#page-40-1) different startup configurations are not permitted in this case.

On a state change [Execution Management](#page-8-1) is required to shutdown no longer active [Processes](#page-8-4) ([\[SWS\\_EM\\_01060\]](#page-46-0)). For shutdown the requirements of Section [7.3](#page-25-0) apply.

• has different aggregated [StartupOption](#page-93-2)s in the role [StartupConfig](#page-92-1).[star](#page-92-3)[tupOption](#page-92-3), referenced by the [ModeDependentStartupConfig](#page-91-1)s in the role

**–** with an instanceRef to the [ModeDeclaration](#page-90-0) in the role [ModeDepen](#page-91-1)[dentStartupConfig](#page-91-1).[machineMode](#page-91-3) or [ModeDependentStartupCon](#page-91-1)[fig](#page-91-1).[functionGroupMode](#page-91-4) that belongs to the referenced *CurrentState*,

**–** with an instanceRef to the [ModeDeclaration](#page-90-0) in the role [ModeDepen](#page-91-1)[dentStartupConfig](#page-91-1).[machineMode](#page-91-3) or [ModeDependentStartupCon](#page-91-1)[fig](#page-91-1).[functionGroupMode](#page-91-4) that belongs to the referenced *RequestedState*.

<span id="page-46-0"></span>**[SWS\_EM\_01060] Shutdown state change behavior** d

• references exactly one of the *CurrentStates*, and

• references exactly one of the *CurrentStates*, and

• references exactly one of the *RequestedStates*, and

[ModeDependentStartupConfig](#page-91-1).[startupConfig](#page-91-2)

• has a [Process State](#page-9-13) different than [Idle or Terminated]

• references none of the *RequestedStates*, and

For each *SingleReferenceProcess*, that

and

47 of 107

and, for each *MultiReferenceProcess*, that

• references at least one of the *CurrentStates*, and

• has a [Process State](#page-9-13) different than [Idle or Terminated]

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the [Process](#page-8-4) shall be shutdown. c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

• references none of the *RequestedStates*, and

[\[SWS\\_EM\\_01034\]](#page-45-0))

[cess](#page-8-4) **E**.

or

[Execution Management](#page-8-1) monitors the time required by the [Processes](#page-8-4) to terminate. The default value of the [Process](#page-8-4) termination timeout is defined by the system integrator in the [Machine Manifest](#page-8-6), see [TPS\_MANI\_03151]. This value may be overwritten for individual [Processes](#page-8-4) by defining the [Process](#page-8-4) termination timeout parameter

[Execution Management](#page-8-1) waits until the [Process State](#page-9-13) of all affected [Processes](#page-8-4)

[Execution Management](#page-8-1) shall monitor the time required by the [Processes](#page-8-4) to terminate – that is the [Process State](#page-9-13) of the [Process](#page-8-4) is Idle or Terminated. In case of a timeout ([TPS\_MANI\_03151]) the following set of actions shall be performed

• [Platform Health Management](#page-9-15) is notified about the timeout by using a

• The timeout condition is reported back to the requester of the State transition to notify that the State change request cannot be fulfilled, see [\[SWS\\_EM\\_02058\]](#page-45-3).

On a state change [Execution Management](#page-8-1) is required to start [Processes](#page-8-4) active in the new state. For startup the requirements of section [7.3](#page-25-0) apply ([\[SWS\\_EM\\_01066\]](#page-47-1)).

• has different aggregated [StartupOption](#page-93-2)s in the role [StartupConfig](#page-92-1).[star](#page-92-3)[tupOption](#page-92-3), referenced by the [ModeDependentStartupConfig](#page-91-1)s in the role

**–** with an instanceRef to the [ModeDeclaration](#page-90-0) in the role [ModeDepen](#page-91-1)[dentStartupConfig](#page-91-1).[machineMode](#page-91-3) or [ModeDependentStartupCon](#page-91-1)[fig](#page-91-1).[functionGroupMode](#page-91-4) that belongs to the referenced *CurrentState*,

**–** and with an instanceRef to the [ModeDeclaration](#page-90-0) in the role [ModeDepen](#page-91-1)[dentStartupConfig](#page-91-1).[machineMode](#page-91-3) or [ModeDependentStartupCon](#page-91-1)[fig](#page-91-1).[functionGroupMode](#page-91-4) that belongs to the referenced *RequestedState*.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

— AUTOSAR CONFIDENTIAL —

in the [Execution Manifest](#page-8-8), see [TPS\_MANI\_03150].

**[SWS\_EM\_01065] Shutdown state timeout monitoring behavior** d

Health Channel to initiate appropriate recovery actions.

<span id="page-47-0"></span>is Idle or Terminated.

by [Execution Management](#page-8-1):

c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

For each *SingleReferenceProcess*, that

and

48 of 107

or

<span id="page-47-1"></span>**[SWS\_EM\_01066] Start state change behavior** d

• references exactly one of the *RequestedStates*, and

• references exactly one of the *CurrentStates*, and

• references exactly one of the *RequestedStates*, and

[ModeDependentStartupConfig](#page-91-1).[startupConfig](#page-91-2)

• has a [Process State](#page-9-13) that is [Idle or Terminated]

and, for each *MultiReferenceProcess*, that

Idle Running Terminated

[Machine Manifest](#page-8-6), see [TPS\_MANI\_03149].

Idle Running Terminated

State

A

B

*[RS\\_AP\\_00131\)](#page-15-0)*

49 of 107

• references at least one of the *RequestedStates*, and

state change. Please see Figure [7.10](#page-48-1) for more details.

• has a [Process State](#page-9-13) that is [Idle or Terminated]

the [Process](#page-8-4) shall be started. c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

When starting new [Processes](#page-8-4), [Execution Management](#page-8-1) is obligated to perform dependency resolution. When doing so it may came across a configuration where [Process](#page-8-4) B depends on [Process](#page-8-4) A, but [Process](#page-8-4) A needs to be restarted during

FG2:Off FG2:Fallback Function Group 2

Process State

<span id="page-48-1"></span>**Figure 7.10: Dependency resolution during state change**

<span id="page-48-0"></span>**[SWS\_EM\_02245] Dependency resolution during state change** d [Execution](#page-8-1) [Management](#page-8-1) shall ensure that [Execution Dependency](#page-8-11) resolution is performed against the [Processes](#page-8-4) that are configured for *RequestedStates*. c*[\(RS\\_EM\\_00101,](#page-17-6)*

Please note that [\[SWS\\_EM\\_02245\]](#page-48-0) doesn't bring new functionality to state transition. It merely ensures that [\[SWS\\_EM\\_01060\]](#page-46-0) and [\[SWS\\_EM\\_01066\]](#page-47-1) are performed on [Process](#page-8-4) A, before [\[SWS\\_EM\\_01066\]](#page-47-1) is performed on [Process](#page-8-4) B. If this order is not ensured then [\[SWS\\_EM\\_02245\]](#page-48-0) could not be satisfied as [Process](#page-8-4) A will be a

[Execution Management](#page-8-1) monitors the time required by the [Processes](#page-8-4) to start. The default value of the [Process](#page-8-4) start-up timeout is defined by the system integrator in the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Process](#page-8-4) that is configured for *CurrentStates* and not for *RequestedStates*.

FG2:Running

AUTOSAR AP Release 18-10

t

dependency on process A "Running"

different StartupOptions

A B

[Execution Management](#page-8-1) waits until the [Process State](#page-9-13) of all affected [Processes](#page-8-4)

[Execution Management](#page-8-1) shall monitor the time required by the [Processes](#page-8-4) to reach the Running state. For definition of the [Process](#page-8-4) start-up timeout parameters in the

**[SWS\_EM\_01067] Confirm State Changes** d In case the [Processes](#page-8-4) report the Running state within the defined timeout interval ([TPS\_MANI\_03146]), [Execution](#page-8-1) [Management](#page-8-1) shall send a confirmation of the state change to the initiator of the state

**[SWS\_EM\_01068] Report start-up timeout** d In case of a timeout the following set of

• [Platform Health Management](#page-9-15) is notified about the timeout by using a

• The timeout condition is reported back to the requester of the State transition to notify that the State change request cannot be fulfilled, see [\[SWS\\_EM\\_02058\]](#page-45-3).

<span id="page-49-1"></span>**[SWS\_EM\_01028] Get State Information** d [Execution Management](#page-8-1) shall provide an interface to retrieve the current [Function Group State](#page-8-10) by passing a [Function](#page-8-5)

In case the current [Machine State](#page-8-9) shall be retrieved, the identifier of the "Ma-

As well as potentially returning the requested state information the interface to retrieve the current [Function Group State](#page-8-10) also returns information on whether or not the requested information can be provided. The possible responses are specified

**[SWS\_EM\_02044] State Change in Progress** d If [Execution Management](#page-8-1) performs a state transition of the [Function Group](#page-8-5) for which state information is requested, [Execution Management](#page-8-1) shall return to the requester of the state information that it's busy and cannot provide a current state. c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-49-5"></span>**[SWS\_EM\_02049] State Change Failed** d If the last state change of the [Function](#page-8-10) [Group State](#page-8-10), for which state information is requested, failed, then [Execution](#page-8-1) [Management](#page-8-1) shall return an error code to the requester of the state information. c

<span id="page-49-6"></span>**[SWS\_EM\_02050] State Information Success** d If [Execution Management](#page-8-1) can successfully provide the requested state information, [Execution Management](#page-8-1) shall

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-49-2"></span>[Execution Manifest](#page-8-8) see [TPS\_MANI\_03149].

actions shall be performed by [Execution Management](#page-8-1):

Health Channel to initiate appropriate recovery actions.

[Group](#page-8-5) identifier as parameter. c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-49-4"></span>by [\[SWS\\_EM\\_02044\]](#page-49-4), [\[SWS\\_EM\\_02049\]](#page-49-5) and [\[SWS\\_EM\\_02050\]](#page-49-6).

chineState" [Function Group](#page-8-5) has to be used.

<span id="page-49-3"></span>change. c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00131\)](#page-15-0)*

50 of 107

<span id="page-49-0"></span>**7.4.6 State Information**

is Running.

return a success code to the requester of the state information. c*[\(RS\\_EM\\_00101,](#page-17-6)*

A table that summarized the requirements of this chapter can be found in Appendix

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*[RS\\_AP\\_00131\)](#page-15-0)*

[B.2.2.](#page-95-0)

51 of 107

<span id="page-51-0"></span>**7.5 Application Recovery Actions**

[Execution Management](#page-8-1) is responsible for the state dependent management of [Process](#page-8-4) start/stop, so it has to have the special right to start and stop [Processes](#page-8-4).

The [Platform Health Management](#page-9-15) monitors [Processes](#page-8-4) and could trigger a [Re](#page-9-16)[covery Action](#page-9-16) in case any [Process](#page-8-4) behaves not within the specified parameters.

The [Recovery Actions](#page-9-16) are defined by the integrator based on the software architecture requirements for the [Platform Health Management](#page-9-15) and configured in the

**Figure 7.11: Adaptive Platform - Recovery Action Architecture**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-51-1"></span>**7.5.1 Overview**

[Execution Manifest](#page-8-8).

52 of 107

<span id="page-52-0"></span>**7.5.2 Process State Information**

<span id="page-52-1"></span>**7.5.2.1 Get Process States Information**

<span id="page-52-2"></span>**7.5.2.2 Process State Transition Event**

[ment](#page-9-15). c*[\(RS\\_EM\\_00013,](#page-16-7) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-52-3"></span>**7.5.3 Recovery Actions**

<span id="page-52-4"></span>**7.5.3.1 Process Restart**

complex.

53 of 107

<span id="page-52-5"></span>**7.5.3.2 Enter Safe State**

<span id="page-52-12"></span>**[SWS\_EM\_02076] Get Process States Information** d [Execution Management](#page-8-1) shall provide an inter functional cluster interface for [Platform Health Management](#page-9-15) to receive a list of all currently running [Process](#page-8-4)es. c*[\(RS\\_EM\\_00013,](#page-16-7) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-52-13"></span>**[SWS\_EM\_02077] Process State Transition Event** d [Execution Management](#page-8-1) shall call an inter functional cluster interface provided by [Platform Health Man-](#page-9-15)

<span id="page-52-6"></span>**[SWS\_EM\_01016] Process Restart** d [Execution Management](#page-8-1) shall provide an inter functional cluster interface to restart a specific [Process](#page-8-4) on the request from the

<span id="page-52-9"></span>**[SWS\_EM\_01062] Process Restart Behavior** d [Execution Management](#page-8-1) shall restart a specific [Process](#page-8-4) on the request from the [Platform Health Manage-](#page-9-15)

<span id="page-52-10"></span>**[SWS\_EM\_01063] Process Restart Failed** d [Execution Management](#page-8-1) shall return an error code to the requester of the [Process](#page-8-4) restart when the [Process](#page-8-4) restart could

<span id="page-52-11"></span>**[SWS\_EM\_01064] Process Restart Successful** d When [Execution Management](#page-8-1) succeeds with restarting the [Process](#page-8-4), a success code shall be returned to the re-

Remark: The Process Restart IFC API is a powerfull but also a critical API. The integrator should be sure about all consequences when using this API. Usually such an API could be used to restart the State Manager, all other scenarious might become

<span id="page-52-7"></span>**[SWS\_EM\_01018] Enter Safe State** d [Execution Management](#page-8-1) shall provide an inter functional cluster interface to force [Execution Management](#page-8-1) to switch to specific [Function Group States](#page-8-10) (which can include a [Machine State](#page-8-9)) on the request

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-52-8"></span>from the [Platform Health Management](#page-9-15). c*[\(RS\\_EM\\_00013,](#page-16-7) [RS\\_AP\\_00131\)](#page-15-0)*

[Platform Health Management](#page-9-15). c*[\(RS\\_EM\\_00013,](#page-16-7) [RS\\_AP\\_00131\)](#page-15-0)*

not be finished successfully. c*[\(RS\\_EM\\_00013,](#page-16-7) [RS\\_AP\\_00131\)](#page-15-0)*

quester of the [Process](#page-8-4) restart. c*[\(RS\\_EM\\_00013,](#page-16-7) [RS\\_AP\\_00131\)](#page-15-0)*

[agement](#page-9-15) to report [Process](#page-8-4) state changes. c*[\(RS\\_EM\\_00013,](#page-16-7) [RS\\_AP\\_00131\)](#page-15-0)*

**[SWS\_EM\_01061] Enter Safe State Behavior** d An Enter Safe State request shall stop any currently "ongoing" state transition and process the transition to the Safe State. [Execution Management](#page-8-1) shall ignore any incoming requests for "process restart" recovery action from [Platform Health Management](#page-9-15) and any state change request from [State Management](#page-8-7) after "Enter Safe State" received. c

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*[\(RS\\_EM\\_00013,](#page-16-7) [RS\\_AP\\_00131\)](#page-15-0)*

54 of 107

<span id="page-54-0"></span>**7.6 Deterministic Execution**

event-driven or cyclic; i.e. time-driven.

the behavior in the absence of errors.

given deadline (a point in time).

ways produces the same output.

depends on the system and on the safety goals.

calculation. For details see [7.6.2.](#page-56-0)

In real-time systems, deterministic execution often means, that a calculation of a given set of input data always produces a consistent output within a bounded time, i.e. the

In the context of [Execution Management](#page-8-1), the term "calculation" can apply to execution of a thread, a [Process](#page-8-4), or a group of [Processes](#page-8-4). The calculation can be

It is also worthwhile to note that determinism must be distinguished from other nonfunctional qualities like reliability or availability, which all deal in different ways with the statistical risk of failures. Determinism does not provide such numbers, it only defines

There are multiple elements in determinism and here we distinguish them as follows:

• Time Determinism: The output of the calculation is always produced before a

• Data Determinism: Given the same input and internal state, the calculation al-

• Full Determinism: Combination of Time and Data Determinism as defined above.

In particular, deterministic behavior is important for safety-critical systems, which may not be allowed to deviate from the specified behavior at all. Whether Time Determinism, or in addition Data Determinism is necessary to provide the required functionality

Expected use cases of the [AUTOSAR Adaptive Platform](#page-9-2) where such determinism

• Software Lockstep: To execute ASIL C/D applications with high computing performance demands, specific measures, such as software lockstep are required, due to high transient hardware error rates of high performance microprocessors. Software lockstep is a technique where the calculation is done redundantly through two different execution paths and the results are compared. To make the redundant calculations comparable, software lockstep requires a fully deterministic

• Reuse of verified software: The deterministic subsystem shows the same behavior on different platforms which satisfy the performance and resource needs of the subsystem, regardless of other differences in each environment, such as existence of unrelated applications. Examples include the different development and simulation platforms. Due to reproducible functional behavior, many results of testing, configuration and calibration of the subsystem are valid in each environment where the subsystem is deployed on and don't need to be repeated.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-54-1"></span>**7.6.1 Determinism**

behavior is reproducible.

is required include:

55 of 107

Each time a calculation is started, its results are guaranteed to be available before a specified deadline. To achieve this, sufficient and guaranteed computing resources (processor time, memory, service response times etc.) should be assigned to the software entities that perform the calculation. For more information on resources see

Non-deterministic "best-effort" [Processes](#page-8-4) can request guaranteed minimum resources for basic functionality, and additionally can have maximum resources specified for monitoring purposes. However, if Time Determinism is requested, the resources must be guaranteed at any time, i.e. minimum and maximum resources are identical.

If the assumptions for deterministic execution are violated, e.g. due to a deadline miss, this must be treated as an error and recovery actions must be initiated. In nondeterministic "best-effort" subsystems such deadline violations or other deviations from normal behavior sometimes can be tolerated and mitigated without dedicated error

Fully-Deterministic behavior additionally requires Data Determinism, however in many

For Data Determinism, each time a calculation is started, its results only depend on the input data. For a specific sequence of input data, the results always need to be exactly

A common approach to verify Data Determinism in a safety context is the use of lockstep mechanisms, where execution is done simultaneously through two different paths and the result is compared to verify consistency. Hardware lockstep means that the hardware has specific equipment to make this double-/multi-execution transparent. Software lockstep is another technique that allows providing a similar property without

Depending on the Safety Level, as well as the Safety Concept employed, software lockstep may involve executing multiple times the same software, in parallel or sequentially, but may also involve running multiple separate implementations of the same algorithm.

For Full Determinism, each time a calculation is started, its results are available before a specified deadline and only depend on the input data, i.e. both Time and Data

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-55-0"></span>**7.6.1.1 Time Determinism**

chapter [7.7.](#page-69-0)

management.

cases Time Determinism is sufficient.

the same, assuming the same initial internal state.

requiring the use of dedicated hardware.

<span id="page-55-1"></span>**7.6.1.2 Data Determinism**

<span id="page-55-2"></span>**7.6.1.3 Full Determinism**

56 of 107

Determinism must be guaranteed.

Currently, only Full Deterministic behavior of one [Process](#page-8-4) is supported. Determinism of a cluster of [Processes](#page-8-4) on one or even several machines needs extensions of the

Non-deterministic behavior may arise from different reasons; for example insufficient computing resources, or uncoordinated access of data, potentially by multiple threads running on multiple processor cores. The order in which the threads access such data

A fully deterministic calculation must be designed, implemented and integrated in a way such that it is independent of processor load caused by other functions and calculations, sporadic unrelated events, race conditions, deviating random numbers etc., i.e. for the same input and initial conditions it always produces the same result within

As explained in [7.6.1,](#page-54-1) future systems need high computing performance in combination with high ASIL safety goals. In this chapter we specify mechanisms which support deterministic multithread execution to support high performance software lockstep so-

• Safety goals for Highly Automated Driving (HAD) systems can be up to ASIL D.

• High Performance Computing (HPC) demands can only be met by non automotive-grade, e.g. consumer electronics (CE), microprocessors, which have high transient hardware error rates compared to automotive-grade microcontrollers. Most likely no such microprocessor is available for ASIL above B, at

• To deal with high error rates, ASIL C/D HAD applications require specific measures, in particular software lockstep, where execution is done redundantly

• To make these redundant calculations comparable, software lockstep requires a

• To meet HPC demands, highly predictable and reliable multi-threading must be

Figure [7.12](#page-57-0) shows a simplified example for a possible software lockstep architecture.

Two redundant [Processes](#page-8-4), which run in an internal cycle, get in each cycle the same input data via regular interfaces of [Communication Management](#page-8-3) and produce (in

[Execution Management](#page-8-1) provides [DeterministicClient](#page-9-17) APIs to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the absence of errors) the same results, due to full deterministic execution.

through two different paths and the result is compared to detect errors.

[Communication Management](#page-8-3), which have not been specified yet.

will affect the result, which makes it non-deterministic ("race condition").

<span id="page-56-0"></span>**7.6.2 Redundant Deterministic Execution**

lutions. Here are some additional rationales behind it:

least for the parts relevant to the design.

fully deterministic calculation as defined in [7.6.1.3.](#page-55-2)

a given time.

supported

57 of 107

random numbers. In case of software lockstep, the [DeterministicClient](#page-9-17) interacts with an optional software lockstep framework to ensure identical behavior of the redundantly executed [Processes](#page-8-4). [DeterministicClient](#page-9-17) interacts with [Commu-](#page-8-3)

For each execution cycle, the software lockstep framework synchronizes input data in cooperation with [Communication Management](#page-8-3), makes sure that random numbers and activation time stamps are identical for the redundantly executed [Processes](#page-8-4), synchronizes triggering of execution, and compares the output to detect failures (e.g. transient processor core or memory errors due to radiation) in one of the redundant [Processes](#page-8-4). This infrastructure layer can span over multiple hardware instances and

Details of the software lockstep framework are out of scope of the Adaptive Platform specification. The interaction with [DeterministicClient](#page-9-17) and [Communication](#page-8-3) [Management](#page-8-3) depends on hardware architecture and specific platform design and is a USP of platform providers; so this can only be partly specified in later releases.

user process

input data output data

synchronization with activation cycle

**DeterministicClient**

**software lockstep framework synchronize input and redundant execution, compare output**

<span id="page-57-0"></span>**redundant** user process

**Figure 7.12: Software Lockstep in a typical data flow processing**

In case of restart of one of the [Processes](#page-8-4) as an error recovery action due to errors detected when comparing the results, the internal states (i.e. internal memory) need to be resynchronized. To do so, both redundant [Processes](#page-8-4) might need to be re-

The [AUTOSAR Adaptive Platform](#page-9-2) needs to provide some library functions to support redundant deterministic execution with sufficient isolation. The library functions

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**DeterministicClient**

synchronization with activation cycle

**Communication Management** 

**Communication Management**

Figure [7.13](#page-58-0) zooms into one of the redundantly executed [Processes](#page-8-4).

([DeterministicClient](#page-9-17)) run in the context of the user [Process](#page-8-4).

[nication Management](#page-8-3) to synchronize data handling with cycle activation.

is implementation specific.

details not yet specified

58 of 107

initialized or even restarted.

data flow

user process producing data

AUTOSAR AP Release 18-10

user process consuming data

RunWorkerPool()

worker

GetActivationTime() GetNextActivationTime()

worker

Register worker

no interaction

worker

worker

GetRandom()

RunWorkerPool()

**DeterministicClient provide activation cycle control, worker pool, random numbers, activation time**

access input data synchronization with publish output data

activation cycle

**Communication Management service registration and discovery, provide stable input data, receive output data**

<span id="page-58-0"></span>**Figure 7.13: Cyclic Deterministic Execution**

Cyclic [Process](#page-8-4) behavior is controlled by a wait point API. The API returns a code to control the process mode (register services/ service discovery/ init/ run/ terminate). The execution is triggered by the [DeterministicClient](#page-9-17), depending on a defined period or on received events. Within a [Process](#page-8-4), all input data is available via ara::com (polling-based access only) when execution starts and is stable over one execution

The workload can be deployed to a worker pool API, which allows deterministic execution of a set of container elements (e.g. data sets), which are processed in parallel by the same runnable object (i.e. application function). The runnable object is not allowed to exchange any information while it is running, i.e. it doesn't access data which can be altered by other instances of the runnable object to avoid race conditions. The runnable object instances can physically run in parallel or sequentially in any order. For details

Additional [DeterministicClient](#page-9-17) APIs provide random numbers and activiation time stamps. Common HAD algorithms use particle filters which require random numbers. If used from within the worker pool, the random numbers are assigned to specific container elements to allow deterministic redundant execution. The activation time stamps don't change until the [Process](#page-8-4) reaches its next wait point. For deterministic redundant execution, random number seeds and time stamps need to be synchronized.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ara::com ara::com

details not yet specified

**user process**

WaitForNextActivation()

cycle. For details see [7.6.3.1.](#page-60-0)

For details see [7.6.3.3](#page-64-0) and [7.6.3.4.](#page-64-1)

see [7.6.3.2.](#page-62-0)

59 of 107

Terminate

Run

Service Discovery Init

Services

AUTOSAR AP Release 18-10

workers joining

At the end of the execution cycle, the [Process](#page-8-4) returns to the wait point and waits for

The APIs of [DeterministicClient](#page-9-17) are standardized and provide abstraction of the application deployment on the actual hardware. The implementation is vendor specific and needs to be configured at integration time individually for each [Process](#page-8-4) which

Different variants of the [DeterministicClient](#page-9-17) might work in a software lockstep environment or stand-alone, to support cyclic execution and deterministic worker pools.

**Figure 7.14: Deterministic Execution Interface**

This section describes the APIs shown in Figure [7.13,](#page-58-0) and how they need to be used by a [Process](#page-8-4) to execute deterministically, so the [Process](#page-8-4) can be transparently inte-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-59-0"></span>**7.6.3 Cyclic Deterministic Execution**

grated into a software lockstep environment.

60 of 107

the next activation.

uses it.

<span id="page-60-0"></span>**7.6.3.1 Control of Cyclic Execution**

*[\(RS\\_EM\\_00052,](#page-16-8) [RS\\_AP\\_00131\)](#page-15-0)*

wait for the next activation.

[Client::WaitForNextActivation](#page-82-4).

<span id="page-60-2"></span>[cesses](#page-8-4) in case they are executed redundantly.

ter each of the following sequential steps:

budget needs to be assigned.

assigned.

61 of 107

no dedicated budget needs to be assigned.

[7.6.3.5\)](#page-65-0) needs to be assigned to the "Init" cycle.

<span id="page-60-1"></span>execution of the main thread code within a [Process](#page-8-4).

[Execution Management](#page-8-1) provides an API to trigger and control recurring, i.e. cyclic

**[SWS\_EM\_01301] Cyclic Execution** d [Execution Management](#page-8-1) shall provide a blocking wait point API [DeterministicClient::WaitForNextActivation](#page-82-4). c

After the [Process](#page-8-4) has been started by [Execution Management](#page-8-1), it reports [ExecutionState](#page-78-5) [kRunning](#page-78-6) (see [7.3.1\)](#page-25-1) and calls [Deterministic-](#page-82-4)

The [Process](#page-8-4) executes one cycle when [Deterministic-](#page-82-4)[Client::WaitForNextActivation](#page-82-4) returns and then calls the API again to

A return value controls the internal lifecycle (e.g. init, run, terminate) of the [Process](#page-8-4), see Figure [7.13.](#page-58-0) The return codes are used to synchronize the behavior of two [Pro-](#page-8-4)

**[SWS\_EM\_01302] Cyclic Execution Control** d [Deterministic-](#page-82-4)[Client::WaitForNextActivation](#page-82-4) shall return a code to control the execution mode of the calling [Process](#page-8-4). Possible codes are kRegisterServices, kServiceDiscov-

The [Process](#page-8-4) returns to [DeterministicClient::WaitForNextActivation](#page-82-4) af-

**Register Services** – The [Process](#page-8-4) registers its communication services, i.e. the ser-

**Service Discovery** – The [Process](#page-8-4) does communication service discovery. This

**Init** – The [Process](#page-8-4) initializes its internal data structures. The worker pool (see

**Run** – The [Process](#page-8-4) performs one cycle of its normal cyclic execution. This can be

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

vices it offers via [Communication Management](#page-8-3). This should be the only occasion for performing service registering. No other functionality should be performed in this step to limit resource consumption and runtime, so no dedicated

should be the only occasion for performing service discovery, except a service needs to be replaced later (see ([\[SWS\\_EM\\_01304\]](#page-61-1)). No other functionality should be performed in this step to limit resource consumption and runtime, so

[7.6.3.2\)](#page-62-0) can be accessed once or several time sequentially. A budget (see

repeated indefinitely. The worker pool (see [7.6.3.2\)](#page-62-0) can be accessed once or several times sequentially within a cycle. A budget (see [7.6.3.5\)](#page-65-0) needs to be

ery, kInit, kRun, and kTerminate. c*[\(RS\\_EM\\_00052,](#page-16-8) [RS\\_AP\\_00131\)](#page-15-0)*

**Terminate** – The [Process](#page-8-4) prepares to terminate. The actual termination is performed

<span id="page-61-0"></span>**[SWS\_EM\_01303] Cyclic Execution Control Sequence** d The return code of [Deter](#page-82-4)[ministicClient::WaitForNextActivation](#page-82-4) shall follow this sequence: kRegisterServices, kServiceDiscovery, kInit, kRun, and kTerminate. Only the code kRun can

<span id="page-61-1"></span>**[SWS\_EM\_01304] Service Modification** d In case a service which is accessed by the [Process](#page-8-4) needs to be replaced (e.g. due to unavailability) while the kRun cycles are executed, [DeterministicClient::WaitForNextActivation](#page-82-4) shall return kServiceDiscovery once immediately after [Deterministic-](#page-82-4)[Client::WaitForNextActivation](#page-82-4) is called, and then continue with the normal

The service discovery update needs to be triggered by [Communication Manage](#page-8-3)[ment](#page-8-3) in an implementation specific way. Because the service discovery update runs in addition to the kRun execution within a kRun cycle, the worst case execution time estimation and budget assignment need to consider that kRun and kServiceDiscovery

The point in time when [DeterministicClient::WaitForNextActivation](#page-82-4) returns with kRegisterServices, kServiceDiscovery, kInit, kRun (first kRun cycle only, otherwise see below) or kTerminate is implementation specific. In case of redundant

The activation behavior of the kRun-cycles can be realized by [Execution Manage](#page-8-1)[ment](#page-8-1) together with the [Communication Management](#page-8-3) as required by the safety con-

• Periodic activation means that [Deterministic-](#page-82-4)[Client::WaitForNextActivation](#page-82-4) returns periodically based on a defined

• Event-triggered activation means that [Deterministic-](#page-82-4)[Client::WaitForNextActivation](#page-82-4) returns based on the communicationevent-triggers that are configured for the [Process](#page-8-4) from the outside via [Communication Management](#page-8-3), e.g. by external units, events generated due to the arrival of data or timer events. Details are out of scope of the Adaptive

<span id="page-61-2"></span>**[SWS\_EM\_01351] Execution Cycle Time** d [Deterministic-](#page-82-4)[Client::WaitForNextActivation](#page-82-4) shall return with kRun when a configurable cycle time "cycleTimeValue" (see [DeterministicClient](#page-87-4)) has been reached since the last return with kRun (except the kRun-cycle needs to be interrupted or terminated by the implementation specific activation control). c*[\(RS\\_EM\\_00052,](#page-16-8) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-61-3"></span>**[SWS\_EM\_01352] Execution Cycle Timeout** d If the [Process](#page-8-4) calls [Determinis](#page-82-4)[ticClient::WaitForNextActivation](#page-82-4) within a kRun cycle after the configured [c](#page-9-15)ycle time "cycleTimeValue" has been exceeded since the last activation, [Platform](#page-9-15)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

might run sequentially within the configured execution cycle time (see below).

be returned repeatedly, i.e. more than once. c*[\(RS\\_EM\\_00052,](#page-16-8) [RS\\_AP\\_00131\)](#page-15-0)*

according to [\[SWS\\_EM\\_01005\]](#page-26-4), see section [7.3.2.](#page-26-0)

kRun cycle. c*[\(RS\\_EM\\_00052,](#page-16-8) [RS\\_AP\\_00131\)](#page-15-0)*

execution, the sequences need to be synchronized.

period.

62 of 107

Platform specification.

cept. Execution can be triggered via two distinct mechanisms.

[Health Management](#page-9-15) shall be notified about the timeout to initiate appropriate recov-

<span id="page-62-3"></span>**[SWS\_EM\_01353] Event-triggered Cycle Activation** d If the configured cycle time "cycleTimeValue" is zero, [DeterministicClient::WaitForNextActivation](#page-82-4) shall be triggered by [Communication Management](#page-8-3) to start the next kRun cycle. The trigger conditions are implementation specific and evaluated by [Communication](#page-8-3)

This cyclic behavior can be used in a software lockstep environment to initialize and trigger execution of redundant [Processes](#page-8-4) and compare the results after a cycle has finished. For redundant execution, the execution behavior and its budget (activation timing, computing time, computing resources) should be explicitly visible at integration

[Execution Management](#page-8-1) together with [Communication Management](#page-8-3) initiates service discovery so that in total the behavior is deterministic. Optionally, e.g. if necessary for a software lockstep implementation, all input data as received via [Communi](#page-8-3)[cation Management](#page-8-3) should be available when a cycle starts and guaranteed to be

<span id="page-62-1"></span>**[SWS\_EM\_01305] Worker Pool** d [Execution Management](#page-8-1) shall provide a blocking API [DeterministicClient::RunWorkerPool](#page-83-4) to run a deterministic worker pool to be used within the [Process](#page-8-4) execution cycle. c*[\(RS\\_EM\\_00053,](#page-17-7) [RS\\_AP\\_00131\)](#page-15-0)*

The worker pool is triggered by the main-thread of the [Process](#page-8-4) in a sequential order. DeterministicClient::RunWorkerPool is blocking and therefore there is no parallelism between the main-thread and the worker pool. The user [Process](#page-8-4) is not allowed to create threads on its own by using normal POSIX mechanisms to avoid the risk of

[DeterministicClient::RunWorkerPool](#page-83-4) registers a "worker" runnable object, along with its parameter object. The parameter contains a set of objects, which are processed in parallel by the same runnable object invoked from multiple workers (e.g. based on POSIX threads) in the pool (see Figure [7.15\)](#page-63-0). This means, the deterministic worker pool is used to process a set of container elements, which are the parameters to the worker. Each element in the container represents a job to be computed. The deterministic distribution of the elements to individual workers is done by using the

**[SWS\_EM\_01306] Processing Container Objects** d [Deterministic-](#page-83-4)[Client::RunWorkerPool](#page-83-4) shall sequentially (using the iterator of input parameter "container") call a method workerRunnable(...) (input parameter "runnableObj") on every element of "container", by using a worker pool of size "numberOfWorkers". c

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ery actions. c*[\(RS\\_EM\\_00052,](#page-16-8) [RS\\_AP\\_00131\)](#page-15-0)*

[Management](#page-8-3). c*[\(RS\\_EM\\_00052,](#page-16-8) [RS\\_AP\\_00131\)](#page-15-0)*

deterministically consistent.

inducing indeterministic behavior.

*[\(RS\\_EM\\_00053,](#page-17-7) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-62-0"></span>**7.6.3.2 Worker Pool**

<span id="page-62-2"></span>container iterator.

63 of 107

time to configure [Execution Management](#page-8-1) accordingly.

2

nd set of container elements

The implementation and size of the worker pool (i.e. number of threads) is hidden from the user. The Integrator decides about the size and the implementation and configures a parameter "numberOfWorkers" (see [DeterministicClient](#page-87-4)). The distribution of

> <span id="page-63-0"></span>worker runnable object

**Figure 7.15: Worker Pool Usage**

If the number of required container elements exceeds the number of workers (threads) in the deterministic worker pool, [Execution Management](#page-8-1) can use the worker pool several times sequentially (with unrestricted interleaving), which shall be transparent

To achieve Data Determinism, the parallel workers need to satisfy certain implementation properties, e.g. no exchange of data is allowed between the instances of the runnable object which are processed by the workers. For details see [\[10\]](#page-10-11). Other, more complex solutions which allow interaction between the workers would be possible, but they increase complexity, reduce utilization and transparency, and are error-prone re-

The worker pool runs within the [Process](#page-8-4) context of the caller of this API. It is designed as part of [Execution Management](#page-8-1) to guarantee the deterministic behavior by incor-

porating it in the [DeterministicClient::WaitForNextActivation](#page-82-4) cycle.

An example for the implementation of a worker runnable object can be found in [\[10\]](#page-10-11).

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the worker threads to processor cores is left to the Operating System.

iterator

1 st set of container elements

worker pool worker worker worker worker

parameter object (container)

to the user of the worker pool.

garding the deterministic behavior.

64 of 107

The aim is to abstract the data processing as far as possible, irrespective of the actual number of available parallel execution paths. Example: a task with N similar subtasks (e.g. N Kalman-filters). The task is assigned to the worker pool and the worker pool processes it using a given worker runnable object (in this example the worker runnable

The worker pool cannot be used to process multiple different tasks in parallel. The use of multiple potentially different explicit functions (worker runnable objects) could add unnecessary complexity and can lead to extremely heterogeneous runtime utilization, as each worker may have different computing time. This would complicate the planning

<span id="page-64-2"></span>**[SWS\_EM\_01308] Random Numbers** d [Execution Management](#page-8-1) shall provide an API [DeterministicClient::GetRandom](#page-83-5) which provides "Deterministic" random numbers. 'Deterministic" means, that the provided random numbers are identical for [Processes](#page-8-4) which are executed redundantly, including within runnable objects being processed by a worker pool (see [\[SWS\\_EM\\_01305\]](#page-62-1)). c*[\(RS\\_EM\\_00053,](#page-17-7)*

If used from within [DeterministicClient::RunWorkerPool](#page-83-4), the random numbers are assigned to specific container elements, using the container iterator, to allow

The provision of the seeds for the pseudo random numbers generation is designed as part of [Execution Management](#page-8-1) to guarantee the deterministic behavior by incorpo-

Implementations of [DeterministicClient](#page-9-17) which do not need to support redundant

The deterministic user [Process](#page-8-4) might need timing information while cyclically (see [7.6.3.1\)](#page-60-0) processing its input data in the kRun cycle. The used time value may have an influence on the calculated results. Therefore, [Execution Management](#page-8-1) returns deterministic timestamps that represent the points in time when the current cycle was activated and when the next cycle will be activated, if this value is known. The timestamps are required to be identical for [Processes](#page-8-4) which are executed redundantly, e.g.

**[SWS\_EM\_01310] Get Activation Time** d [Execution Management](#page-8-1) shall provide an API [DeterministicClient::GetActivationTime](#page-84-3) which provides a deterministic timestamp that represents the point in time when the current kRun cycle was activated by [DeterministicClient::WaitForNextActivation](#page-82-4) (see

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

rating it in the [DeterministicClient::WaitForNextActivation](#page-82-4) cycle.

execution can provide standard random numbers without specific properties.

of resource deployment, which is necessary for black-box integration.

object would be the Kalman-filter).

<span id="page-64-0"></span>**7.6.3.3 Random Numbers**

deterministic redundant execution.

<span id="page-64-3"></span>in a lockstep environment (see [7.6.2\)](#page-56-0).

<span id="page-64-1"></span>**7.6.3.4 Time Stamps**

65 of 107

*[RS\\_AP\\_00131\)](#page-15-0)*

[\[SWS\\_EM\\_01301\]](#page-60-1)). Deterministic means, that the timestamps are identical for [Pro](#page-8-4)[cesses](#page-8-4) which are executed redundantly. Subsequent calls within a cycle shall always

<span id="page-65-1"></span>**[SWS\_EM\_01311] Activation Time Unknown** d If [Deterministic-](#page-84-3)[Client::GetActivationTime](#page-84-3) is called from outside a kRun cycle, [Execution](#page-8-1)

<span id="page-65-2"></span>**[SWS\_EM\_01312] Get Next Activation Time** d [Execution Management](#page-8-1) shall provide an API [DeterministicClient::GetNextActivationTime](#page-85-2) which provides a deterministic timestamp that represents the point in time when the next kRun cycle will be activated by [DeterministicClient::WaitForNextActivation](#page-82-4) (see [\[SWS\\_EM\\_01301\]](#page-60-1)). Deterministic means, that the timestamps are identical for [Pro](#page-8-4)[cesses](#page-8-4) which are executed redundantly. Subsequent calls within a cycle shall always

<span id="page-65-3"></span>**[SWS\_EM\_01313] Next Activation Time Unknown** d In case the next activation time is not known when calling [DeterministicClient::GetNextActivationTime](#page-85-2), e.g. because of non-equidistant event-triggered activation, [Execution Management](#page-8-1)

To ensure Time Determinism (see [7.6.1.1\)](#page-55-0), i.e. to make sure that a cyclic deterministic execution within a [Process](#page-8-4) (see [7.6.3.1\)](#page-60-0) is finished at a given deadline we need:

• The integrator needs to assign appropriate resources to the [Process](#page-8-4).

now out of scope of the Adaptive Platform specification.

• [Execution Management](#page-8-1) supports deterministic multithreading to meet high

• The integrator needs to assign appropriate scheduling policies. Details and options other than standard POSIX scheduling policies (see [\[SWS\\_EM\\_01014\]](#page-73-1)) heavily depend on the used Operating System, are vendor specific, and are for

• The integrator needs to configure deadline monitoring, possibly execution budget monitoring, and appropriate recovery actions in case of violations. For more

To make sure that all [Processes](#page-8-4) which use the [DeterministicClient](#page-9-17) APIs get enough computing resources and can finish their cycle in time, it is in particular important to know when the worker pool ([Deterministic-](#page-83-4)[Client::RunWorkerPool](#page-83-4)) is needed within a kInit and kRun [Deterministic-](#page-82-4)[Client::WaitForNextActivation](#page-82-4) cycle. Also, a good computing resource utilization can only be achieved if usage of the workers (i.e. of available cores) can be distributed evenly over time. If the application code is known to the integrator, it should not be a problem to analyze the behavior and configure the system accordingly.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[Management](#page-8-1) shall return kNotAvailable. c*[\(RS\\_EM\\_00053,](#page-17-7) [RS\\_AP\\_00131\)](#page-15-0)*

return the same value. c*[\(RS\\_EM\\_00053,](#page-17-7) [RS\\_AP\\_00131\)](#page-15-0)*

return the same value. c*[\(RS\\_EM\\_00053,](#page-17-7) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-65-0"></span>**7.6.3.5 Real-Time Resources**

performance demand, see [7.6.3.2](#page-62-0)

details on resources see [7.7.](#page-69-0)

66 of 107

shall return kNotAvailable. c*[\(RS\\_EM\\_00053,](#page-17-7) [RS\\_AP\\_00131\)](#page-15-0)*

However, if third party "black box" applications are delivered for integration, their resource demands need to be described in a standardized way, so the integrator has a rough idea about the distribution of resource consumption within a [Deterministic-](#page-82-4)

To describe budget needs within the kInit and kRun cycle, we use a normalized value [NormalizedInstruction](#page-91-5) to specifiy runtime consumption on the target system.

[NormalizedInstruction](#page-91-5) does not reflext the actual number of code instructions,

The following parameters ([DeterministicClientResource](#page-88-1), see [TPS\_MANI\_01200] in [\[3\]](#page-10-4)) are relevant for describing the computing time budget

The parameters are needed to be specified twice per [Process](#page-8-4) which uses [Deter](#page-9-17)[ministicClient](#page-9-17), once for the kInit cycle and once for the kRun cycles ([Determin-](#page-88-2)

This is the normalized runtime consumption on the target system within one cycle, assuming the "worst-case" runtime where the workers would be executed

Defines how much faster the calculations within one cycle can be finished if *numberOfWorkers* (see [7.6.3.2\)](#page-62-0) are physically available, i.e. if enough cores were

This is the normalized sequential runtime at the beginning of the cycle (which mostly cannot be parallelized), before the main usage of the worker pool starts.

This is the normalized sequential runtime at the end of the cycle (which mostly

cannot be parallelized), after the main usage of the worker pool has ended.

The [Process](#page-8-4) uses the worker pool mainly in the middle of the cycle. The first 100 (normalized) instructions are mostly sequential, the next 275 instructions have a benefit when using the worker pool, and the last 125 instructions are mostly sequential again.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

available on the machine to perform parallel execution of all workers.

needs of a [Process](#page-8-4) which uses [DeterministicClient::RunWorkerPool](#page-83-4).

[NormalizedInstruction](#page-91-5) = runtime in sec \* clock frequency in Hz

but allows the description of comparative resource needs.

[isticClientResourceNeeds](#page-88-2), and [TPS\_MANI\_01199]).

• *speedup* = sequental runtime / parallelized runtime

• *sequentialInstructionsBegin* [NormalizedInstructions]

• *sequentialInstructionsEnd* [NormalizedInstructions]

The average speedup, over the complete 500 instructions is 1.3.

• *numberOfInstructions* [NormalizedInstructions]

sequentially.

**Examples**

**Example 7.4**

67 of 107

[Client::WaitForNextActivation](#page-82-4)-cycle.

end of cycle

end of cycle

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

NormalizedInstructions

thread

• *numberOfInstructions* = 500

• *sequentialInstructionsBegin* = 100

• *sequentialInstructionsEnd* = 125

100

• *numberOfInstructions* = 200

• *sequentialInstructionsBegin* = 200

• *sequentialInstructionsEnd* = 0

• *numberOfWorkers* = 2

0 375 500

0 200

**Figure 7.17: No benefit from worker pool**

— AUTOSAR CONFIDENTIAL —

main thread

workers main

**Figure 7.16: Worker pool used in middle of cycle**

The [Process](#page-8-4) runs sequentially throughout most of the cycle and does not benefit in using the worker pool, i.e. the overhead of using the worker pool compensates the

• *numberOfWorkers* = 2

main thread

• *speedup* = 1.3

begin of cycle

**Example 7.5**

parallelization gain.

• *speedup* = 1

begin of cycle

**Example 7.6**

68 of 107

AUTOSAR AP Release 18-10

NormalizedInstructions

end of cycle

NormalizedInstructions

The [Process](#page-8-4) fully utilizes the worker pool throughout the cycle.

0 200

**Figure 7.18: Full utilization of worker pool**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

workers

• *numberOfInstructions* = 200

• *sequentialInstructionsBegin* = 0

• *sequentialInstructionsEnd* = 0

• *numberOfWorkers* = 3

• *speedup* = 2.9

begin of cycle

69 of 107

Despite the correct behavior of a particular [Adaptive Application](#page-9-3) in the system, it is important to ensure any potentially incorrect behavior, as well as any unforeseen interactions cannot cause interference in unrelated parts of the system [\[RS\\_EM\\_00002\]](#page-16-9). As [AUTOSAR Adaptive Platform](#page-9-2) also strives to allow consolidation of several functions on the same machine, ensuring Freedom From Interference is a key property to

However, [AUTOSAR Adaptive Platform](#page-9-2) cannot support all mechanisms as described in this overview chapter in a standardized way, because the availability highly

In addition, it is important to consider that [Execution Management](#page-8-1) is only responsible for the correct configuration of the [Machine](#page-9-6). However, enforcing the associated restrictions is usually done by either the [Operating System](#page-8-2) or another [Applica-](#page-9-1)

Some mechanisms that could be standardized will not yet be defined in this release.

This section provides an overview on resource assignment to [Processes](#page-8-4). The re-

Other resources like persistent storage or I/O usage are also relevant, but are currently

• Minimum resources, which need to be guaranteed so the process can reach its

• Maximum resources, which might be temporarily needed and shall not be ex-

The Application developer should know how much memory (RAM) and computing resources the [Processes](#page-8-4) need to perform their tasks within a specific time. This needs to be specified in the Application description (which can be the preintegration stage of the [Execution Manifest](#page-8-8)) which is handed over to the integrator. Additional constraints like a deadline for finishing a specific task, e.g.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

In general, we need to distinguish between two resource demand values:

<span id="page-69-0"></span>**7.7 Resource Limitation**

depends on the used Operating System.

[tion](#page-9-1) like the Persistency service.

<span id="page-69-1"></span>**7.7.1 Resource Configuration**

out of scope for this specification.

• Application Developer

70 of 107

• CPU time

sources considered in this specification are:

• RAM (e.g. for code, data, thread stacks, heap)

Running state and perform its basic functionality.

cycle time, will usually also be configured here.

ceeded at any time, otherwise an error can be assumed.

The following stakeholders are involved in resource management:

maintain.

However, the exact requirements may depend on the specific use case, e.g.

might vary within a range.

to be considered here.

steps have to be considered:

functional requirements.

group of [Processes](#page-8-4).

[7.7.3.1.](#page-72-1)

71 of 107

context.

• Integrator

**–** The RAM consumption might depend on the intended use, e.g. a video filter might be configurable for different video resolutions, so the resource needs

**–** The computing power required depends on the processor type. i.e. the resource demands need to be converted into a computing time on that specific hardware. Possible parallel thread execution on different cores also needs

Therefore, while the Application developer should be able to bring estimates regarding the resource consumption, a precise usage cannot be provided out of

The integrator knows the specific platform and its available resources and constraints, as well as other applications which may run at the same time as the [Processes](#page-8-4) to be configured. The integrator should assign available resources to the applications which can be active at the same time, which is closely related to [State Management](#page-8-7) configuration, see section [7.4.](#page-36-0) If not enough resources are available at any given time to fulfill the maximum resource needs of all running [Processes](#page-8-4), assuming they are actually used by the [Processes](#page-8-4), several

**–** Assignment of resource criticality to [Processes](#page-8-4), depending on safety and

**–** Depending on the Operating System, maximum resources which cannot be exceeded by design (e.g. Linux cgroups) can be assigned to a process or a

**–** A scheduling policy has to be applied, so threads of [Processes](#page-8-4) with high criticality get guaranteed computing time and finish before a given deadline, while threads of less critical [Processes](#page-8-4) might not. For details see section

**–** If the summarized maximum RAM needs of all [Processes](#page-8-4), which can be running in parallel at any given time, exceeds the available RAM, this cannot be solved easily by prioritization, since memory assignment to low critical [Processes](#page-8-4) cannot just be removed without compromising the [Process](#page-8-4). However, it should be ensured that [Processes](#page-8-4) with high criticality have ready access to their maximum resources at any time, while lower criticality [Processes](#page-8-4) need to share the remaining resources. For details see [7.7.3.4.](#page-74-0)

Based on the above, all the resource configuration elements are to be configured during platform integration, most probably by the Integrator. To group these configuration elements, we define a [ResourceGroup](#page-8-13). It may have several properties configured to enable restricting [Applications](#page-9-1) running in the group. Subsequently, each [Process](#page-8-4)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

is required to belong to a [ResourceGroup](#page-8-13), clarifying how the [Application](#page-9-1) will be

**[SWS\_EM\_02102] Memory control** d [Execution Management](#page-8-1) shall configure the maximum amount of RAM available globally for all [Processes](#page-8-4) belonging to each [Re](#page-8-13)[sourceGroup](#page-8-13) when defined in the configuration, before loading a [Process](#page-8-4) from this

If a [ResourceGroup](#page-8-13) does not have a configured RAM limit, then the [Processes](#page-8-4) are

**[SWS\_EM\_02103] CPU usage control** d [Execution Management](#page-8-1) shall configure the maximum amount of CPU time available globally for all [Processes](#page-8-4) belonging to each [ResourceGroup](#page-8-13) when defined in the configuration, before loading a [Process](#page-8-4)

If [ResourceGroup](#page-8-13) does not have a configured CPU usage limit, then the [Processes](#page-8-4)

As far as technically possible, the resources which are actually used by a [Process](#page-8-4) should be controlled at any given time. For the entire system, the monitoring part of this activity is fulfilled by the Operating System. For details on CPU time monitoring see [7.7.3.1.](#page-72-1) For RAM monitoring see [7.7.3.4.](#page-74-0) The monitoring capabilities depend on the used Operating System. Depending on system requirements and safety goals, an appropriate Operating System has to be chosen and configured accordingly, in combination with other monitoring mechanisms (e.g. for execution deadlines) which

• Detection of misbehavior of the monitored [Process](#page-8-4) to initiate appropriate recovery actions, like [Process](#page-8-4) restart or state change, to maintain the provided

• Protection of other parts of the system by isolating the erroneous [Processes](#page-8-4)

• The resource limit violation or deadline miss is considered a failure and recovery actions may need to be initiated. Therefore the specific violation gets reported to the Platform Health Management, which then starts recovery actions which have been configured beforehand. This will be the standard option for deterministic

For [Processes](#page-8-4) which are attempting to exceed their configured maximum resource

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

are only bound by their implicit CPU usage limit (priority, scheduling scheme...).

<span id="page-71-1"></span>constrained at the system level.

<span id="page-71-0"></span>**7.7.2 Resource Monitoring**

are provided by Platform Health Management.

subsystems (see [7.6.1\)](#page-54-1).

72 of 107

Resource monitoring can serve several purposes, e.g.

functionality and guarantee functional safety.

from unaffected ones to avoid resource shortage.

needs (see [7.7.1\)](#page-69-1), one of the following alternatives is valid:

[ResourceGroup](#page-8-13). c*[\(RS\\_EM\\_00005,](#page-16-10) [RS\\_AP\\_00131\)](#page-15-0)*

from this [ResourceGroup](#page-8-13). c*[\(RS\\_EM\\_00005,](#page-16-10) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-71-2"></span>only bound by their implicit memory limit.

• For [Processes](#page-8-4) without hard deadlines, resource violations sometimes can be mitigated without dedicated error recovery actions, e.g. by interrupting execution

• If the OS provides a way to limit resource consumption of a [Process](#page-8-4) or a group of [Processes](#page-8-4) by design, explicit external monitoring is usually not necessary and often not even possible. Instead, the limitation mechanisms make sure that resource availability for other parts of the system is not affected by failures within the enclosed [Processes](#page-8-4). When such by-design limitation is used, monitoring mechanisms may still be used for the benefit of the platform, but are not required. Self-monitoring and out-of-process monitoring is currently out-of-scope in

We need to be able to configure minimum, guaranteed resources (RAM, computing time) and maximum resources. In case Time or Full Determinism is required, the

CPU usage is represented in a [Process](#page-8-4) by its threads. Generally speaking, [Operat](#page-8-2)[ing System](#page-8-2)s use some properties of each thread's configuration to determine when to run it, and additionally constrain a group of threads to not use more than a defined amount of CPU time. Because threads may be created at runtime, only the first thread

<span id="page-72-3"></span>**[SWS\_EM\_02104] Core affinity** d [Execution Management](#page-8-1) shall configure the Core affinity of the [Process](#page-8-4) initial thread restricting it to a sub-set of cores in the system. c

Requirement [\[SWS\\_EM\\_02104\]](#page-72-3) permits the initial thread (the "main" thread of the [Process](#page-8-4)) to be bound to certain cores [SWS\_OSI\_01012]. Depending on the capabilities of the [Operating System](#page-8-2) the sub-set could be a single core. If the [Operating](#page-8-2) [System](#page-8-2) does not support binding to specific cores then the only supported sub-set is

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

and continue at a later point in time.

[AUTOSAR Adaptive Platform](#page-9-2).

maximum resource needs are guaranteed.

<span id="page-72-1"></span>**7.7.3.1 CPU Usage**

<span id="page-72-2"></span>**7.7.3.2 Core Affinity**

the entire set of cores.

73 of 107

*[\(RS\\_EM\\_00008,](#page-16-11) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-72-0"></span>**7.7.3 Application-level Resource configuration**

can be configured by [Execution Management](#page-8-1).

Currently available POSIX-compliant [Operating System](#page-8-2)s offer the scheduling policies required by POSIX, and in most cases additional, but different and incompatible scheduling strategies. This means for now, the required scheduling properties need to

Moreover, scheduling strategy is defined per thread and the POSIX standard allows for modifying the scheduling policy at runtime for a given thread, using pthread\_setschedparam(). It is therefore not currently possible for the [AUTOSAR](#page-9-2) [Adaptive Platform](#page-9-2) to enforce a particular scheduling strategy for an entire [Pro-](#page-8-4)

**[SWS\_EM\_01014] Scheduling policy** d [Execution Management](#page-8-1) shall support the configuration of the scheduling policy when lauching a [Process](#page-91-0), based on information

For the detailed definitions of these policies, refer to [\[11\]](#page-10-12). Note, SCHED\_OTHER shall be treated as non real-time scheduling policy, and actual behavior of the policy is implementation specific. It should not be assumed that the scheduling behavior is compatible between different [AUTOSAR Adaptive Platform](#page-9-2) implementations, except that it is

• **[SWS\_EM\_01041] Scheduling FIFO** d [Execution Management](#page-8-1) shall be able to configure FIFO scheduling using policy SCHED\_FIFO. c*[\(RS\\_EM\\_00002,](#page-16-9)*

<span id="page-73-4"></span>• **[SWS\_EM\_01042] Scheduling Round-Robin** d [Execution Management](#page-8-1) shall be able to configure round-robin scheduling using policy SCHED\_RR. c

<span id="page-73-5"></span>• **[SWS\_EM\_01043] Scheduling Other** d [Execution Management](#page-8-1) shall be able to configure non real-time scheduling using policy SCHED\_OTHER. c

While scheduling policies are not a sufficient method to guarantee Full Determinism, they contribute to improve it. While the aim is to limit CPU time for a [Process](#page-8-4), schedul-

Note that while [Execution Management](#page-8-1) will ensure the proper configuration for the first thread (that calls the main() function), it is the responsibility of the [Process](#page-8-4) itself

**[SWS\_EM\_01015] Scheduling priority** d [Execution Management](#page-8-1) shall support the configuration of a scheduling priority when lauching a [Process](#page-91-0), based on information

The available priority range and actual meaning of the scheduling priority depends on

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

provided by the [Execution Manifest](#page-8-8). c*[\(RS\\_EM\\_00002,](#page-16-9) [RS\\_AP\\_00131\)](#page-15-0)*

the selected scheduling policy, see [constr\_1620] and [constr\_1621] in [\[3\]](#page-10-4).

provided by the [Execution Manifest](#page-8-8). c*[\(RS\\_EM\\_00002,](#page-16-9) [RS\\_AP\\_00131\)](#page-15-0)*

be configured individually, depending on the chosen OS.

<span id="page-73-3"></span>a non real-time scheduling policy in a given implementation.

<span id="page-73-0"></span>**7.7.3.3 Scheduling**

<span id="page-73-1"></span>[cess](#page-8-4), but only for its first thread.

*[RS\\_AP\\_00131\)](#page-15-0)*

ing policies apply to threads.

74 of 107

*[\(RS\\_EM\\_00002,](#page-16-9) [RS\\_AP\\_00131\)](#page-15-0)*

*[\(RS\\_EM\\_00002,](#page-16-9) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-73-2"></span>to properly configure secondary threads.

**7.7.3.3.1 Resource Management**

deterministic and best-effort subsystems.

*[\(RS\\_EM\\_00005,](#page-16-10) [RS\\_AP\\_00131\)](#page-15-0)*

respective [Process](#page-8-4) execution.

75 of 107

<span id="page-74-0"></span>**7.7.3.4 Memory Budget and Monitoring**

where monitoring is a voluntary, configured property.

In general, for deterministic behavior the required computing time is guaranteed and violations are treated as error, while best-effort subsystems are more robust and might be able to mitigate sporadic violations, e.g. by continuing the calculation at the next activation, or by providing a result of lesser quality. This means, if time (e.g. deadline or runtime budget) monitoring is in place, the reaction on deviations is different for

In fact, it may not even be necessary to monitor best-effort subsystems, since they by definition are doing only a function that may not succeed. This leads to an architecture

The remaining critical property however is to guarantee that a particular process or set

To guarantee Full Determinism for the entire system, it is important to ensure Freedom

**[SWS\_EM\_02106] ResourceGroup assignment** d [Execution Management](#page-8-1) shall configure the [Process](#page-8-4) according to its [ResourceGroup](#page-8-13) membership. c

To render a function, a [Process](#page-8-4) requires the availability of some amount of memory for its usage (mainly code, data, heap, thread stacks). Over the course of its execution however, not all of this memory is required at all times, such that an OS can take advantage of this property to make these ranges of memory available on-demand, and

While this has clear advantages in terms of system flexibility as well as memory efficiency, it is also in the way of both Time Determinism and Full Determinism: when a range of memory that was previously unused should now be made available, the OS may have to execute some amounts of potentially-unbounded activities to make this memory available. Often, the reverse may also be happening, removing previously available (but unused) memory from the [Process](#page-8-4) under scope, to make it available to

[Execution Management](#page-8-1) should ensure that the entire memory range that deterministic [Processes](#page-8-4) may be using is available at the start and for the whole duration of the

In order to provide sufficient memory at the beginning of the execution of a [Process](#page-8-4),

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

of [Processes](#page-8-4) cannot adversely affect the behavior of other [Processes](#page-8-4).

<span id="page-74-1"></span>from Interference, which the [ResourceGroup](#page-8-13) contribute to ensure.

provide them to other [Processes](#page-8-4) when the memory is no longer used.

other [Processes](#page-8-4). This is detrimental to an overall system determinism.

Applications not configured to be deterministic may be mapped on-demand.

<span id="page-74-2"></span>some properties may need to be defined for each [Process](#page-8-4).

**[SWS\_EM\_02107] Maximum heap** d [Execution Management](#page-8-1) shall configure the

Heap memory is used for dynamic memory allocation inside a [Process](#page-8-4) e.g. through

**[SWS\_EM\_02108] Maximum system memory usage** d [Execution Manage](#page-8-1)[ment](#page-8-1) shall configure the Maximum system memory usage of the [Process](#page-8-4). c

System memory can be used to create extra resources like file handles or semaphores,

**[SWS\_EM\_02109] Process pre-mapping** d [Execution Management](#page-8-1) shall premap a [Process](#page-8-4) if required by the corresponding [Execution Manifest](#page-8-8). c

Fully pre-mapping a [Process](#page-8-4) ensures that code and data execution is not going to be delayed at its first execution by demand-loading. This helps providing Time Determinism during system startup and first execution phases, but also helps with safety where code handling error cases can be preloaded and made guaranteed to be available. In addition, pre-mapping avoids late issues where filesystem may be corrupted and part

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Maximum heap usage for the [Process](#page-8-4). c*[\(RS\\_EM\\_00005,](#page-16-10) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-75-0"></span>malloc()/free() and new/delete.

*[\(RS\\_EM\\_00005,](#page-16-10) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-75-1"></span>as well as creating new threads.

*[\(RS\\_EM\\_00005,](#page-16-10) [RS\\_AP\\_00131\)](#page-15-0)*

76 of 107

of the [Process](#page-8-4) may not be loadable anymore.

The method of coping with faults within a large-scale software system is termed fault

This section provides context to the application of fault tolerance concepts with respect to Execution Management and perspective on how this contributes in overall plat-

Platform-wide Service Oriented Architecture fault tolerance aspects are outside the

Execution Management has a crucial influence on overall system behavior of the

The effect of erroneous functionality, within Execution Management can have very different severity depending on operational mode and fault type. For example, a fault identified by Execution Management may have a local effect, influencing an inde-

It is therefore necessary to not only specify correct behavior but also to introduce alter-

Such mechanisms address a broad spectrum of concerns that emerge during Ma-

The AUTOSAR Adaptive Platform architecture is composed of two levels; Application and Platform Instance. The Application level constitutes cooperative Applications intended to satisfy overal system's needs and objectives and represents a service level in vehicle context. The Platform Instance level as a reusable asset providing basic capabilities and platform level services. Fault tolerance within

The main threats which leading to incorrect behavior of software - whether Application or Platform Instance - is the presence of systematic defects or faults i.e. those incorporated during design phase and remaining dormant untill deployment. Other sources of faults include physical faults, e.g. random hardware failures, that

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Execution Management is therefore required to handle both levels.

pendent process only, or may become a root cause for a Machine wide failures.

The model adopted for Execution Management is outlined in [\[12\]](#page-10-13).

scope of this document and are not further addressed.

<span id="page-76-0"></span>**7.8 Fault Tolerance**

**What is Fault-Tolerance?**

form instance's dependability.

AUTOSAR Adaptive Platform.

native behavior in case of deviations.

<span id="page-76-3"></span>**7.8.3 Threat Model**

77 of 107

chine and Process Life Cycle Management.

<span id="page-76-1"></span>**7.8.1 Introduction**

tolerance.

<span id="page-76-2"></span>**7.8.2 Scope**

might influence resource allocation and correct execution, and interraction faults which

**Figure 7.19: General Fault Tolerance scheme.**

From the perspective of Execution Management, fault activation occures when resulting Function Group State or combination of such is requested. Due to the different nature of faults, these can lead to various types of deviations from expected functional behavior and finally result in erroneous system functionality either in terms

In general, the implementation of fault tolerance mechanism is based on two consistent steps - Error Detection and subsequent Error Recovery. The major focus of Error Detection during Design Phase activities and thus the focus of Fault Tolerance in this specification is on the analysis of potential Failure Modes and the consequent error detection mechanisms that should later be incorporated into the

In contrast, Error Recovery consists of actions that should be taken in order to restore the system's state where the system can once again perform correct service delivery. Binding of Error Detection and Recovery Actions should be a subject

**Remark:**The remainder of this section is the subject for elaboration for the next release of this specification. Provision for fault-tolerance mechanisms will consider possible faults, how they can lead to errors within Execution Management and the mecha-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

can be a source for incorrect state transition requests.

of correct computational results or timing response.

nisms that are introduced to ensure error detection.

of platform wide fault tolerance model.

implementation.

78 of 107

<span id="page-78-0"></span>**8 API specification**

<span id="page-78-8"></span>*Name:* ExecutionState

}; **Header file:** execution\_client.h

*[RS\\_AP\\_00131\)](#page-15-0)*

will be reported by it.

<span id="page-78-3"></span>**8.1.2 ExecutionReturnType**

}; **Header file:** execution\_client.h

79 of 107

<span id="page-78-10"></span>*Name:* ExecutionReturnType

*Type:* Scoped Enumeration of uint8\_t

kSuccess = 0, kGeneralError = 1

*Range:* kSuccess 0 --

*Syntax:* enum class ExecutionReturnType : uint8\_t {

*Description:* Defines the error codes for ExecutionClient operations.

<span id="page-78-12"></span><span id="page-78-11"></span><span id="page-78-9"></span>kGeneralError 1 --

**Table 8.2: ExecutionReturnType**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Type:* Scoped Enumeration of uint8\_t

kRunning = 0, kTerminating = 1

*Syntax:* enum class ExecutionState : uint8\_t {

*Description:* Defines the internal states of a [Process](#page-8-4) (see [7.3.1\)](#page-25-1).

*Range:* kRunning 0 --

<span id="page-78-7"></span><span id="page-78-6"></span><span id="page-78-5"></span>kTerminating 1 --

**Table 8.1: ExecutionState**

<span id="page-78-4"></span>**[SWS\_EM\_02000] ExecutionState Enumeration** d The enumeration [Execution-](#page-78-5)[State](#page-78-5) shall conform to [Table](#page-78-8) [8.1.](#page-78-8) c*[\(RS\\_EM\\_00103,](#page-17-4) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00113,](#page-14-4) [RS\\_AP\\_00114,](#page-14-5) [RS\\_AP\\_00116,](#page-14-6) [RS\\_AP\\_00122,](#page-14-7) [RS\\_AP\\_00125,](#page-14-8) [RS\\_AP\\_00129,](#page-14-9)*

Please note that [Table](#page-78-8) [8.1](#page-78-8) includes only states reportable by the [Process](#page-8-4) to [Exe](#page-8-1)[cution Management](#page-8-1) and therefore does not include enumerations e.g. the "Initializing" state mentioned in figure [7.3](#page-25-6) and [7.9,](#page-44-2) which are an implied states for [Execution](#page-8-1) [Management](#page-8-1). The Initializing state starts when [Process](#page-8-4) is first scheduled (so no code executed yet) and ends when [kRunning](#page-78-6) is reported. For the reasons mentioned, [Ex](#page-8-1)[ecution Management](#page-8-1) assumes that [Process](#page-8-4) is in initializing state until [kRunning](#page-78-6)

<span id="page-78-1"></span>**8.1 Type Definitions**

<span id="page-78-2"></span>**8.1.1 ExecutionState**

<span id="page-79-2"></span>**[SWS\_EM\_02070] ExecutionReturnType Enumeration** d The enumeration [Execu](#page-78-9)[tionReturnType](#page-78-9) shall conform to [Table](#page-78-10) [8.2.](#page-78-10) c*[\(RS\\_EM\\_00101,](#page-17-6) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00113,](#page-14-4) [RS\\_AP\\_00114,](#page-14-5) [RS\\_AP\\_00116,](#page-14-6) [RS\\_AP\\_00122,](#page-14-7) [RS\\_AP\\_00125,](#page-14-8)*

> <span id="page-79-5"></span>kServiceDiscovery 1 - kInit 2 - kRun 3 - kTerminate 4 --

> > **Table 8.3: ActivationReturnType**

<span id="page-79-3"></span>**[SWS\_EM\_02201] ActivationReturnType Enumeration** d The enumeration [Acti](#page-79-5)[vationReturnType](#page-79-5) shall conform to [Table](#page-79-6) [8.3.](#page-79-6) c*[\(RS\\_EM\\_00052,](#page-16-8) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00113,](#page-14-4) [RS\\_AP\\_00114,](#page-14-5) [RS\\_AP\\_00116,](#page-14-6) [RS\\_AP\\_00122,](#page-14-7) [RS\\_AP\\_00125,](#page-14-8)*

<span id="page-79-7"></span>kNotAvailable 1 --

**Table 8.4: ActivationTimeStampReturnType**

<span id="page-79-4"></span>**[SWS\_EM\_02202] ActivationTimeStampReturnType Enumeration** d The enumeration [ActivationTimeStampReturnType](#page-79-7) shall conform to [Table](#page-79-8) [8.4.](#page-79-8) c

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*[RS\\_AP\\_00129,](#page-14-9) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-79-0"></span>**8.1.3 ActivationReturnType**

<span id="page-79-6"></span>*Name:* ActivationReturnType

kInit = 2, kRun = 3, kTerminate = 4

}; **Header file:** deterministic\_client.h

*[RS\\_AP\\_00129,](#page-14-9) [RS\\_AP\\_00131\)](#page-15-0)*

}; **Header file:** deterministic\_client.h

80 of 107

<span id="page-79-1"></span>**8.1.4 ActivationTimeStampReturnType**

kSuccess = 0, kNotAvailable = 1

<span id="page-79-8"></span>*Name:* ActivationTimeStampReturnType *Type:* Scoped Enumeration of uint8\_t

*Type:* Scoped Enumeration of uint8\_t

kRegisterServices = 0, kServiceDiscovery = 1,

*Range:* kRegisterServices 0 --

*Syntax:* enum class ActivationReturnType : uint8\_t {

*Description:* Defines the return codes for WaitForNextActivation operations.

*Range:* kSuccess 0 --

*Description:* Defines the return codes for "get activation timestamp" operations.

*Syntax:* enum class ActivationTimeStampReturnType : uint8\_t {

*[\(RS\\_EM\\_00053,](#page-17-7) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00113,](#page-14-4) [RS\\_AP\\_00114,](#page-14-5) [RS\\_AP\\_00116,](#page-14-6)*

The Execution State API provides the functionality for a [Process](#page-8-4) to report its state to

**[SWS\_EM\_02001]** d The ExecutionClient class shall be declared in the execution\_client.h header file. c*[\(RS\\_EM\\_00103,](#page-17-4) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00116,](#page-14-6)*

*Description:* Constructor for [ExecutionClient](#page-80-6) which opens the [Execution Manage-](#page-8-1)

**Table 8.5: ExecutionClient::ExecutionClient**

<span id="page-80-5"></span>**[SWS\_EM\_02030] ExecutionClient::ExecutionClient API** d The interface [Execu](#page-80-6)[tionClient::ExecutionClient](#page-80-6) shall conform to [Table](#page-80-7) [8.5.](#page-80-7) c*[\(RS\\_EM\\_00103,](#page-17-4)*

— AUTOSAR CONFIDENTIAL —

<span id="page-80-8"></span>Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-80-6"></span>[ments](#page-8-1) communication channel (e.g. POSIX FIFO) for reporting the Execution State. Each [Process](#page-8-4) shall create an instance of this class to

*[RS\\_AP\\_00122,](#page-14-7) [RS\\_AP\\_00125,](#page-14-8) [RS\\_AP\\_00129,](#page-14-9) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-80-0"></span>**8.2 Class Definitions**

<span id="page-80-1"></span>**8.2.1 ExecutionClient class**

<span id="page-80-4"></span>the [Execution Management](#page-8-1).

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

*[RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00131\)](#page-15-0)*

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** noexcept

81 of 107

<span id="page-80-3"></span>**8.2.1.2 ExecutionClient::~ExecutionClient**

*Syntax:* ~ExecutionClient();

<span id="page-80-9"></span>*Service name:* ExecutionClient::~ExecutionClient

*Description:* Destructor for ExecutionClient.

<span id="page-80-2"></span>**8.2.1.1 ExecutionClient::ExecutionClient**

*Syntax:* ExecutionClient();

<span id="page-80-7"></span>*Service name:* ExecutionClient::ExecutionClient

report its state.

*[RS\\_AP\\_00131\)](#page-15-0)*

**Table 8.6: ExecutionClient::~ExecutionClient**

<span id="page-81-3"></span>**[SWS\_EM\_02002] ExecutionClient::~ExecutionClient API** d The interface [Execu](#page-80-8)[tionClient::~ExecutionClient](#page-80-8) shall conform to [Table](#page-80-9) [8.6.](#page-80-9) c*[\(RS\\_EM\\_00103,](#page-17-4)*

*[RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00131,](#page-15-0) [RS\\_AP\\_00134\)](#page-16-12)*

<span id="page-81-0"></span>**8.2.1.3 ExecutionClient::ReportExecutionState**

[agement](#page-8-1).

*[RS\\_AP\\_00127,](#page-14-12) [RS\\_AP\\_00128,](#page-14-13) [RS\\_AP\\_00131\)](#page-15-0)*

*[RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00116,](#page-14-6) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-81-2"></span>**8.2.2.1 DeterministicClient::DeterministicClient**

*Syntax:* DeterministicClient();

<span id="page-81-9"></span>*Service name:* DeterministicClient::DeterministicClient

<span id="page-81-5"></span>for cyclic deterministic execution has to instantiate this class.

<span id="page-81-1"></span>**8.2.2 DeterministicClient class**

**Sync/Async:** Sync **Parameters (in):** None

82 of 107

<span id="page-81-6"></span>);

**Sync/Async:** Sync

**Parameters (inout):** None **Parameters (out):** None

<span id="page-81-7"></span>*Service name:* ExecutionClient::ReportExecutionState

*Syntax:* ExecutionReturnType ReportExecutionState( ExecutionState state

**Parameters (in):** state Value of the Execution State

**Return value:** [kSuccess](#page-78-11) Retrieval operation succeeded. [kGeneralError](#page-78-12) GeneralError

*Description:* Interface for a [Process](#page-8-4) to report its internal state to [Execution Man-](#page-8-1)

**Table 8.7: ExecutionClient::ReportExecutionState**

<span id="page-81-4"></span>**[SWS\_EM\_02003] ExecutionClient::ReportExecutionState API** d The interface [ExecutionClient::ReportExecutionState](#page-81-6) shall conform to [Table](#page-81-7) [8.7.](#page-81-7) c *[\(RS\\_EM\\_00103,](#page-17-4) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00119,](#page-14-10) [RS\\_AP\\_00121,](#page-14-11) [RS\\_AP\\_00125,](#page-14-8)*

The DeterministicClient class provides the functionality for an [Application](#page-9-1) to run a cyclic deterministic execution, see [7.6.3.](#page-59-0) Each [Process](#page-91-0) which needs support

**[SWS\_EM\_02210]** d The DeterministicClient class shall be declared in the deterministic\_client.h header file. c*[\(RS\\_EM\\_00052,](#page-16-8) [RS\\_EM\\_00053,](#page-17-7)*

— AUTOSAR CONFIDENTIAL —

<span id="page-81-8"></span>Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Description:* Constructor for [DeterministicClient](#page-81-8) which opens the [Execution Man-](#page-8-1)

**Table 8.8: DeterministicClient::DeterministicClient**

<span id="page-82-2"></span>**[SWS\_EM\_02211] DeterministicClient::DeterministicClient API** d The interface [DeterministicClient::DeterministicClient](#page-81-8) shall conform to [Table](#page-81-9) [8.8.](#page-81-9) c

<span id="page-82-5"></span>**Table 8.9: DeterministicClient::~DeterministicClient**

<span id="page-82-3"></span>**[SWS\_EM\_02215] DeterministicClient::~DeterministicClient API** d The interface [DeterministicClient::~DeterministicClient](#page-82-5) shall conform to [Table](#page-82-6) [8.9.](#page-82-6) c *[\(RS\\_EM\\_00052,](#page-16-8) [RS\\_EM\\_00053,](#page-17-7) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00131,](#page-15-0) [RS\\_AP\\_00134\)](#page-16-12)*

**Return value:** kRegisterServices application shall register communication services

— AUTOSAR CONFIDENTIAL —

vice registering). kServiceDiscovery application shall do communication service dis-

tures (once).

forming service discovery). kInit application shall initialize its internal data struc-

<span id="page-82-4"></span>(this must be the only occasion for performing ser-

covery (this must be the only occasion for per-

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

and time stamps.

*[\(RS\\_EM\\_00052,](#page-16-8) [RS\\_EM\\_00053,](#page-17-7) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-82-0"></span>**8.2.2.2 DeterministicClient::~DeterministicClient**

*Syntax:* ~DeterministicClient();

*Description:* Destructor for DeterministicClient.

<span id="page-82-1"></span>**8.2.2.3 DeterministicClient::WaitForNextActivation**

<span id="page-82-7"></span>*Service name:* DeterministicClient::WaitForNextActivation

*Syntax:* ActivationReturnType WaitForNextActivation ();

<span id="page-82-6"></span>*Service name:* DeterministicClient::~DeterministicClient

[agements](#page-8-1) communication channel (e.g. POSIX FIFO) to access a wait point for cyclic execution, a worker pool, deterministic random numbers

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** noexcept

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

83 of 107

<span id="page-83-4"></span>Runnable (...), which will be called on every con-

<span id="page-83-5"></span>Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

kRun application shall perform its normal operation.

kTerminate application shall terminate *Description:* Blocks and returns with a process control value when the next activation

**Table 8.10: DeterministicClient::WaitForNextActivation**

<span id="page-83-2"></span>**[SWS\_EM\_02216] DeterministicClient::WaitForNextActivation API** d The interface [DeterministicClient::WaitForNextActivation](#page-82-4) shall conform to [Table](#page-82-7) [8.10.](#page-82-7) c*[\(RS\\_EM\\_00052,](#page-16-8) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00119,](#page-14-10) [RS\\_AP\\_00120,](#page-14-14) [RS\\_AP\\_00122,](#page-14-7)*

**Parameters (in):** runnableObj Object that provides a method called worker-

*Description:* Uses a worker pool to call a method Worker::workerRunnable (...) for

**Table 8.11: DeterministicClient::RunWorkerPool**

<span id="page-83-3"></span>**[SWS\_EM\_02220] DeterministicClient::RunWorkerPool API** d The interface [De](#page-83-4)[terministicClient::RunWorkerPool](#page-83-4) shall conform to [Table](#page-83-6) [8.11.](#page-83-6) c *[\(RS\\_EM\\_00053,](#page-17-7) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00120,](#page-14-14) [RS\\_AP\\_00121,](#page-14-11) [RS\\_AP\\_00127,](#page-14-12)*

— AUTOSAR CONFIDENTIAL —

tainer element

terface with - begin() - end() - operator\*() - operator++

container C++ container which supports a standard iterator in-

every element of the container. The sequential iteration is guaranteed by using the container++ operator. The API guarantees that no other

is triggered by the Runtime.

*[RS\\_AP\\_00125,](#page-14-8) [RS\\_AP\\_00127,](#page-14-12) [RS\\_AP\\_00128,](#page-14-13) [RS\\_AP\\_00131\)](#page-15-0)*

Worker &runnableObj, Container &container

iteration scheme is used.

<span id="page-83-0"></span>**8.2.2.4 DeterministicClient::RunWorkerPool**

*Syntax:* void RunWorkerPool (

);

**Sync/Async:** Sync

**Parameters (inout):** None **Parameters (out):** None **Return value:** void

*[RS\\_AP\\_00128,](#page-14-13) [RS\\_AP\\_00131\)](#page-15-0)*

84 of 107

<span id="page-83-1"></span>**8.2.2.5 DeterministicClient::GetRandom**

<span id="page-83-7"></span>*Service name:* DeterministicClient::GetRandom

<span id="page-83-6"></span>*Service name:* DeterministicClient::RunWorkerPool

*Syntax:* uint64\_t GetRandom ();

<span id="page-84-0"></span>**8.2.2.6 DeterministicClient::GetActivationTime**

time\_point

[Processes](#page-8-4).

<span id="page-84-4"></span>*Service name:* DeterministicClient::GetActivationTime

(TimeStamp);

<Synchronized Time Base, Duration>&

**Return value:** kSuccess Operation successful

**Return value:** uint64\_t 64 bit uniform distributed pseudo random number *Description:* This returns "Deterministic" random numbers. 'Deterministic" means,

used within redundantly executed [Processes](#page-8-4).

**Table 8.12: DeterministicClient::GetRandom**

<span id="page-84-1"></span>**[SWS\_EM\_02225] DeterministicClient::GetRandom API** d The interface [Deter](#page-83-5)[ministicClient::GetRandom](#page-83-5) shall conform to [Table](#page-83-7) [8.12.](#page-83-7) c*[\(RS\\_EM\\_00053,](#page-17-7) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00119,](#page-14-10) [RS\\_AP\\_00120,](#page-14-14) [RS\\_AP\\_00122,](#page-14-7) [RS\\_AP\\_00127,](#page-14-12)*

*Syntax:* ActivationTimeStampReturnType GetActivationTime

that the returned random numbers are identical within redundant [Deter](#page-82-4)[ministicClient::WaitForNextActivation](#page-82-4)() cycles, which are

<span id="page-84-3"></span>current activation time

turn value kRun

*Description:* This provides the timestamp that represents the point in

**Table 8.13: DeterministicClient::GetActivationTime**

<span id="page-84-2"></span>**[SWS\_EM\_02230] DeterministicClient::GetActivationTime API** d The interface [De](#page-84-3)[terministicClient::GetActivationTime](#page-84-3) shall conform to [Table](#page-84-4) [8.13.](#page-84-4) c *[\(RS\\_EM\\_00053,](#page-17-7) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00119,](#page-14-10) [RS\\_AP\\_00120,](#page-14-14) [RS\\_AP\\_00121,](#page-14-11) [RS\\_AP\\_00122,](#page-14-7) [RS\\_AP\\_00125,](#page-14-8) [RS\\_AP\\_00127,](#page-14-12) [RS\\_AP\\_00128,](#page-14-13) [RS\\_AP\\_00131\)](#page-15-0)*

— AUTOSAR CONFIDENTIAL —

kNotAvailable No previous call of WaitForNextActivation with re-

time when the activation was triggered by [Deterministic-](#page-82-4)[Client::WaitForNextActivation](#page-82-4)() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value will also be provided within redundantly executed

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

*[RS\\_AP\\_00128,](#page-14-13) [RS\\_AP\\_00131\)](#page-15-0)*

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** std::chrono::

85 of 107

<span id="page-85-0"></span>**8.2.2.7 DeterministicClient::GetNextActivationTime**

(TimeStamp);

time\_point

[cesses](#page-8-4).

**Sync/Async:** Sync **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** std::chrono::

86 of 107

<span id="page-85-3"></span>*Service name:* DeterministicClient::GetNextActivationTime

<Synchronized Time Base, Duration>&

**Return value:** kSuccess Operation successful

*Syntax:* ActivationTimeStampReturnType GetNextActivationTime

kNotAvailable Next activation time unknown *Description:* This provides the timestamp that represents the point in time

**Table 8.14: DeterministicClient::GetNextActivationTime**

<span id="page-85-1"></span>**[SWS\_EM\_02235] DeterministicClient::GetNextActivationTime API** d The interface [DeterministicClient::GetNextActivationTime](#page-85-2) shall conform to [Table](#page-85-3) [8.14.](#page-85-3) c*[\(RS\\_EM\\_00053,](#page-17-7) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00119,](#page-14-10) [RS\\_AP\\_00120,](#page-14-14) [RS\\_AP\\_00121,](#page-14-11)*

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*[RS\\_AP\\_00122,](#page-14-7) [RS\\_AP\\_00125,](#page-14-8) [RS\\_AP\\_00127,](#page-14-12) [RS\\_AP\\_00128,](#page-14-13) [RS\\_AP\\_00131\)](#page-15-0)*

<span id="page-85-2"></span>next activation time

when the next activation will be triggered by [Deterministic-](#page-82-4)[Client::WaitForNextActivation](#page-82-4)() with return value kRun. Subsequent calls within an activation cycle will always provide the same value. The same value will also be provided within redundantly executed [Pro-](#page-8-4)

This chapter lists all provided and required service interfaces of the Execution Man-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-86-0"></span>**9 Service Interfaces**

There are no service interfaces defined in this release.

agement.

87 of 107

<span id="page-87-0"></span>**A Mentioned Manifest Elements**

*Enumeration* **CommandLineOptionKindEnum**

Example: –version=1.0 –help

Example: -v 1.0 -h

the program.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Class* **DeterministicClient**

*Literal Description*

commandLineLong

commandLineShort

<span id="page-87-1"></span>commandLine SimpleForm

numberOf Workers

88 of 107

<span id="page-87-3"></span>Form

<span id="page-87-2"></span>Form

<span id="page-87-5"></span>**Tags:** atp.Status=draft

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

Long form of command line option.

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=2

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=DeterministicClients

*Element*, *Referrable*, *UploadablePackageElement*

Short form of command line option.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This enum defines the different styles how the command line option appears in the command line.

In this case the command line option does not have any formal structure. Just the value is passed to

DeterministicClient activation cycle.

Size of the worker pool shall be decided based on availability of resources like processor cores or memory.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-87-4"></span>**Table A.1: CommandLineOptionKindEnum**

*Note* The meta-class DeterministicClient provides the ability to support the deterministic execution of one or

cycleTimeValue TimeValue 0..1 attr This attribute represents the cycle time for execution of a

**Table A.2: DeterministicClient**

— AUTOSAR CONFIDENTIAL —

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

more processes with specific configuration parameters for DeterministicClient library functions.

PositiveInteger 0..1 attr Number of independent workers that process data-sets.

<span id="page-88-1"></span>consumption on the target system within one DeterministicClient::WaitForNextActivation cycle, assuming the "worst-case" runtime where the workers

DeterministicClient::WaitForNextActivation cycle (which mostly cannot be parallelized), before the main usage of

parallelized), after the main usage of the worker pool has

within one DeterministicClient::WaitForNextActivation cycle can be finished if numberOfWorkers are physically available, i.e. if enough cores were available on the machine to perform parallel execution of all workers (sequential runtime / parallelized runtime).

would be executed sequentially.

the worker pool starts.

*Class* **DeterministicClientResource**

*Base ARObject*

numberOf Instructions

sequential Instructions Begin

sequential InstructionsEnd

hardware Platform

89 of 107

**Tags:** atp.Status=draft

*Class* **DeterministicClientResourceNeeds**

library functions. **Tags:** atp.Status=draft

kInitResource [DeterministicClient](#page-88-1)

kRunResource [DeterministicClient](#page-88-1)

*Class* **Executable**

[Resource](#page-88-1)

[Resource](#page-88-1)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

*Note* This meta-class specifies computing resource needs of DeterministicClient library functions.

[NormalizedInstruction](#page-91-5) 0..1 attr This attribute represents the normalized runtime

[NormalizedInstruction](#page-91-5) 0..1 attr Normalized sequential runtime at the beginning of the

[NormalizedInstruction](#page-91-5) 0..1 attr WaitForNextActivation cycle (which mostly cannot be

ended.

String 0..1 attr This attribute represents a textual identification of the target platform.

0..1 aggr This represents the computing resource needs of a

0..1 aggr This represents the computing resource needs of a

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

DeterministicClient::WaitForNextActivation kInit cycle.

DeterministicClient::WaitForNextActivation kRun cycle.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

speedup Float 0..1 attr This attribute defines how much faster the calculations

<span id="page-88-2"></span>**Table A.3: DeterministicClientResource**

*Note* This meta-class specifies process and cycle specific computing resource needs of DeterministicClient

<span id="page-88-0"></span>**Table A.4: DeterministicClientResourceNeeds**

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mul. Kind Note*

*Note* This meta-class represents an executable program.

atp.recommendedPackage=Executables

**Tags:** atp.Status=draft

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

4

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

**Table A.5: Executable**

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

platform implementation.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

EnterExitTimeout 0..1 aggr This aggration defines a default timeout in the context of a

[TagWithOptionalValue](#page-93-6) \* aggr This aggregation represents the collection of environment

atp.Status=draft

atp.Status=draft

5

— AUTOSAR CONFIDENTIAL —

termination of applications. **Tags:** atp.Status=draft

**Stereotypes:** atpSplitable

on the level of the enclosing Machine.

**Tags:** atp.Splitkey=environmentVariable

\* aggr This aggregation represents the collection of function groups of the enclosing Machine. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

0..1 aggr This represents the root SwCompositionPrototype of the

0..1 ref Reference to a set of serialization properties that are

defined for ServiceInterfaces of the Executable.

given Machine with respect to the launching and

variables that shall be added to the environment defined

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

*Class* **Executable**

minimumTimer Granularity

transformation PropsMapping

*Class* **Machine**

Set

default Application Timeout

<span id="page-89-1"></span>environment Variable

90 of 107

rootSw Component Prototype

*PackageableElement*, *Referrable Attribute Type Mul. Kind Note*

> RootSwComponent Prototype

TransformationPropsTo ServiceInterface ElementMappingSet

<span id="page-89-0"></span>atp.Status=draft

functionGroup ModeDeclarationGroup Prototype

version String 0..1 attr Version of the executable.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest *Note* Machine that represents an Adaptive Autosar Software Stack. **Tags:** atp.ManifestKind=MachineManifest

atp.recommendedPackage=Machines

*Attribute Type Mul. Kind Note*

4

resources of the machine. **Stereotypes:** atpUriDef **Tags:** atp.Status=draft

implementing.

atp.Status=draft

machine.

machine.

atp.Status=draft

atp.Status=draft

Declaration.

enclosing machine. **Tags:** atp.Status=draft

PerStateTimeout \* aggr This aggregation represens the definition of

processor Processor 1..\* aggr This represents the collection of processors owned by the

<span id="page-90-0"></span>**Table A.6: Machine**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model.

**Table A.7: ModeDeclaration**

— AUTOSAR CONFIDENTIAL —

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

**Tags:** atp.Status=draft

0..1 aggr Set of MachineStates (Modes) that are defined for the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Configuration of Adaptive Autosar module instances that

per-state-timeouts in the context of the enclosing

configuration settings to crypto module entities.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

generating the source code representation of this Mode

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

are running on the machine. **Tags:** atp.Status=draft

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=perStateTimeout

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

hwElement HwElement \* ref This reference is used to describe the hardware

machineDesign MachineDesign 1 ref Reference to the MachineDesign this Machine is

*Class* **Machine**

ModeDeclarationGroup

Prototype

AdaptiveModule Instantiation

SecureCommunication

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Attribute Type Mul. Kind Note*

**Tags:** atp.ManifestKind=ExecutionManifest,MachineManifest

Deployment

*Referrable*

*Class* **ModeDeclaration**

machineMode Machine

module Instantiation

perState Timeout

secure Communication Deployment

91 of 107

referenced via the ExecutionDependency shall be launched and shall reach a certain ProcessState before

design-time representation for the Process that owns the

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

the referencing process is started.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

parameters.

Client::WaitForNextActivation cycles. NormalizedInstructions does not reflect the actual number of code instructions, but allows the description of comparative resource needs. NormalizedInstructions is used for

*Class* **ModeDependentStartupConfig**

atp.Status=draft

<span id="page-91-1"></span>states.

*Primitive* **NormalizedInstruction**

*Class* **Process**

92 of 107

**Tags:** atp.Status=draft

atp.Status=draft

xml.xsd.pattern=[1-9][0-9]\* xml.xsd.type=string

*Base ARObject*

execution Dependency

<span id="page-91-4"></span>functionGroup Mode

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

**Tags:** atp.ManifestKind=ExecutionManifest

*Attribute Type Mul. Kind Note*

*Note* This meta-class defines the startup configuration for the process depending on a collection of machine

ExecutionDependency \* aggr This attribute defines that all processes that are

<span id="page-91-3"></span>[ModeDeclaration](#page-90-0) \* iref This represent the applicable functionGroupMode.

machineMode [ModeDeclaration](#page-90-0) \* iref This represent the applicable machineMode.

resourceGroup ResourceGroup 1 ref Reference to an applicable resource group.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

configuration of computing resources at integration time. NormalizedInstruction = runtime in sec \* clock frequency in Hz

xml.xsd.customType=NORMALIZED-INSTRUCTION

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

**Tags:** atp.ManifestKind=ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mul. Kind Note*

*Note* This meta-class provides information required to execute the referenced executable.

<span id="page-91-2"></span>startupConfig [StartupConfig](#page-92-1) 1 ref Reference to a reusable startup configuration with startup

<span id="page-91-5"></span>**Table A.8: ModeDependentStartupConfig**

*Note* This meta-class is used to describe runtime budget needs on the target system within Deterministic

<span id="page-91-0"></span>**Table A.9: NormalizedInstruction**

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadablePackageElement*

5

— AUTOSAR CONFIDENTIAL —

reference.

**Tags:** atp.Status=draft

4

executable [Executable](#page-88-0) 0..1 ref Reference to executable that is executed in the process.

[DeterministicClient](#page-87-4) 0..1 ref This reference adds further execution characteristics for

UriString 0..1 attr This attribute defines the destination file to which the

String 0..1 attr This attribute can be used to describe the logTrace

more detail.

\* aggr Applicable startup configurations. **Tags:** atp.Status=draft

String 0..1 attr This attribute identifies the process in the log and trace

process.

[TagWithOptionalValue](#page-93-6) \* aggr This aggregation represents the collection of environment

application itself.

**Tags:** atp.Status=draft

<span id="page-92-3"></span>Integer 0..1 attr This is the scheduling priority requested by the

**Table A.11: StartupConfig**

— AUTOSAR CONFIDENTIAL —

environment prior to launch. **Tags:** atp.Status=draft

0..1 attr This attribute represents the ability to define the

<span id="page-92-1"></span>**Table A.10: Process**

deterministic clients. **Tags:** atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

logging information is passed.

provided by the process.

message (ApplicationId).

**Tags:** atp.Status=draft

0..1 attr This attribute defines the destination of log messages

0..1 aggr Set of Process States (Modes) that are defined for the

ProcessId that is used in the log and trace message in

variables that shall be added to the respective Process's

scheduling policy for the initial thread of the application.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

0..1 attr This attribute allows to set the initial log reporting level for a logTraceProcessId (ApplicationId).

*Class* **Process**

LogTraceDefaultLog LevelEnum

LogTraceLogMode

[ModeDependentStartup](#page-91-1)

ModeDeclarationGroup

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

**Tags:** atp.ManifestKind=ExecutionManifest

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mul. Kind Note*

*Note* This meta-class represents a reusable startup configuration for processes..

startupOption [StartupOption](#page-93-2) \* aggr Applicable startup options

Enum

<span id="page-92-0"></span>[Config](#page-91-1)

Prototype

atp.Status=draft

SchedulingPolicyKind

Enum

*Class* **StartupConfig**

deterministic Client

logTraceDefault LogLevel

logTraceFile Path

logTraceLog Mode

logTrace ProcessDesc

logTrace ProcessId

processMode Machine

<span id="page-92-2"></span>environment Variable

scheduling Policy

scheduling Priority

93 of 107

mode Dependent StartupConfig

1 attr This attribute specifies the style how the command line options appear in the command line.

*Class* **StartupOption**

*Base ARObject*

*Base ARObject*

<span id="page-93-1"></span>**B.1 Overview**

94 of 107

<span id="page-93-4"></span>optionKind [CommandLineOption](#page-87-5) [KindEnum](#page-87-5)

*Class* **TagWithOptionalValue**

<span id="page-93-5"></span>atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-93-2"></span>**Tags:** atp.ManifestKind=ExecutionManifest

optionArgument String 0..1 attr This attribute defines option value.

<span id="page-93-3"></span>optionName String 0..1 attr This attribute defines option name.

**Tags:** atp.ManifestKind=ServiceInstanceManifest

<span id="page-93-7"></span>value String 0..1 attr Defines the corresponding value.

*Attribute Type Mul. Kind Note*

might depend e.g. on the used Operating System.

used for interaction between Functional Clusters.

key String 1 attr Defines a key.

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents a single startup option consisting of option name and an optional argument.

<span id="page-93-6"></span>**Table A.12: StartupOption**

*Note* A tagged value is a combination of a tag (key) and a value that gives supplementary information that is attached to a model element. Please note that keys without a value are allowed.

**Table A.13: TagWithOptionalValue**

<span id="page-93-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-78-0) and [9\)](#page-86-0) can also be

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

provider. Additional interfaces, parameters and return values can be added.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::TagWithOptionalValue

**Figure B.1: Interfaces between Functional Clusters**

States

— AUTOSAR CONFIDENTIAL —

Name Description Requirements

The state change request shall lead to one or several state transitions and hereof state changes to the requested Function Group

fined in Machine Manifest (use identifier for "MachineState" to re-

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

quest a Machine State).

[\[SWS\\_EM\\_01026\]](#page-44-1) [\[SWS\\_EM\\_01060\]](#page-46-0) [\[SWS\\_EM\\_01065\]](#page-47-0) [\[SWS\\_EM\\_01066\]](#page-47-1) [\[SWS\\_EM\\_01067\]](#page-49-2) [\[SWS\\_EM\\_01068\]](#page-49-3)

[\[SWS\\_EM\\_01107\]](#page-42-2)

<span id="page-94-0"></span>**B.2 Interface Tables**

<span id="page-94-1"></span>**B.2.1 State Transition Request**

*Name proposal* \*SetState\*

95 of 107

*Intended users* State Management

**Functionality** Requests a change of

Function Group States

**Parameters (in)** Function Group Identifier of Function Group as de-

Timeout detected at state transition [\[SWS\\_EM\\_02058\]](#page-45-3)

State Requested state of the Function

atomically.

**Return value** Operation succeeded [\[SWS\\_EM\\_02057\]](#page-45-2)

**Table B.1: State Transition Request**

cessful.

**Return value** Operation succeeded [\[SWS\\_EM\\_02050\]](#page-49-6)

general error A state transition of the requested

**Table B.2: Provide State Information**

— AUTOSAR CONFIDENTIAL —

Function Group

Function Group failed

Name Description Requirements

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

general error [\[SWS\\_EM\\_02056\]](#page-45-1)

**Parameters (in)** Function Group Identifier of Function Group as de-

**Parameters (out)** State Current Function Group State of

Execution Management is busy and cannot provide requested information

Execution Management is busy and cannot accept request

State change request could not be finished in

time

<span id="page-95-0"></span>**B.2.2 Provide State Information**

*Intended users* State Management

**Functionality** Get information about

<span id="page-95-1"></span>**B.2.3 Get Process States Information**

*Intended users* Platform Health Man-

*Name proposal* \*GetProcessStates\*

96 of 107

agement

current state

*Name proposal* \*GetState\*

**Parameters (inout)** None

**Parameters (inout)** None **Parameters (out)** None Machine Manifest.

sitions are completed

Name Description Requirements

trieve the Machine State).

The Execution Management provides an interface to retrieve the current Function Group State.

fined in Machine Manifest (use identifier for "MachineState" to re-

the given Function Group. Empty if retrieval operation was not suc-

Execution Management performs a State transition of the requested

Group. States are defined in the

1..\* pairs of <Function Group><State> can be requested

State change requests, that are received before all previously requested Function Group State tran-

AUTOSAR AP Release 18-10

[\[SWS\\_EM\\_01032\]](#page-36-3) [\[SWS\\_EM\\_01107\]](#page-42-2)

[\[SWS\\_EM\\_01034\]](#page-45-0)

[\[SWS\\_EM\\_01028\]](#page-49-1)

[\[SWS\\_EM\\_01107\]](#page-42-2)

[\[SWS\\_EM\\_01032\]](#page-36-3) [\[SWS\\_EM\\_01107\]](#page-42-2)

[\[SWS\\_EM\\_02044\]](#page-49-4)

[\[SWS\\_EM\\_02049\]](#page-49-5)

The Execution Management provides an interface to receive a list of the currently running processes. With this information the Platform Health Management can identify, based on Manifest information, if an how each process should be

This polling API could be e.g. called once after startup and maintained by the information received via the reporting API specified in Platform Health Management.

monitored.

**Table B.3: Get Process States Information**

Name Description Requirements

This is a "Recovery Action"

to the requested Safe State

Name Description Requirements

This is a "Recovery Action"

Restart a specific Process on the request from the Platform Health

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

final Safe State

Management.

— AUTOSAR CONFIDENTIAL —

**Table B.4: Enter Safe State Request**

The state change request shall immediately lead to a state transitions

**Functionality** Get information about

**Return value** Operation succeeded

<span id="page-96-0"></span>**B.2.4 Enter Safe State Request**

*Intended users* Platform Health Man-

*Name proposal* \*EnterSafeState\* **Functionality** Requests a change to

<span id="page-96-1"></span>**B.2.5 Process Restart Request**

*Intended users* Platform Health Man-

*Name proposal* \*ProcessRestart\* **Functionality** Request to restart a

97 of 107

agement

Process

**Parameters (in)** None **Parameters (inout)** None **Parameters (out)** None

agement

a Safe State and stops all currently "ongoing" state transitions

**Return value** Operation succeeded An Error is No Option as this is the

**Parameters (in)** None **Parameters (inout)** None

cesses

currently running pro-

**Parameters (out)** Processes List of Currently running processes.

Execution Management is busy and cannot provide requested information general error

AUTOSAR AP Release 18-10

[\[SWS\\_EM\\_02076\]](#page-52-12)

[\[SWS\\_EM\\_01018\]](#page-52-7) [\[SWS\\_EM\\_01061\]](#page-52-8)

[\[SWS\\_EM\\_01016\]](#page-52-6) [\[SWS\\_EM\\_01062\]](#page-52-9)

cess to be restarted. Not the PID

general error Process could not be restarted [\[SWS\\_EM\\_01063\]](#page-52-10)

because this will change.

**Return value** Operation succeeded [\[SWS\\_EM\\_01064\]](#page-52-11)

**Table B.5: Process Restart Request**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-97-1"></span>**C.1 Constraint and Specification Item History of this document**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Parameters (in)** Process identifier Unique named identifier of the Pro-

<span id="page-97-0"></span>**C History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release 17-10**

<span id="page-97-2"></span>**C.1.1 Added Traceables in 17-10**

[\[SWS\\_EM\\_01001\]](#page-34-0) Execution Dependency error

[\[SWS\\_EM\\_01061\]](#page-52-8) OverrideState API interrupt [\[SWS\\_EM\\_01062\]](#page-52-9) RestartProcess behaviour [\[SWS\\_EM\\_01107\]](#page-42-2) Function Group name [SWS\_EM\_01108] Function Group State [\[SWS\\_EM\\_01109\]](#page-42-3) State References

[SWS\_EM\_01111] No reference to Off State

[SWS\_EM\_02041] ResetCause Enumeration

[SWS\_EM\_02042] ApplicationClient::SetLastResetCause API [SWS\_EM\_02043] ApplicationClient::GetLastResetCause API

[\[SWS\\_EM\\_02044\]](#page-49-4) Machine State change in progress

[\[SWS\\_EM\\_01016\]](#page-52-6) RestartProcess API [\[SWS\\_EM\\_01018\]](#page-52-7) OverrideState API

[\[SWS\\_EM\\_01032\]](#page-36-3) Machine States

[\[SWS\\_EM\\_01110\]](#page-42-4) Off States

98 of 107

[SWS\_EM\_01112] StartupConfig [SWS\_EM\_01201] Core Binding

**Number Heading**

**Parameters (inout)** None **Parameters (out)** None AUTOSAR AP Release 18-10

[\[SWS\\_EM\\_01016\]](#page-52-6)

4

**Table C.1: Added Traceables in 17-10**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[SWS\_EM\_02047] StateClient::GetState API

[SWS\_EM\_02054] StateClient::SetState API

[SWS\_EM\_02072] Retrieving Machine State

[SWS\_EM\_02074] Setting Machine State

<span id="page-98-0"></span>**C.1.2 Changed Traceables in 17-10**

[\[SWS\\_EM\\_01014\]](#page-73-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-73-2) Scheduling priority

[\[SWS\\_EM\\_01026\]](#page-44-1) State change

99 of 107

[SWS\_EM\_01017] Application Binary Name [\[SWS\\_EM\\_01023\]](#page-38-1) Machine State Startup [\[SWS\\_EM\\_01024\]](#page-39-1) Machine State Shutdown [\[SWS\\_EM\\_01025\]](#page-40-2) Machine State Restart

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-31-1) Startup order [\[SWS\\_EM\\_01002\]](#page-26-1) Idle Process State [\[SWS\\_EM\\_01003\]](#page-26-2) Starting Process State [\[SWS\\_EM\\_01004\]](#page-26-3) Running Process State [\[SWS\\_EM\\_01005\]](#page-26-4) Terminating Process State [\[SWS\\_EM\\_01006\]](#page-27-2) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-29-1) Application Argument Passing

[\[SWS\\_EM\\_02049\]](#page-49-5) State change failed [\[SWS\\_EM\\_02050\]](#page-49-6) State change successful

[\[SWS\\_EM\\_02056\]](#page-45-1) State change failed [\[SWS\\_EM\\_02057\]](#page-45-2) State change successful

[SWS\_EM\_02071]

[\[SWS\\_EM\\_NA\]](#page-17-1)

[SWS\_EM\_02048] Function Group State change in progress

[SWS\_EM\_02055] Function Group State change in progress

[SWS\_EM\_02051] Machine State change in progress

[\[SWS\\_EM\\_02070\]](#page-79-2) ApplicationReturnType Enumeration

[SWS\_EM\_02073] Retrieving Function Group State

[\[SWS\\_EM\\_01013\]](#page-42-0) Machine State and Function Group State

[SWS\_EM\_02075] Setting Function Group State

4

[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR

[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER

[\[SWS\\_EM\\_01050\]](#page-28-0) Start dependent Application Executables

[\[SWS\\_EM\\_01051\]](#page-28-1) Shutdown Application Executables

[SWS\_EM\_01058] Shutdown of the Operating System [SWS\_EM\_01059] Restart of the Operating System

[\[SWS\\_EM\\_02002\]](#page-81-3) ApplicationClient::~ApplicationClient API [\[SWS\\_EM\\_02003\]](#page-81-4) ApplicationClient::ReportApplicationState API

[\[SWS\\_EM\\_02030\]](#page-80-5) ApplicationClient::ApplicationClient API

**Table C.2: Changed Traceables in 17-10**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading** [\[SWS\\_EM\\_01028\]](#page-49-1) GetState API

[\[SWS\\_EM\\_01030\]](#page-24-1) Start of Application execution [\[SWS\\_EM\\_01033\]](#page-42-1) Application start-up configuration

[\[SWS\\_EM\\_01034\]](#page-45-0) Deny State change request [\[SWS\\_EM\\_01035\]](#page-40-3) Machine State Restart behavior [\[SWS\\_EM\\_01036\]](#page-39-2) Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[\[SWS\\_EM\\_01041\]](#page-73-3) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-73-5) Scheduling Other

[SWS\_EM\_01056] State Manager

[\[SWS\\_EM\\_02001\]](#page-80-4)

[SWS\_EM\_02006]

100 of 107

[\[SWS\\_EM\\_01042\]](#page-73-4) Scheduling Round-Robin

[\[SWS\\_EM\\_01053\]](#page-25-2) Application State Running [\[SWS\\_EM\\_01055\]](#page-25-3) Application State Termination

[\[SWS\\_EM\\_01060\]](#page-46-0) State change behavior

[\[SWS\\_EM\\_02000\]](#page-78-4) ApplicationState Enumeration

[SWS\_EM\_02005] StateReturnType Enumeration

[SWS\_EM\_02007] StateClient::StateClient API [SWS\_EM\_02008] StateClient::~StateClient API

[SWS\_EM\_02031] Application State Reporting

<span id="page-100-0"></span>**C.1.3 Deleted Traceables in 17-10**

<span id="page-100-1"></span>**C.1.4 Added Constraints in 17-10**

<span id="page-100-2"></span>**C.1.5 Changed Constraints in 17-10**

<span id="page-100-3"></span>**C.1.6 Deleted Constraints in 17-10**

<span id="page-100-5"></span>**C.2.1 Added Traceables in 18-03**

[SWS\_EM\_01044] Machine States Identification

[\[SWS\\_EM\\_01063\]](#page-52-10) Process Restart Failed [\[SWS\\_EM\\_01064\]](#page-52-11) Process Restart Successful

**Number Heading**

[SWS\_EM\_00017] Application Processes

[SWS\_EM\_01027] Rejection of Client Requests [SWS\_EM\_01029] SetMachineState API

[SWS\_EM\_01052] Application State Initializing [SWS\_EM\_01057] Machine State Change arbitration

**Table C.3: Deleted Traceables in 17-10**

<span id="page-100-4"></span>**C.2 Constraint and Specification Item History of this document**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**according to AUTOSAR Release 18-03**

[\[SWS\\_EM\\_01065\]](#page-47-0) Shutdown state timeout monitoring behavior

**Number Heading**

[SWS\_EM\_02009] [SWS\_EM\_02014] [SWS\_EM\_02019] [SWS\_EM\_99999]

none

none

none

101 of 107

4

**Number Heading**

[\[SWS\\_EM\\_01066\]](#page-47-1) Start state change behavior [\[SWS\\_EM\\_01067\]](#page-49-2) Confirm State Changes [\[SWS\\_EM\\_01068\]](#page-49-3) Report start-up timeout

[SWS\_EM\_01069] Self-terminating Process State

[\[SWS\\_EM\\_01072\]](#page-29-2) Application Argument Zero

[\[SWS\\_EM\\_01073\]](#page-29-3) Simple Arguments

[\[SWS\\_EM\\_01301\]](#page-60-1) Cyclic Execution

[\[SWS\\_EM\\_01308\]](#page-64-2) Random Numbers [\[SWS\\_EM\\_01310\]](#page-64-3) Get Activation Time

[\[SWS\\_EM\\_01305\]](#page-62-1) Worker Pool

[\[SWS\\_EM\\_01302\]](#page-60-2) Cyclic Execution Control

[\[SWS\\_EM\\_01311\]](#page-65-1) Activation Time Unknown [\[SWS\\_EM\\_01312\]](#page-65-2) Get Next Activation Time

[\[SWS\\_EM\\_02058\]](#page-45-3) State Transition Timeout

[\[SWS\\_EM\\_02106\]](#page-74-1) ResourceGroup assignment

[\[SWS\\_EM\\_02108\]](#page-75-0) Maximum system memory usage

[\[SWS\\_EM\\_02201\]](#page-79-3) ActivationReturnType Enumeration

[\[SWS\\_EM\\_02202\]](#page-79-4) ActivationTimeStampReturnType Enumeration

[\[SWS\\_EM\\_02211\]](#page-82-2) DeterministicClient::DeterministicClient API [\[SWS\\_EM\\_02215\]](#page-82-3) DeterministicClient::~DeterministicClient API [\[SWS\\_EM\\_02216\]](#page-83-2) DeterministicClient::WaitForNextActivation API

[\[SWS\\_EM\\_02220\]](#page-83-3) DeterministicClient::RunWorkerPool API [\[SWS\\_EM\\_02225\]](#page-84-1) DeterministicClient::GetRandom API

[\[SWS\\_EM\\_02230\]](#page-84-2) DeterministicClient::GetActivationTime API

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02102\]](#page-71-1) Memory control [\[SWS\\_EM\\_02103\]](#page-71-2) CPU usage control

[\[SWS\\_EM\\_02107\]](#page-74-2) Maximum heap

[\[SWS\\_EM\\_02109\]](#page-75-1) Process pre-mapping

[\[SWS\\_EM\\_02104\]](#page-72-3) Core affinity

[\[SWS\\_EM\\_02210\]](#page-81-5)

102 of 107

[\[SWS\\_EM\\_01313\]](#page-65-3) Next Activation Time Unknown

[\[SWS\\_EM\\_01070\]](#page-25-4) Acknowledgement of termination request [\[SWS\\_EM\\_01071\]](#page-25-5) Initiation of Process self-termination

[\[SWS\\_EM\\_01074\]](#page-29-4) Short form arguments with option value [\[SWS\\_EM\\_01075\]](#page-29-5) Short form Arguments without option value [\[SWS\\_EM\\_01076\]](#page-30-5) Long form Arguments with option value [\[SWS\\_EM\\_01077\]](#page-30-6) Long form Arguments without option value

4

**Table C.4: Added Traceables in 18-03**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_02235\]](#page-85-1) DeterministicClient::GetNextActivationTime API

**Number Heading**

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-31-1) Startup order

<span id="page-102-0"></span>**C.2.2 Changed Traceables in 18-03**

[\[SWS\\_EM\\_01002\]](#page-26-1) Idle Process State [\[SWS\\_EM\\_01003\]](#page-26-2) Starting Process State [\[SWS\\_EM\\_01004\]](#page-26-3) Running Process State [\[SWS\\_EM\\_01005\]](#page-26-4) Terminating Process State [\[SWS\\_EM\\_01006\]](#page-27-2) Terminated Process State [\[SWS\\_EM\\_01012\]](#page-29-1) Application Argument Passing

[\[SWS\\_EM\\_01014\]](#page-73-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-73-2) Scheduling priority [\[SWS\\_EM\\_01016\]](#page-52-6) Restart Process [\[SWS\\_EM\\_01018\]](#page-52-7) Override State

[\[SWS\\_EM\\_01023\]](#page-38-1) Machine State Startup [\[SWS\\_EM\\_01024\]](#page-39-1) Machine State Shutdown [\[SWS\\_EM\\_01025\]](#page-40-2) Machine State Restart

[\[SWS\\_EM\\_01028\]](#page-49-1) Get State Information [\[SWS\\_EM\\_01030\]](#page-24-1) Start of Process execution [\[SWS\\_EM\\_01032\]](#page-36-3) Machine States Obtainment [\[SWS\\_EM\\_01033\]](#page-42-1) Application start-up configuration [\[SWS\\_EM\\_01034\]](#page-45-0) Deny State Change Request [\[SWS\\_EM\\_01035\]](#page-40-3) Machine State Restart behavior [\[SWS\\_EM\\_01036\]](#page-39-2) Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[\[SWS\\_EM\\_01041\]](#page-73-3) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-73-5) Scheduling Other

103 of 107

[\[SWS\\_EM\\_01051\]](#page-28-1) Shutdown Processes [\[SWS\\_EM\\_01053\]](#page-25-2) Application State Running

[\[SWS\\_EM\\_01042\]](#page-73-4) Scheduling Round-Robin

[\[SWS\\_EM\\_01050\]](#page-28-0) Start Dependent Processes

[\[SWS\\_EM\\_01026\]](#page-44-1) State Change

[\[SWS\\_EM\\_01001\]](#page-34-0) Execution Dependency error

[\[SWS\\_EM\\_01013\]](#page-42-0) Machine State and Function Group State

4

**Table C.5: Changed Traceables in 18-03**

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_01110\]](#page-42-4) Off States

[\[SWS\\_EM\\_02001\]](#page-80-4)

[\[SWS\\_EM\\_NA\]](#page-17-1)

[SWS\_EM\_02006]

104 of 107

[\[SWS\\_EM\\_01055\]](#page-25-3) Initiation of Process termination [SWS\_EM\_01058] Shutdown of the Operating System [SWS\_EM\_01059] Restart of the Operating System [\[SWS\\_EM\\_01060\]](#page-46-0) Shutdown state change behavior

[\[SWS\\_EM\\_01061\]](#page-52-8) Override State Interrupt [\[SWS\\_EM\\_01062\]](#page-52-9) Restart Process Behavior [\[SWS\\_EM\\_01107\]](#page-42-2) Function Group name [SWS\_EM\_01108] Function Group State [\[SWS\\_EM\\_01109\]](#page-42-3) State References

[\[SWS\\_EM\\_02044\]](#page-49-4) State Change in Progress [\[SWS\\_EM\\_02049\]](#page-49-5) State Change Failed

[\[SWS\\_EM\\_02050\]](#page-49-6) State Information Success

[\[SWS\\_EM\\_02056\]](#page-45-1) State Change Failed [\[SWS\\_EM\\_02057\]](#page-45-2) State Change Successful

<span id="page-103-0"></span>**C.2.3 Deleted Traceables in 18-03**

[SWS\_EM\_01056] State Manager [SWS\_EM\_01112] StartupConfig [SWS\_EM\_01201] Core Binding

[SWS\_EM\_01017] Application Binary Name

[SWS\_EM\_02005] StateReturnType Enumeration

[SWS\_EM\_02007] StateClient::StateClient API [SWS\_EM\_02008] StateClient::~StateClient API [SWS\_EM\_02031] Application State Reporting [SWS\_EM\_02041] ResetCause Enumeration

[SWS\_EM\_02047] StateClient::GetState API

[SWS\_EM\_02042] ApplicationClient::SetLastResetCause API [SWS\_EM\_02043] ApplicationClient::GetLastResetCause API

[SWS\_EM\_02048] Function Group State change in progress

**Number Heading**

4

**Table C.6: Deleted Traceables in 18-03**

<span id="page-104-3"></span>**C.3 Constraint and Specification Item History of this document**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**according to AUTOSAR Release 18-10**

**Number Heading**

[SWS\_EM\_02071]

none

none

none

none

105 of 107

[SWS\_EM\_02051] Machine State change in progress

[SWS\_EM\_02055] Function Group State change in progress

[SWS\_EM\_02054] StateClient::SetState API

[SWS\_EM\_02072] Retrieving Machine State

[SWS\_EM\_02074] Setting Machine State

<span id="page-104-0"></span>**C.2.4 Added Constraints in 18-03**

<span id="page-104-1"></span>**C.2.5 Changed Constraints in 18-03**

<span id="page-104-2"></span>**C.2.6 Deleted Constraints in 18-03**

<span id="page-104-4"></span>**C.3.1 Added Traceables in 18-10**

[SWS\_EM\_02073] Retrieving Function Group State

[SWS\_EM\_02075] Setting Function Group State

<span id="page-105-0"></span>**C.3.2 Changed Traceables in 18-10**

[\[SWS\\_EM\\_01001\]](#page-34-0) Execution Dependency error

[\[SWS\\_EM\\_01013\]](#page-42-0) Machine State and Function Group State

[\[SWS\\_EM\\_01004\]](#page-26-3) Running Process State [\[SWS\\_EM\\_01005\]](#page-26-4) Terminating Process State [\[SWS\\_EM\\_01012\]](#page-29-1) Process Argument Passing

[\[SWS\\_EM\\_01014\]](#page-73-1) Scheduling policy [\[SWS\\_EM\\_01015\]](#page-73-2) Scheduling priority [\[SWS\\_EM\\_01018\]](#page-52-7) Override State

[\[SWS\\_EM\\_01026\]](#page-44-1) State Change

[\[SWS\\_EM\\_01023\]](#page-38-1) Machine State Startup [\[SWS\\_EM\\_01024\]](#page-39-1) Machine State Shutdown [\[SWS\\_EM\\_01025\]](#page-40-2) Machine State Restart

[\[SWS\\_EM\\_01028\]](#page-49-1) Get State Information

[\[SWS\\_EM\\_01041\]](#page-73-3) Scheduling FIFO

[\[SWS\\_EM\\_01043\]](#page-73-5) Scheduling Other

[\[SWS\\_EM\\_01042\]](#page-73-4) Scheduling Round-Robin

[\[SWS\\_EM\\_01053\]](#page-25-2) Execution State Running

[\[SWS\\_EM\\_01066\]](#page-47-1) Start state change behavior [\[SWS\\_EM\\_01067\]](#page-49-2) Confirm State Changes

[SWS\_EM\_01069] Self-terminating Process State

[\[SWS\\_EM\\_01072\]](#page-29-2) Process Argument Zero

106 of 107

[\[SWS\\_EM\\_01060\]](#page-46-0) Shutdown state change behavior

[\[SWS\\_EM\\_01033\]](#page-42-1) Process start-up configuration [\[SWS\\_EM\\_01034\]](#page-45-0) Deny State Change Request [\[SWS\\_EM\\_01035\]](#page-40-3) Machine State Restart behavior [\[SWS\\_EM\\_01036\]](#page-39-2) Machine State Shutdown behavior [SWS\_EM\_01037] Machine State Startup behavior

[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR

5

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER

[\[SWS\\_EM\\_01065\]](#page-47-0) Shutdown state timeout monitoring behavior

[\[SWS\\_EM\\_01070\]](#page-25-4) Acknowledgement of termination request [\[SWS\\_EM\\_01071\]](#page-25-5) Initiation of Process self-termination

[\[SWS\\_EM\\_01074\]](#page-29-4) Short form arguments with option value [\[SWS\\_EM\\_01075\]](#page-29-5) Short form Arguments without option value [\[SWS\\_EM\\_01076\]](#page-30-5) Long form Arguments with option value [\[SWS\\_EM\\_01077\]](#page-30-6) Long form Arguments without option value

**Number Heading** [\[SWS\\_EM\\_01000\]](#page-31-1) Startup order

4

**Table C.7: Changed Traceables in 18-10**

**Table C.8: Deleted Traceables in 18-10**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Number Heading**

[\[SWS\\_EM\\_01110\]](#page-42-4) Off States

[\[SWS\\_EM\\_02001\]](#page-80-4)

[\[SWS\\_EM\\_02210\]](#page-81-5) [\[SWS\\_EM\\_NA\]](#page-17-1)

none

none

none

107 of 107

[\[SWS\\_EM\\_01107\]](#page-42-2) Function Group configuration [\[SWS\\_EM\\_01109\]](#page-42-3) Misconfigured Process instances

[\[SWS\\_EM\\_02000\]](#page-78-4) ExecutionState Enumeration

[\[SWS\\_EM\\_02044\]](#page-49-4) State Change in Progress [\[SWS\\_EM\\_02049\]](#page-49-5) State Change Failed

[\[SWS\\_EM\\_02109\]](#page-75-1) Process pre-mapping

<span id="page-106-0"></span>**C.3.3 Deleted Traceables in 18-10**

[SWS\_EM\_01044] Machine States Identification

[SWS\_EM\_01108] Function Group State [SWS\_EM\_01111] No reference to Off State

<span id="page-106-1"></span>**C.3.4 Added Constraints in 18-10**

<span id="page-106-2"></span>**C.3.5 Changed Constraints in 18-10**

<span id="page-106-3"></span>**C.3.6 Deleted Constraints in 18-10**

**Number Heading**

[\[SWS\\_EM\\_02002\]](#page-81-3) ExecutionClient::~ExecutionClient API [\[SWS\\_EM\\_02003\]](#page-81-4) ExecutionClient::ReportExecutionState API

[\[SWS\\_EM\\_02030\]](#page-80-5) ExecutionClient::ExecutionClient API

[\[SWS\\_EM\\_02070\]](#page-79-2) ExecutionReturnType Enumeration